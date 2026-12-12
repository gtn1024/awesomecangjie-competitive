import type { ProblemView } from './problem';

export const SITE_URL = 'https://competitive.awesomecangjie.com';
export const SITE_NAME = 'Awesome Cangjie Competitive';
export const SITE_SHORT_NAME = 'Awesome Cangjie';
export const REPO_URL = 'https://github.com/gtn1024/awesomecangjie-competitive';
export const DEFAULT_DESCRIPTION =
  '用华为仓颉编程语言（Cangjie）刷算法竞赛题的开源题解库，包含思路分析、复杂度推导与可 AC 仓颉代码实现。';

export function canonicalUrl(pathname: string, site?: URL): string {
  const base = site ?? new URL(SITE_URL);
  return new URL(pathname, base).href;
}

function stripMarkdownAndLatex(raw: string): string {
  return raw
    .replace(/<details[\s\S]*?<\/details>/gi, ' ')
    .replace(/```[\s\S]*?```/g, ' ')
    .replace(/`([^`]+)`/g, '$1')
    .replace(/\$\$[\s\S]*?\$\$/g, ' ')
    .replace(/\$([^$]+)\$/g, '$1')
    .replace(/!\[[^\]]*\]\([^)]*\)/g, ' ')
    .replace(/\[([^\]]+)\]\([^)]*\)/g, '$1')
    .replace(/<[^>]+>/g, ' ')
    .replace(/^#{1,6}\s+/gm, '')
    .replace(/[*_~>-]/g, ' ')
    .replace(/\s+/g, ' ')
    .trim();
}

export function buildProblemDescription(view: ProblemView): string {
  const prefix = `${view.adapter.displayName} #${view.pid}「${view.title}」仓颉语言题解`;
  const tagsPart = view.tags.length > 0 ? `，标签：${view.tags.slice(0, 4).join('、')}` : '';
  const body = view.entry.body ?? '';

  const ideaMatch = body.match(/##\s*思路\s*\n+([\s\S]*?)(?=\n##\s|$)/);
  const rawParagraph = ideaMatch?.[1]?.split(/\n\s*\n/)[0] ?? '';
  const summary = stripMarkdownAndLatex(rawParagraph);

  const combined = summary ? `${prefix}${tagsPart}。${summary}` : `${prefix}${tagsPart}，含思路分析、复杂度与完整仓颉实现。`;
  if (combined.length <= 155) return combined;
  return `${combined.slice(0, 154).trimEnd()}…`;
}
