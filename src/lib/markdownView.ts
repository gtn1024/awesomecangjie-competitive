import type { ProblemView } from './problem';
import { getOjDisplayName } from '../adapters/types';
import { expandCodeIncludesInMarkdown } from './includeCode';
import { localePath, translateDifficulty } from './i18n';
import { canonicalUrl } from './seo';

function unwrapDetailsBlocks(markdown: string): string {
  return markdown
    .replace(/<details>\s*\n?/gi, '')
    .replace(/<summary>[\s\S]*?<\/summary>\s*\n?/gi, '')
    .replace(/\n?<\/details>/gi, '')
    .replace(/\n{3,}/g, '\n\n')
    .trim();
}

export function renderProblemMarkdown(view: ProblemView, siteBase: URL): string {
  const { locale, adapter } = view;
  const ojName = getOjDisplayName(adapter, locale);
  const webUrl = canonicalUrl(
    localePath(locale, `/${view.oj}/solution/${view.pid}/`),
    siteBase,
  );

  const cangjieLabel = adapter.cangjie
    ? `Cangjie ${adapter.cangjie.version}`
    : 'Cangjie';

  const metaLines: string[] =
    locale === 'en'
      ? [
          `- OJ: ${ojName} (${adapter.id})`,
          `- Problem ID: #${view.pid}`,
          `- Programming Language: ${cangjieLabel}`,
        ]
      : [
          `- OJ: ${ojName} (${adapter.id})`,
          `- 题号: #${view.pid}`,
          `- 编程语言: 仓颉 (${cangjieLabel})`,
        ];

  if (view.difficulty) {
    const label = locale === 'en' ? 'Difficulty' : '难度';
    metaLines.push(`- ${label}: ${translateDifficulty(view.difficulty, locale)}`);
  }
  if (view.timeLimit) {
    const label = locale === 'en' ? 'Time Limit' : '时间限制';
    metaLines.push(`- ${label}: ${view.timeLimit}`);
  }
  if (view.memoryLimit) {
    const label = locale === 'en' ? 'Memory Limit' : '空间限制';
    metaLines.push(`- ${label}: ${view.memoryLimit}`);
  }
  if (view.tags.length > 0) {
    const label = locale === 'en' ? 'Tags' : '标签';
    metaLines.push(`- ${label}: ${view.tags.join(', ')}`);
  }
  if (view.date) {
    const label = locale === 'en' ? 'Published' : '发布日期';
    metaLines.push(`- ${label}: ${view.date.toISOString().slice(0, 10)}`);
  }
  if (view.sourceUrl) {
    const label = locale === 'en' ? 'Problem URL' : '原题链接';
    metaLines.push(`- ${label}: ${view.sourceUrl}`);
  }
  const webLabel = locale === 'en' ? 'Web URL' : '网页版链接';
  metaLines.push(`- ${webLabel}: ${webUrl}`);

  const expanded = expandCodeIncludesInMarkdown(
    view.entry.body ?? '',
    view.entry.filePath,
  );
  const body = unwrapDetailsBlocks(expanded);
  return `# ${view.title}\n\n${metaLines.join('\n')}\n\n${body}\n`;
}
