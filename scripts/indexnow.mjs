#!/usr/bin/env node
import { spawnSync } from 'node:child_process';
import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';
import { setTimeout as sleep } from 'node:timers/promises';

const MAX_URLS_PER_BATCH = 10000;
const DEFAULT_ENDPOINT = 'https://api.indexnow.org/indexnow';
const KEY_STEM_RE = /^[a-zA-Z0-9-]{8,128}$/;
const IGNORED_TXT_STEMS = new Set(['robots', 'llms']);

function printUsage() {
  console.error(`Usage:
  node scripts/indexnow.mjs diff [--dist dist] [--base-ref origin/deploy] [--host <host>] [--out <file>]
  node scripts/indexnow.mjs submit --in <file> [--dist dist] [--public public] [--key <key>] [--endpoint ${DEFAULT_ENDPOINT}] [--wait-timeout 180] [--wait-interval 10] [--dry-run]`);
}

function parseFlags(argv) {
  const opts = {};
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if (arg === '--help' || arg === '-h') {
      opts.help = true;
    } else if (arg === '--dry-run') {
      opts.dryRun = true;
    } else if (arg.startsWith('--')) {
      const key = arg.slice(2);
      const val = argv[++i];
      if (val === undefined) {
        throw new Error(`Missing value for option --${key}`);
      }
      opts[key] = val;
    } else {
      throw new Error(`Unexpected positional argument: ${arg}`);
    }
  }
  return opts;
}

function unescapeXml(str) {
  const entities = {
    amp: '&',
    lt: '<',
    gt: '>',
    quot: '"',
    apos: "'",
  };
  return str.replace(/&(amp|lt|gt|quot|apos);/g, (_, name) => entities[name]);
}

function parseSitemapUrls(xml) {
  const urls = [];
  const seen = new Set();
  const re = /<loc>([\s\S]*?)<\/loc>/gi;
  let match;
  while ((match = re.exec(xml)) !== null) {
    const url = unescapeXml(match[1].trim());
    if (url && !seen.has(url)) {
      seen.add(url);
      urls.push(url);
    }
  }
  return urls;
}

function urlToRelHtmlPath(urlStr) {
  const { pathname } = new URL(urlStr);
  const decoded = decodeURIComponent(pathname).replace(/^\/+/, '');
  if (decoded === '') return 'index.html';
  if (decoded.endsWith('/')) return `${decoded}index.html`;
  if (decoded.endsWith('.html')) return decoded;
  return `${decoded}/index.html`;
}

function contentFingerprint(html) {
  const normalized = html.replace(/\r\n/g, '\n');
  const titleMatch = normalized.match(/<title\b[^>]*>[\s\S]*?<\/title>/i);
  const descMatch = normalized.match(/<meta\b[^>]*\bname=["']description["'][^>]*>/i);
  const mainMatch =
    normalized.match(/<main\b[^>]*>[\s\S]*?<\/main>/i) ??
    normalized.match(/<body\b[^>]*>[\s\S]*?<\/body>/i);

  const parts = [
    titleMatch ? titleMatch[0] : '',
    descMatch ? descMatch[0] : '',
    mainMatch ? mainMatch[0] : normalized,
  ];
  return crypto.createHash('sha256').update(parts.join('\n')).digest('hex');
}

function readGitBlobsBatch(ref, relPaths) {
  const result = new Map();
  if (relPaths.length === 0) return result;

  const input = relPaths.map((relPath) => `${ref}:${relPath}\n`).join('');
  const proc = spawnSync('git', ['cat-file', '--batch'], {
    input,
    maxBuffer: 256 * 1024 * 1024,
  });

  if (proc.error) {
    throw proc.error;
  }
  if (proc.status !== 0) {
    const stderr = proc.stderr ? proc.stderr.toString('utf8').trim() : '';
    throw new Error(`git cat-file --batch failed (exit ${proc.status}): ${stderr}`);
  }

  const buf = proc.stdout;
  let offset = 0;

  for (const relPath of relPaths) {
    const nlIndex = buf.indexOf(0x0a, offset);
    if (nlIndex === -1) {
      throw new Error(`Unexpected EOF reading git cat-file --batch header for ${relPath}`);
    }
    const header = buf.subarray(offset, nlIndex).toString('utf8');
    offset = nlIndex + 1;

    if (header.endsWith(' missing')) {
      result.set(relPath, null);
      continue;
    }

    const parts = header.split(' ');
    const size = Number(parts[2]);
    if (parts.length < 3 || !Number.isInteger(size) || size < 0) {
      throw new Error(`Malformed git cat-file --batch header: ${header}`);
    }

    const content = buf.subarray(offset, offset + size).toString('utf8');
    result.set(relPath, content);
    offset += size + 1; // Skip trailing LF emitted after each object.
  }

  return result;
}

function gitRefExists(ref) {
  const proc = spawnSync('git', ['rev-parse', '--verify', '--quiet', ref], {
    stdio: 'ignore',
  });
  return proc.status === 0;
}

function discoverKeyInDir(dir) {
  if (!dir || !fs.existsSync(dir)) return [];
  const matches = [];
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    if (!entry.isFile() || !entry.name.endsWith('.txt')) continue;
    const stem = entry.name.slice(0, -4);
    if (IGNORED_TXT_STEMS.has(stem) || !KEY_STEM_RE.test(stem)) continue;
    const content = fs.readFileSync(path.join(dir, entry.name), 'utf8').trim();
    if (content === stem) {
      matches.push(stem);
    }
  }
  return matches;
}

function resolveKey({ keyArg, distDir, publicDir }) {
  if (keyArg) return keyArg.trim();
  if (process.env.INDEXNOW_KEY?.trim()) return process.env.INDEXNOW_KEY.trim();

  const candidates = [distDir, publicDir];
  for (const dir of candidates) {
    const found = discoverKeyInDir(dir);
    if (found.length === 1) return found[0];
    if (found.length > 1) {
      throw new Error(`Multiple IndexNow key files found in ${dir}: ${found.join(', ')}`);
    }
  }

  throw new Error(
    `Could not locate an IndexNow key file in ${distDir} or ${publicDir}, and neither --key nor INDEXNOW_KEY was provided.`,
  );
}

function logDiffSummary(payload, writeToStdout) {
  const log = writeToStdout ? console.log : console.error;
  const { counts, urls } = payload;
  log(
    `[indexnow] diff summary (${payload.host}): added=${counts.added}, modified=${counts.modified}, removed=${counts.removed}, total=${counts.total}`,
  );
  const sample = urls.slice(0, 20);
  for (const url of sample) {
    log(`  - ${url}`);
  }
  if (urls.length > sample.length) {
    log(`  ... and ${urls.length - sample.length} more`);
  }
}

function runDiff(argv) {
  const opts = parseFlags(argv);
  if (opts.help) {
    printUsage();
    return;
  }

  const distDir = opts.dist ?? 'dist';
  const baseRef = opts['base-ref'] ?? 'origin/deploy';
  const outFile = opts.out;

  const sitemapPath = path.join(distDir, 'sitemap.xml');
  if (!fs.existsSync(sitemapPath)) {
    throw new Error(`Sitemap not found: ${sitemapPath}`);
  }

  const newUrls = parseSitemapUrls(fs.readFileSync(sitemapPath, 'utf8'));
  const host = opts.host ?? (newUrls.length > 0 ? new URL(newUrls[0]).host : '');
  if (!host) {
    throw new Error('Unable to determine host from sitemap.xml; pass --host explicitly.');
  }

  let added = [];
  let modified = [];
  let removed = [];
  const newHtmlCache = new Map();

  const readNewHtml = (urlStr) => {
    if (newHtmlCache.has(urlStr)) return newHtmlCache.get(urlStr);
    const relPath = urlToRelHtmlPath(urlStr);
    const fullPath = path.join(distDir, relPath);
    if (!fs.existsSync(fullPath)) {
      throw new Error(`Expected built HTML file missing for ${urlStr}: ${fullPath}`);
    }
    const html = fs.readFileSync(fullPath, 'utf8');
    newHtmlCache.set(urlStr, html);
    return html;
  };

  let oldSitemapXml = null;
  if (gitRefExists(baseRef)) {
    oldSitemapXml = readGitBlobsBatch(baseRef, ['sitemap.xml']).get('sitemap.xml') ?? null;
  }

  if (!oldSitemapXml) {
    added = [...newUrls];
  } else {
    const oldUrls = parseSitemapUrls(oldSitemapXml);
    const oldSet = new Set(oldUrls);
    const newSet = new Set(newUrls);

    added = newUrls.filter((u) => !oldSet.has(u));
    removed = oldUrls.filter((u) => !newSet.has(u));

    const common = newUrls.filter((u) => oldSet.has(u));
    const commonPairs = common.map((url) => ({
      url,
      relPath: urlToRelHtmlPath(url),
    }));
    const oldBlobs = readGitBlobsBatch(
      baseRef,
      commonPairs.map((item) => item.relPath),
    );

    for (const { url, relPath } of commonPairs) {
      const oldHtml = oldBlobs.get(relPath);
      if (oldHtml === null || oldHtml === undefined) {
        modified.push(url);
        continue;
      }
      const newHtml = readNewHtml(url);
      if (contentFingerprint(oldHtml) !== contentFingerprint(newHtml)) {
        modified.push(url);
      }
    }
  }

  let probe = null;
  if (added.length > 0) {
    probe = {
      type: 'present',
      url: added[0],
      fingerprint: contentFingerprint(readNewHtml(added[0])),
    };
  } else if (modified.length > 0) {
    probe = {
      type: 'present',
      url: modified[0],
      fingerprint: contentFingerprint(readNewHtml(modified[0])),
    };
  } else if (removed.length > 0) {
    probe = {
      type: 'removed',
      url: removed[0],
    };
  }

  const urls = [...added, ...modified, ...removed];
  const payload = {
    host,
    generatedAt: new Date().toISOString(),
    counts: {
      added: added.length,
      modified: modified.length,
      removed: removed.length,
      total: urls.length,
    },
    added,
    modified,
    removed,
    probe,
    urls,
  };

  const json = `${JSON.stringify(payload, null, 2)}\n`;
  if (outFile) {
    fs.mkdirSync(path.dirname(outFile), { recursive: true });
    fs.writeFileSync(outFile, json, 'utf8');
    logDiffSummary(payload, true);
  } else {
    process.stdout.write(json);
    logDiffSummary(payload, false);
  }
}

async function fetchNoCache(url) {
  return fetch(url, {
    cache: 'no-store',
    headers: { 'Cache-Control': 'no-cache' },
  });
}

async function checkProbe(probe) {
  if (!probe) return true;
  const res = await fetchNoCache(probe.url);
  if (probe.type === 'present') {
    if (!res.ok) return false;
    const html = await res.text();
    return contentFingerprint(html) === probe.fingerprint;
  }
  if (probe.type === 'removed') {
    return res.status === 404 || res.status === 410;
  }
  return true;
}

async function waitForDeployment({ key, keyLocation, probe, timeoutSec, intervalSec }) {
  const deadline = Date.now() + timeoutSec * 1000;
  let keyReady = false;
  let probeReady = !probe;
  let attempt = 0;

  while (true) {
    attempt += 1;
    try {
      const keyRes = await fetchNoCache(keyLocation);
      keyReady = keyRes.ok && (await keyRes.text()).trim() === key;
    } catch {
      keyReady = false;
    }

    if (keyReady && probe) {
      try {
        probeReady = await checkProbe(probe);
      } catch {
        probeReady = false;
      }
    }

    if (keyReady && probeReady) {
      console.log(
        `[indexnow] deployment verified on attempt ${attempt} (keyReady=${keyReady}, probeReady=${probeReady}).`,
      );
      return;
    }

    const remainingMs = deadline - Date.now();
    if (remainingMs <= 0) {
      if (!keyReady) {
        throw new Error(
          `Timed out after ${timeoutSec}s waiting for IndexNow key file at ${keyLocation}`,
        );
      }
      console.warn(
        `[indexnow] key file is ready, but probe (${probe?.url}) did not reflect update within ${timeoutSec}s; proceeding with submit.`,
      );
      return;
    }

    console.log(
      `[indexnow] waiting for deployment (attempt ${attempt}, keyReady=${keyReady}, probeReady=${probeReady})...`,
    );
    await sleep(Math.min(intervalSec * 1000, remainingMs));
  }
}

function chunkArray(items, size) {
  const chunks = [];
  for (let i = 0; i < items.length; i += size) {
    chunks.push(items.slice(i, i + size));
  }
  return chunks;
}

async function runSubmit(argv) {
  const opts = parseFlags(argv);
  if (opts.help) {
    printUsage();
    return;
  }

  const inFile = opts.in;
  if (!inFile) {
    throw new Error('Missing required --in <file> argument.');
  }

  const data = JSON.parse(fs.readFileSync(inFile, 'utf8'));
  const urls = Array.isArray(data.urls) ? data.urls : [];
  if (urls.length === 0) {
    console.log('[indexnow] no changed URLs to submit; skipping.');
    return;
  }

  const host = data.host;
  if (!host) {
    throw new Error(`Missing host in ${inFile}`);
  }

  const distDir = opts.dist ?? 'dist';
  const publicDir = opts.public ?? 'public';
  const endpoint = opts.endpoint ?? DEFAULT_ENDPOINT;
  const waitTimeout = Number(opts['wait-timeout'] ?? 180);
  const waitInterval = Number(opts['wait-interval'] ?? 10);

  if (!Number.isFinite(waitTimeout) || waitTimeout < 0) {
    throw new Error(`Invalid --wait-timeout: ${opts['wait-timeout']}`);
  }
  if (!Number.isFinite(waitInterval) || waitInterval <= 0) {
    throw new Error(`Invalid --wait-interval: ${opts['wait-interval']}`);
  }

  const key = resolveKey({
    keyArg: opts.key,
    distDir,
    publicDir,
  });
  const keyLocation = `https://${host}/${key}.txt`;
  const batches = chunkArray(urls, MAX_URLS_PER_BATCH);

  if (opts.dryRun) {
    for (let i = 0; i < batches.length; i++) {
      const batchPayload = {
        host,
        key,
        keyLocation,
        urlList: batches[i],
      };
      console.log(`[indexnow] dry-run batch ${i + 1}/${batches.length} (${batches[i].length} URLs):`);
      console.log(JSON.stringify(batchPayload, null, 2));
    }
    return;
  }

  if (waitTimeout > 0) {
    await waitForDeployment({
      key,
      keyLocation,
      probe: data.probe ?? null,
      timeoutSec: waitTimeout,
      intervalSec: waitInterval,
    });
  }

  for (let i = 0; i < batches.length; i++) {
    const batchPayload = {
      host,
      key,
      keyLocation,
      urlList: batches[i],
    };
    const res = await fetch(endpoint, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json; charset=utf-8',
      },
      body: JSON.stringify(batchPayload),
    });

    const responseText = await res.text();
    if (res.status !== 200 && res.status !== 202) {
      throw new Error(
        `IndexNow submission failed on batch ${i + 1}/${batches.length} (HTTP ${res.status}): ${responseText}`,
      );
    }

    console.log(
      `[indexnow] submitted batch ${i + 1}/${batches.length} (${batches[i].length} URLs) -> HTTP ${res.status}`,
    );
  }
}

async function main() {
  const [command, ...rest] = process.argv.slice(2);
  if (!command || command === '--help' || command === '-h') {
    printUsage();
    process.exit(command ? 0 : 1);
  }

  if (command === 'diff') {
    runDiff(rest);
  } else if (command === 'submit') {
    await runSubmit(rest);
  } else {
    console.error(`Unknown subcommand: ${command}`);
    printUsage();
    process.exit(1);
  }
}

main().catch((err) => {
  console.error(`[indexnow] error: ${err instanceof Error ? err.message : String(err)}`);
  process.exit(1);
});
