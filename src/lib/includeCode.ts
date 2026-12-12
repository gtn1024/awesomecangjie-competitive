import fs from 'node:fs';
import path from 'node:path';

export interface ParsedInclude {
  rawPath: string;
  startLine?: number;
  endLine?: number;
  lang?: string;
}

const PROBLEMS_ROOT = path.resolve(process.cwd(), 'src/content/problems');

const EXT_TO_LANG: Record<string, string> = {
  '.cj': 'cangjie',
  '.ts': 'ts',
  '.js': 'js',
  '.py': 'python',
  '.cpp': 'cpp',
  '.cc': 'cpp',
  '.c': 'c',
  '.rs': 'rust',
  '.go': 'go',
  '.java': 'java',
  '.sh': 'bash',
  '.json': 'json',
  '.yaml': 'yaml',
  '.yml': 'yaml',
};

const INCLUDE_RE =
  /^<<<\s+(\S+?)(?:(?:#L(\d+)(?:-L?(\d+))?)|\{(\d+)-(\d+)\})?(?:\s+([a-zA-Z0-9_+-]+))?\s*$/;

export function parseCodeIncludeLine(line: string): ParsedInclude | null {
  const match = line.trim().match(INCLUDE_RE);
  if (!match) return null;

  const [, rawPath, hashStart, hashEnd, braceStart, braceEnd, lang] = match;
  let startLine: number | undefined;
  let endLine: number | undefined;

  if (hashStart) {
    startLine = Number(hashStart);
    endLine = hashEnd ? Number(hashEnd) : startLine;
  } else if (braceStart && braceEnd) {
    startLine = Number(braceStart);
    endLine = Number(braceEnd);
  }

  return { rawPath, startLine, endLine, lang };
}

function inferLang(filePath: string, override?: string): string {
  if (override) return override;
  const ext = path.extname(filePath).toLowerCase();
  return EXT_TO_LANG[ext] ?? '';
}

export function resolveCodeInclude(
  parsed: ParsedInclude,
  mdFilePath: string,
): { lang: string; code: string } {
  const absMdPath = path.resolve(process.cwd(), mdFilePath);
  const targetPath = path.resolve(path.dirname(absMdPath), parsed.rawPath);

  const relFromRoot = path.relative(PROBLEMS_ROOT, targetPath);
  if (relFromRoot.startsWith('..') || path.isAbsolute(relFromRoot)) {
    throw new Error(
      `Code include path "${parsed.rawPath}" in ${mdFilePath} escapes src/content/problems.`,
    );
  }

  if (!fs.existsSync(targetPath) || !fs.statSync(targetPath).isFile()) {
    throw new Error(
      `Code include target not found: "${parsed.rawPath}" referenced from ${mdFilePath}.`,
    );
  }

  const raw = fs.readFileSync(targetPath, 'utf8').replace(/\r\n/g, '\n');
  const trimmedTrailing = raw.endsWith('\n') ? raw.slice(0, -1) : raw;
  const lines = trimmedTrailing.split('\n');

  let code = trimmedTrailing;
  if (parsed.startLine !== undefined) {
    const start = parsed.startLine;
    const end = parsed.endLine ?? start;
    if (start < 1 || end < start || end > lines.length) {
      throw new Error(
        `Invalid line range ${start}-${end} for "${parsed.rawPath}" (${lines.length} lines) in ${mdFilePath}.`,
      );
    }
    code = lines.slice(start - 1, end).join('\n');
  }

  return {
    lang: inferLang(targetPath, parsed.lang),
    code,
  };
}

export function expandCodeIncludesInMarkdown(
  markdown: string,
  mdFilePath?: string,
): string {
  if (!mdFilePath) return markdown;

  const lines = markdown.replace(/\r\n/g, '\n').split('\n');
  const out: string[] = [];
  let inFence = false;
  let fenceMarker = '';

  for (const line of lines) {
    const trimmed = line.trimStart();
    const fenceMatch = trimmed.match(/^(`{3,}|~{3,})/);
    if (fenceMatch) {
      const marker = fenceMatch[1];
      if (!inFence) {
        inFence = true;
        fenceMarker = marker[0];
      } else if (marker[0] === fenceMarker) {
        inFence = false;
        fenceMarker = '';
      }
      out.push(line);
      continue;
    }

    if (!inFence) {
      const parsed = parseCodeIncludeLine(line);
      if (parsed) {
        const { lang, code } = resolveCodeInclude(parsed, mdFilePath);
        out.push(`\`\`\`${lang}`, code, '```');
        continue;
      }
    }

    out.push(line);
  }

  return out.join('\n');
}
