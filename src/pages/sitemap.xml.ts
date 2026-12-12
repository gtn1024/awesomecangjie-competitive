import type { APIRoute } from 'astro';
import { getCollection } from 'astro:content';
import {
  MIN_INDEXABLE_TAG_COUNT,
  PAGE_SIZE,
  groupProblemsByOj,
  groupProblemsByTag,
  toProblemView,
} from '../lib/problem';
import { SITE_URL, canonicalUrl } from '../lib/seo';

function escapeXml(value: string): string {
  return value
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&apos;');
}

interface SitemapEntry {
  loc: string;
  lastmod?: string;
}

export const GET: APIRoute = async ({ site }) => {
  const base = site ?? new URL(SITE_URL);
  const problems = (await getCollection('problems')).map(toProblemView);
  const byOj = groupProblemsByOj(problems);
  const byTag = groupProblemsByTag(problems);

  const entries: SitemapEntry[] = [
    { loc: canonicalUrl('/', base) },
    { loc: canonicalUrl('/tags/', base) },
  ];

  for (const [oj, list] of byOj) {
    if (list.length === 0) continue;
    entries.push({ loc: canonicalUrl(`/${oj}/`, base) });
    const totalPages = Math.max(1, Math.ceil(list.length / PAGE_SIZE));
    for (let page = 2; page <= totalPages; page++) {
      entries.push({ loc: canonicalUrl(`/${oj}/page/${page}/`, base) });
    }
  }

  for (const [tag, list] of byTag) {
    if (list.length < MIN_INDEXABLE_TAG_COUNT) continue;
    entries.push({ loc: canonicalUrl(`/tags/${encodeURIComponent(tag)}/`, base) });
  }

  for (const p of problems) {
    entries.push({
      loc: canonicalUrl(`/${p.oj}/solution/${p.pid}/`, base),
      lastmod: p.date?.toISOString().slice(0, 10),
    });
  }

  const urlsXml = entries
    .map((entry) => {
      const lastmodXml = entry.lastmod ? `<lastmod>${escapeXml(entry.lastmod)}</lastmod>` : '';
      return `  <url><loc>${escapeXml(entry.loc)}</loc>${lastmodXml}</url>`;
    })
    .join('\n');

  const body = `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${urlsXml}\n</urlset>\n`;

  return new Response(body, {
    headers: {
      'Content-Type': 'application/xml; charset=utf-8',
    },
  });
};
