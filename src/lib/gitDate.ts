import { execFileSync } from 'node:child_process';
import path from 'node:path';

const cache = new Map<string, Date | undefined>();
const lastModCache = new Map<string, Date | undefined>();
let repoRoot: string | undefined;

function getRepoRoot(): string | undefined {
  if (repoRoot === undefined) {
    try {
      repoRoot = execFileSync('git', ['rev-parse', '--show-toplevel'], {
        encoding: 'utf8',
        stdio: ['ignore', 'pipe', 'ignore'],
      }).trim();
    } catch {
      repoRoot = undefined;
    }
  }
  return repoRoot;
}

export function gitAddDate(filePath: string): Date | undefined {
  const absPath = path.resolve(process.cwd(), filePath);
  const problemDir = path.dirname(absPath);
  if (cache.has(problemDir)) return cache.get(problemDir);

  let date: Date | undefined;
  const root = getRepoRoot();
  if (root) {
    const rel = path.relative(root, problemDir);
    try {
      const out = execFileSync(
        'git',
        ['log', '--diff-filter=A', '--format=%ct', '--', rel],
        { cwd: root, encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] },
      );
      const stamps = out
        .split('\n')
        .map((l) => l.trim())
        .filter(Boolean);
      const first = stamps.pop();
      if (first) date = new Date(Number(first) * 1000);
    } catch {
      // ignore
    }
  }
  cache.set(problemDir, date);
  return date;
}

export function gitLastModified(filePath: string): Date | undefined {
  const absPath = path.resolve(process.cwd(), filePath);
  if (lastModCache.has(absPath)) return lastModCache.get(absPath);

  let date: Date | undefined;
  const root = getRepoRoot();
  if (root) {
    const rel = path.relative(root, absPath);
    try {
      const out = execFileSync(
        'git',
        ['log', '-1', '--format=%ct', '--', rel],
        { cwd: root, encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] },
      ).trim();
      if (out) {
        const ts = Number(out);
        if (Number.isFinite(ts) && ts > 0) date = new Date(ts * 1000);
      }
    } catch {
      // ignore
    }
  }
  lastModCache.set(absPath, date);
  return date;
}
