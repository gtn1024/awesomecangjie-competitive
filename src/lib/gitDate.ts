import { execFileSync } from 'node:child_process';
import path from 'node:path';

const dirDatesCache = new Map<string, { added?: Date; modified?: Date }>();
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

export function gitDirDates(filePath: string): { added?: Date; modified?: Date } {
  const absPath = path.resolve(process.cwd(), filePath);
  const problemDir = path.dirname(absPath);
  const cached = dirDatesCache.get(problemDir);
  if (cached) return cached;

  let result: { added?: Date; modified?: Date } = {};
  const root = getRepoRoot();
  if (root) {
    const rel = path.relative(root, problemDir);
    try {
      const out = execFileSync(
        'git',
        ['log', '--format=%ct', '--', rel],
        { cwd: root, encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] },
      );
      const stamps = out
        .split('\n')
        .map((l) => l.trim())
        .filter(Boolean);
      if (stamps.length > 0) {
        const latestTs = Number(stamps[0]);
        const firstTs = Number(stamps[stamps.length - 1]);
        result = {
          added: Number.isFinite(firstTs) && firstTs > 0 ? new Date(firstTs * 1000) : undefined,
          modified: Number.isFinite(latestTs) && latestTs > 0 ? new Date(latestTs * 1000) : undefined,
        };
      }
    } catch {
      // ignore
    }
  }
  dirDatesCache.set(problemDir, result);
  return result;
}

export function gitAddDate(filePath: string): Date | undefined {
  return gitDirDates(filePath).added;
}

export function gitDirLastModified(filePath: string): Date | undefined {
  return gitDirDates(filePath).modified;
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
