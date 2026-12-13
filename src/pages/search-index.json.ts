import type { APIRoute } from 'astro';
import { loadProblemViews } from '../lib/problem';
import { loadTopicViews } from '../lib/topic';

export const GET: APIRoute = async () => {
  const problems = await loadProblemViews('zh-CN');
  const topics = await loadTopicViews('zh-CN', problems);

  const topicItems = topics.map((t) => ({
    type: 'topic' as const,
    url: `/topics/${t.slug}/`,
    slug: t.slug,
    title: t.title,
    shortTitle: t.shortTitle,
    summary: t.summary,
    count: t.problems.length,
    tags: t.tags,
  }));

  const problemItems = problems.map((p) => ({
    type: 'problem' as const,
    url: `/${p.oj}/solution/${p.pid}/`,
    oj: p.oj,
    ojName: p.adapter.displayName,
    pid: p.pid,
    title: p.title,
    difficulty: p.difficulty,
    tags: p.tags,
  }));

  return new Response(JSON.stringify([...topicItems, ...problemItems]), {
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
    },
  });
};
