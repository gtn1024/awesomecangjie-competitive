import type { APIRoute } from 'astro';
import { listOjs } from '../adapters/registry';
import {
  MIN_INDEXABLE_TAG_COUNT,
  groupProblemsByOj,
  groupProblemsByTag,
  loadProblemViews,
} from '../lib/problem';
import {
  DEFAULT_DESCRIPTION,
  REPO_URL,
  SITE_NAME,
  SITE_URL,
  canonicalUrl,
  getDefaultCangjieVersion,
} from '../lib/seo';
import { loadTopicViews } from '../lib/topic';

export const GET: APIRoute = async ({ site }) => {
  const base = site ?? new URL(SITE_URL);
  const problems = await loadProblemViews('zh-CN');
  const topics = await loadTopicViews('zh-CN', problems);
  const byOj = groupProblemsByOj(problems);
  const byTag = groupProblemsByTag(problems);
  const adapters = listOjs().filter((a) => (byOj.get(a.id)?.length ?? 0) > 0);
  const cangjieVersion = getDefaultCangjieVersion();
  const indexableTags = [...byTag.entries()]
    .filter(([, list]) => list.length >= MIN_INDEXABLE_TAG_COUNT)
    .sort((a, b) => b[1].length - a[1].length);

  const lines: string[] = [
    `# ${SITE_NAME}`,
    '',
    `> ${DEFAULT_DESCRIPTION} An open-source "Cangjie for Competitive Programming" knowledge base covering algorithm topic guides, Cangjie-specific implementation idioms, complexity analysis, and CI-compiled AC solutions.`,
    '',
    '## 站点说明',
    '',
    `- 站点地址: ${canonicalUrl('/', base)}`,
    `- GitHub 仓库: ${REPO_URL}`,
    `- 算法专题总数: ${topics.length}`,
    `- 题解总数: ${problems.length}`,
    `- 仓颉校验版本: Cangjie ${cangjieVersion}（CI 编译验证）`,
    `- 支持 OJ: ${adapters.map((a) => `${a.displayName} (${a.id})`).join('、')}`,
    `- 纯 Markdown 专题端点: ${canonicalUrl('/', base)}topics/{slug}.md`,
    `- 纯 Markdown 题解端点: ${canonicalUrl('/', base)}{oj}/solution/{pid}.md`,
    `- RSS 订阅: ${canonicalUrl('/rss.xml', base)}`,
    `- Sitemap: ${canonicalUrl('/sitemap.xml', base)}`,
    '',
    '## 核心算法专题',
    '',
    ...topics.map(
      (t) =>
        `- [${t.title}](${new URL(`/topics/${t.slug}.md`, base).href}): ${t.problems.length} 题 — ${t.summary}`,
    ),
    '',
    '## OJ 题库',
    '',
    ...adapters.map((a) => {
      const count = byOj.get(a.id)?.length ?? 0;
      const ver = a.cangjie ? ` (Cangjie ${a.cangjie.version})` : '';
      return `- [${a.displayName} (${a.id})](${canonicalUrl(`/${a.id}/`, base)}): 共 ${count} 题${ver}`;
    }),
    '',
    '## 核心算法标签',
    '',
    ...indexableTags.map(
      ([tag, list]) =>
        `- [${tag}](${canonicalUrl(`/tags/${encodeURIComponent(tag)}/`, base)}): ${list.length} 题`,
    ),
    '',
    '## 题解索引',
    '',
  ];

  for (const adapter of adapters) {
    const list = byOj.get(adapter.id) ?? [];
    lines.push(`### ${adapter.displayName} (${adapter.id})`, '');
    for (const p of list) {
      const mdUrl = new URL(`/${p.oj}/solution/${p.pid}.md`, base).href;
      const meta: string[] = [];
      if (p.difficulty) meta.push(p.difficulty);
      if (p.tags.length > 0) meta.push(p.tags.join('/'));
      const suffix = meta.length > 0 ? `: ${meta.join(' · ')}` : '';
      lines.push(`- [#${p.pid} ${p.title}](${mdUrl})${suffix}`);
    }
    lines.push('');
  }

  return new Response(`${lines.join('\n')}`, {
    headers: {
      'Content-Type': 'text/plain; charset=utf-8',
    },
  });
};
