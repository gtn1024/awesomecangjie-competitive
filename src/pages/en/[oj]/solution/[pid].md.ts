import type { APIRoute } from 'astro';
import { loadProblemViews, type ProblemView } from '../../../../lib/problem';
import { renderProblemMarkdown } from '../../../../lib/markdownView';
import { SITE_URL } from '../../../../lib/seo';

export async function getStaticPaths() {
  const views = await loadProblemViews('en');
  return views.map((view) => ({
    params: { oj: view.oj, pid: view.pid },
    props: { view },
  }));
}

interface Props {
  view: ProblemView;
}

export const GET: APIRoute = ({ props, site }) => {
  const { view } = props as Props;
  const content = renderProblemMarkdown(view, site ?? new URL(SITE_URL));
  return new Response(content, {
    headers: {
      'Content-Type': 'text/markdown; charset=utf-8',
    },
  });
};
