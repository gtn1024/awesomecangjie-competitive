import type { APIRoute } from 'astro';
import { getCollection, type CollectionEntry } from 'astro:content';
import { assertOjRegistered, toProblemView } from '../../../lib/problem';
import { SITE_URL, canonicalUrl } from '../../../lib/seo';

export async function getStaticPaths() {
  const entries = await getCollection('problems');
  return entries.map((entry) => {
    assertOjRegistered(entry.data.oj);
    return {
      params: { oj: entry.data.oj, pid: entry.data.pid },
      props: { entry },
    };
  });
}

interface Props {
  entry: CollectionEntry<'problems'>;
}

function unwrapDetailsBlocks(markdown: string): string {
  return markdown
    .replace(/<details>\s*\n?/gi, '')
    .replace(/<summary>[\s\S]*?<\/summary>\s*\n?/gi, '')
    .replace(/\n?<\/details>/gi, '')
    .replace(/\n{3,}/g, '\n\n')
    .trim();
}

export const GET: APIRoute = ({ props, site }) => {
  const { entry } = props as Props;
  const view = toProblemView(entry);
  const base = site ?? new URL(SITE_URL);
  const webUrl = canonicalUrl(`/${view.oj}/solution/${view.pid}/`, base);

  const metaLines: string[] = [
    `- OJ: ${view.adapter.displayName} (${view.adapter.id})`,
    `- 题号: #${view.pid}`,
    '- 编程语言: 仓颉 (Cangjie)',
  ];
  if (view.difficulty) metaLines.push(`- 难度: ${view.difficulty}`);
  if (view.timeLimit) metaLines.push(`- 时间限制: ${view.timeLimit}`);
  if (view.memoryLimit) metaLines.push(`- 空间限制: ${view.memoryLimit}`);
  if (view.tags.length > 0) metaLines.push(`- 标签: ${view.tags.join(', ')}`);
  if (view.date) metaLines.push(`- 发布日期: ${view.date.toISOString().slice(0, 10)}`);
  if (view.sourceUrl) metaLines.push(`- 原题链接: ${view.sourceUrl}`);
  metaLines.push(`- 网页版链接: ${webUrl}`);

  const body = unwrapDetailsBlocks(entry.body ?? '');
  const content = `# ${view.title}\n\n${metaLines.join('\n')}\n\n${body}\n`;

  return new Response(content, {
    headers: {
      'Content-Type': 'text/markdown; charset=utf-8',
    },
  });
};
