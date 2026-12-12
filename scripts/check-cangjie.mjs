#!/usr/bin/env node
import { execFile } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { promisify } from 'node:util';

const execFileAsync = promisify(execFile);

function printUsage() {
  console.error(
    'Usage: node scripts/check-cangjie.mjs --oj <id> [--files-from <path>] [-j|--jobs <n>] [files...]',
  );
}

function parseArgs(argv) {
  let oj = '';
  let filesFrom = '';
  let jobs = Math.max(1, os.availableParallelism());
  const positional = [];

  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if (arg === '--oj') {
      oj = argv[++i] ?? '';
    } else if (arg === '--files-from') {
      filesFrom = argv[++i] ?? '';
    } else if (arg === '--jobs' || arg === '-j') {
      const parsed = Number(argv[++i]);
      if (!Number.isInteger(parsed) || parsed < 1) {
        console.error(`Invalid --jobs value: ${argv[i]}`);
        process.exit(1);
      }
      jobs = parsed;
    } else if (arg === '--help' || arg === '-h') {
      printUsage();
      process.exit(0);
    } else if (arg.startsWith('-')) {
      console.error(`Unknown option: ${arg}`);
      printUsage();
      process.exit(1);
    } else {
      positional.push(arg);
    }
  }

  if (!oj) {
    console.error('Missing required --oj <id> argument.');
    printUsage();
    process.exit(1);
  }

  return { oj, filesFrom, jobs, positional };
}

function collectAllCjFiles(dir) {
  const results = [];
  if (!fs.existsSync(dir)) return results;

  const stack = [dir];
  while (stack.length > 0) {
    const current = stack.pop();
    const entries = fs.readdirSync(current, { withFileTypes: true });
    for (const entry of entries) {
      const fullPath = path.join(current, entry.name);
      if (entry.isDirectory()) {
        stack.push(fullPath);
      } else if (entry.isFile() && entry.name.endsWith('.cj')) {
        results.push(fullPath);
      }
    }
  }

  results.sort((a, b) => a.localeCompare(b, 'en', { numeric: true }));
  return results;
}

function resolveTargetFiles(oj, filesFrom, positional) {
  const ojRoot = path.resolve(process.cwd(), 'src/content/problems', oj);
  const candidates = [];

  if (filesFrom) {
    if (!fs.existsSync(filesFrom)) {
      console.error(`Files list not found: ${filesFrom}`);
      process.exit(1);
    }
    const raw = fs.readFileSync(filesFrom, 'utf8');
    for (const line of raw.split(/\r?\n/)) {
      const trimmed = line.trim();
      if (trimmed) candidates.push(trimmed);
    }
  }

  for (const item of positional) {
    candidates.push(item);
  }

  if (!filesFrom && positional.length === 0) {
    return collectAllCjFiles(ojRoot);
  }

  const seen = new Set();
  const files = [];
  for (const candidate of candidates) {
    const abs = path.resolve(process.cwd(), candidate);
    const rel = path.relative(ojRoot, abs);
    if (rel.startsWith('..') || path.isAbsolute(rel) || !abs.endsWith('.cj')) {
      continue;
    }
    if (!fs.existsSync(abs) || !fs.statSync(abs).isFile()) {
      continue;
    }
    if (!seen.has(abs)) {
      seen.add(abs);
      files.push(abs);
    }
  }

  files.sort((a, b) => a.localeCompare(b, 'en', { numeric: true }));
  return files;
}

async function getCjcVersion() {
  try {
    const { stdout, stderr } = await execFileAsync('cjc', ['--version']);
    return (stdout || stderr).trim().split(/\r?\n/)[0] ?? 'unknown';
  } catch (err) {
    const message = err instanceof Error ? err.message : String(err);
    throw new Error(`Failed to invoke cjc --version: ${message}`);
  }
}

async function compileFile(filePath, outPath) {
  try {
    await execFileAsync('cjc', [filePath, '-o', outPath], {
      maxBuffer: 4 * 1024 * 1024,
    });
    return { ok: true, filePath };
  } catch (err) {
    const e = /** @type {{ stdout?: string; stderr?: string; message?: string }} */ (err);
    const output = [e.stderr, e.stdout, e.message].filter(Boolean).join('\n').trim();
    return { ok: false, filePath, output };
  }
}

function appendStepSummary({ oj, version, total, passed, failed, durationSec }) {
  const summaryPath = process.env.GITHUB_STEP_SUMMARY;
  if (!summaryPath) return;

  const lines = [
    `### Cangjie Compile Check (\`${oj}\`)`,
    '',
    `- **Compiler**: \`${version}\``,
    `- **Total**: ${total} | **Passed**: ${passed} | **Failed**: ${failed.length} | **Duration**: ${durationSec}s`,
    '',
  ];

  if (failed.length > 0) {
    lines.push('#### Failed Files', '');
    for (const item of failed) {
      const rel = path.relative(process.cwd(), item.filePath);
      lines.push(`- \`${rel}\``);
    }
    lines.push('');
  }

  fs.appendFileSync(summaryPath, `${lines.join('\n')}\n`, 'utf8');
}

async function main() {
  const { oj, filesFrom, jobs, positional } = parseArgs(process.argv.slice(2));
  const files = resolveTargetFiles(oj, filesFrom, positional);

  if (files.length === 0) {
    console.log(`[cangjie-check] No .cj files to check for OJ "${oj}".`);
    return;
  }

  const version = await getCjcVersion();
  console.log(`[cangjie-check] OJ=${oj} | Compiler=${version} | Files=${files.length} | Jobs=${jobs}`);

  const startMs = Date.now();
  const tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), 'cj-check-'));
  const failures = [];
  let cursor = 0;

  try {
    const workerCount = Math.min(jobs, files.length);
    const workers = Array.from({ length: workerCount }, async () => {
      while (true) {
        const index = cursor++;
        if (index >= files.length) break;
        const filePath = files[index];
        const outPath = path.join(tmpDir, `prog-${index}`);
        const res = await compileFile(filePath, outPath);
        fs.rmSync(outPath, { force: true });
        if (!res.ok) {
          failures.push(res);
        }
      }
    });
    await Promise.all(workers);
  } finally {
    fs.rmSync(tmpDir, { recursive: true, force: true });
  }

  const durationSec = ((Date.now() - startMs) / 1000).toFixed(2);
  const passed = files.length - failures.length;

  failures.sort((a, b) => a.filePath.localeCompare(b.filePath, 'en', { numeric: true }));

  console.log(
    `[cangjie-check] Done in ${durationSec}s: ${passed}/${files.length} passed, ${failures.length} failed.`,
  );

  for (const failure of failures) {
    const rel = path.relative(process.cwd(), failure.filePath);
    console.error(`\n--- FAIL: ${rel} ---\n${failure.output}`);
  }

  appendStepSummary({
    oj,
    version,
    total: files.length,
    passed,
    failed: failures,
    durationSec,
  });

  if (failures.length > 0) {
    process.exitCode = 1;
  }
}

main().catch((err) => {
  console.error(err instanceof Error ? err.message : String(err));
  process.exit(1);
});
