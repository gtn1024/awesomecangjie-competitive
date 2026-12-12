import type { APIRoute } from 'astro';
import { getCollection } from 'astro:content';
import { assertOjRegistered, groupProblemsByOj, toProblemView } from '../../lib/problem';

export async function getStaticPaths() {
  const entries = await getCollection('problems');
  const byOj = groupProblemsByOj(entries.map(toProblemView));
  const paths = [];

  for (const [oj, list] of byOj) {
    if (list.length === 0) continue;
    assertOjRegistered(oj);
    paths.push({
      params: { oj },
      props: {
        items: list.map((p) => ({ pid: p.pid, title: p.title })),
      },
    });
  }

  return paths;
}

interface Props {
  items: Array<{ pid: string; title: string }>;
}

export const GET: APIRoute = ({ props }) => {
  const { items } = props as Props;
  return new Response(JSON.stringify(items), {
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
    },
  });
};
