import type { APIRoute } from 'astro';
import {
  getDifficultyTier,
  loadProblemViews,
  sortProblems,
} from '../../lib/problem';

export const GET: APIRoute = async () => {
  const problems = sortProblems(await loadProblemViews('zh-CN'));
  const items = problems.map((p) => ({
    oj: p.oj,
    ojName: p.adapter.displayName,
    pid: p.pid,
    title: p.title,
    difficulty: p.difficulty,
    tier: getDifficultyTier(p.difficulty),
    tags: p.tags,
  }));

  return new Response(JSON.stringify(items), {
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
    },
  });
};
