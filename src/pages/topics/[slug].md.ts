import type { APIRoute } from 'astro';
import { renderTopicMarkdown } from '../../lib/markdownView';
import { SITE_URL } from '../../lib/seo';
import { loadTopicViews, type TopicView } from '../../lib/topic';

export async function getStaticPaths() {
  const topics = await loadTopicViews('zh-CN');
  return topics.map((topic) => ({
    params: { slug: topic.slug },
    props: { topic },
  }));
}

interface Props {
  topic: TopicView;
}

export const GET: APIRoute = ({ props, site }) => {
  const { topic } = props as Props;
  const content = renderTopicMarkdown(topic, site ?? new URL(SITE_URL));
  return new Response(content, {
    headers: {
      'Content-Type': 'text/markdown; charset=utf-8',
    },
  });
};
