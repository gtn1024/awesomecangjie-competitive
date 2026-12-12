import type { APIRoute } from 'astro';
import { getCollection } from 'astro:content';
import { recentSolutions, toProblemView } from '../lib/problem';
import {
  DEFAULT_DESCRIPTION,
  SITE_NAME,
  SITE_URL,
  buildProblemDescription,
  canonicalUrl,
} from '../lib/seo';

function escapeXml(value: string): string {
  return value
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&apos;');
}

const RSS_LIMIT = 50;

export const GET: APIRoute = async ({ site }) => {
  const base = site ?? new URL(SITE_URL);
  const problems = (await getCollection('problems')).map(toProblemView);
  const latest = recentSolutions([...problems], RSS_LIMIT);

  const itemsXml = latest
    .map((p) => {
      const link = canonicalUrl(`/${p.oj}/solution/${p.pid}/`, base);
      const title = `[${p.adapter.displayName} #${p.pid}] ${p.title}`;
      const description = buildProblemDescription(p);
      const pubDate = p.date ? `\n      <pubDate>${escapeXml(p.date.toUTCString())}</pubDate>` : '';
      const categories = p.tags
        .map((tag) => `\n      <category>${escapeXml(tag)}</category>`)
        .join('');

      return `    <item>
      <title>${escapeXml(title)}</title>
      <link>${escapeXml(link)}</link>
      <guid isPermaLink="true">${escapeXml(link)}</guid>${pubDate}
      <description>${escapeXml(description)}</description>${categories}
    </item>`;
    })
    .join('\n');

  const homeUrl = canonicalUrl('/', base);
  const feedUrl = canonicalUrl('/rss.xml', base);

  const xml = `<?xml version="1.0" encoding="UTF-8"?>
<rss version="2.0" xmlns:atom="http://www.w3.org/2005/Atom">
  <channel>
    <title>${escapeXml(SITE_NAME)}</title>
    <link>${escapeXml(homeUrl)}</link>
    <description>${escapeXml(DEFAULT_DESCRIPTION)}</description>
    <language>zh-CN</language>
    <atom:link href="${escapeXml(feedUrl)}" rel="self" type="application/rss+xml" />
${itemsXml}
  </channel>
</rss>
`;

  return new Response(xml, {
    headers: {
      'Content-Type': 'application/rss+xml; charset=utf-8',
    },
  });
};
