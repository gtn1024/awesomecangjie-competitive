import type { APIRoute } from 'astro';
import {
  assertOjRegistered,
  getDifficultyTier,
  groupProblemsByOj,
  loadProblemViews,
} from '../../lib/problem';

export async function getStaticPaths() {
  const byOj = groupProblemsByOj(await loadProblemViews('zh-CN'));
  const paths = [];

  for (const [oj, list] of byOj) {
    if (list.length === 0) continue;
    assertOjRegistered(oj);
    paths.push({
      params: { oj },
      props: {
        items: list.map((p) => ({
          pid: p.pid,
          title: p.title,
          difficulty: p.difficulty,
          tier: getDifficultyTier(p.difficulty),
        })),
      },
    });
  }

  return paths;
}

interface Props {
  items: Array<{ pid: string; title: string; difficulty?: string; tier?: string }>;
}

export const GET: APIRoute = ({ props }) => {
  const { items } = props as Props;
  return new Response(JSON.stringify(items), {
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
    },
  });
};
