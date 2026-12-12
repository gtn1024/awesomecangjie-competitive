import type { ProblemView } from './problem';
import type { TopicView } from './topic';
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
  if (view.lastModified) {
    const modStr = view.lastModified.toISOString().slice(0, 10);
    const pubStr = view.date?.toISOString().slice(0, 10);
    if (modStr !== pubStr) {
      const label = locale === 'en' ? 'Updated' : '更新日期';
      metaLines.push(`- ${label}: ${modStr}`);
    }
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

export function renderTopicMarkdown(topic: TopicView, siteBase: URL): string {
  const webUrl = canonicalUrl(`/topics/${topic.slug}/`, siteBase);
  const diffSummary = topic.difficultyCounts
    .map((d) => `${d.tier} ${d.count}`)
    .join(' / ');

  const metaLines: string[] = [
    `- 专题简介: ${topic.summary}`,
    `- 覆盖题数: ${topic.problems.length} 题`,
  ];
  if (diffSummary) {
    metaLines.push(`- 难度分布: ${diffSummary}`);
  }
  metaLines.push(`- 涵盖标签: ${topic.tags.join(', ')}`);
  metaLines.push(`- 网页版链接: ${webUrl}`);

  const expanded = expandCodeIncludesInMarkdown(
    topic.entry.body ?? '',
    topic.entry.filePath,
  );
  const body = unwrapDetailsBlocks(expanded);

  const sections: string[] = [
    `# ${topic.title}`,
    metaLines.join('\n'),
    body,
  ];

  if (topic.featured.length > 0) {
    const featLines = ['## 精选代表题', ''];
    for (const { problem: p, note } of topic.featured) {
      const mdUrl = new URL(`/${p.oj}/solution/${p.pid}.md`, siteBase).href;
      const ojName = getOjDisplayName(p.adapter, p.locale);
      const diff = p.difficulty ? ` (${p.difficulty})` : '';
      featLines.push(`- [${ojName} #${p.pid} ${p.title}](${mdUrl})${diff}: ${note}`);
    }
    sections.push(featLines.join('\n'));
  }

  if (topic.groups.length > 0) {
    const groupLines = ['## 分组题单', ''];
    for (const group of topic.groups) {
      groupLines.push(`### ${group.title} (${group.items.length})`, '');
      if (group.description) {
        groupLines.push(group.description, '');
      }
      for (const p of group.items) {
        const mdUrl = new URL(`/${p.oj}/solution/${p.pid}.md`, siteBase).href;
        const ojName = getOjDisplayName(p.adapter, p.locale);
        const meta: string[] = [];
        if (p.difficulty) meta.push(p.difficulty);
        if (p.tags.length > 0) meta.push(p.tags.slice(0, 3).join('/'));
        const suffix = meta.length > 0 ? ` (${meta.join(' · ')})` : '';
        groupLines.push(`- [${ojName} #${p.pid} ${p.title}](${mdUrl})${suffix}`);
      }
      groupLines.push('');
    }
    sections.push(groupLines.join('\n').trimEnd());
  }

  return `${sections.filter(Boolean).join('\n\n')}\n`;
}
