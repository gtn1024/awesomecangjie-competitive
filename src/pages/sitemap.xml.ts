import type { APIRoute } from 'astro';
import { DEFAULT_LOCALE, localePath } from '../lib/i18n';
import {
  MIN_INDEXABLE_TAG_COUNT,
  PAGE_SIZE,
  groupProblemsByOj,
  groupProblemsByTag,
  loadAllProblemViews,
  paginate,
  sortProblems,
} from '../lib/problem';
import { SITE_URL, canonicalUrl } from '../lib/seo';
import { loadTopicViews } from '../lib/topic';

function maxIsoDate(dates: Array<Date | undefined>): string | undefined {
  let latest: Date | undefined;
  for (const d of dates) {
    if (d && (!latest || d.getTime() > latest.getTime())) {
      latest = d;
    }
  }
  return latest?.toISOString().slice(0, 10);
}

function escapeXml(value: string): string {
  return value
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&apos;');
}

interface SitemapAlternate {
  hreflang: string;
  href: string;
}

interface SitemapEntry {
  loc: string;
  lastmod?: string;
  alternates?: SitemapAlternate[];
}

export const GET: APIRoute = async ({ site }) => {
  const base = site ?? new URL(SITE_URL);
  const allViews = await loadAllProblemViews();
  const zhViews = allViews.filter((v) => v.locale === DEFAULT_LOCALE);
  const topics = await loadTopicViews(DEFAULT_LOCALE, zhViews);
  const byOj = groupProblemsByOj(zhViews);
  const byTag = groupProblemsByTag(zhViews);

  const allProblemDates = zhViews.map((p) => p.lastModified ?? p.date);
  const allTopicDates = topics.map((t) => t.lastmod);
  const sortedZhViews = sortProblems(zhViews);
  const problemsTotalPages = Math.max(1, Math.ceil(sortedZhViews.length / PAGE_SIZE));

  const entries: SitemapEntry[] = [
    { loc: canonicalUrl('/', base), lastmod: maxIsoDate([...allProblemDates, ...allTopicDates]) },
    { loc: canonicalUrl('/problems/', base), lastmod: maxIsoDate(allProblemDates) },
    { loc: canonicalUrl('/topics/', base), lastmod: maxIsoDate(allTopicDates) },
    { loc: canonicalUrl('/tags/', base), lastmod: maxIsoDate(allProblemDates) },
  ];

  for (let page = 2; page <= problemsTotalPages; page++) {
    const pageItems = paginate(sortedZhViews, page).items;
    entries.push({
      loc: canonicalUrl(`/problems/page/${page}/`, base),
      lastmod: maxIsoDate(pageItems.map((p) => p.lastModified ?? p.date)),
    });
  }

  for (const topic of topics) {
    entries.push({
      loc: canonicalUrl(`/topics/${topic.slug}/`, base),
      lastmod: topic.lastmod?.toISOString().slice(0, 10),
    });
  }

  for (const [oj, list] of byOj) {
    if (list.length === 0) continue;
    entries.push({
      loc: canonicalUrl(`/${oj}/`, base),
      lastmod: maxIsoDate(list.map((p) => p.lastModified ?? p.date)),
    });
    const totalPages = Math.max(1, Math.ceil(list.length / PAGE_SIZE));
    for (let page = 2; page <= totalPages; page++) {
      const pageItems = paginate(list, page).items;
      entries.push({
        loc: canonicalUrl(`/${oj}/page/${page}/`, base),
        lastmod: maxIsoDate(pageItems.map((p) => p.lastModified ?? p.date)),
      });
    }
  }

  for (const [tag, list] of byTag) {
    if (list.length < MIN_INDEXABLE_TAG_COUNT) continue;
    entries.push({
      loc: canonicalUrl(`/tags/${encodeURIComponent(tag)}/`, base),
      lastmod: maxIsoDate(list.map((p) => p.lastModified ?? p.date)),
    });
  }

  for (const p of allViews) {
    const loc = canonicalUrl(localePath(p.locale, `/${p.oj}/solution/${p.pid}/`), base);
    const alternates =
      p.availableLocales.length > 1
        ? [
            ...p.availableLocales.map((locCode) => ({
              hreflang: locCode,
              href: canonicalUrl(localePath(locCode, `/${p.oj}/solution/${p.pid}/`), base),
            })),
            {
              hreflang: 'x-default',
              href: canonicalUrl(
                localePath(
                  p.availableLocales.includes(DEFAULT_LOCALE)
                    ? DEFAULT_LOCALE
                    : p.availableLocales[0],
                  `/${p.oj}/solution/${p.pid}/`,
                ),
                base,
              ),
            },
          ]
        : undefined;

    entries.push({
      loc,
      lastmod: (p.lastModified ?? p.date)?.toISOString().slice(0, 10),
      alternates,
    });
  }

  const urlsXml = entries
    .map((entry) => {
      const lastmodXml = entry.lastmod ? `<lastmod>${escapeXml(entry.lastmod)}</lastmod>` : '';
      const altsXml = entry.alternates
        ? entry.alternates
            .map(
              (a) =>
                `<xhtml:link rel="alternate" hreflang="${escapeXml(a.hreflang)}" href="${escapeXml(a.href)}" />`,
            )
            .join('')
        : '';
      return `  <url><loc>${escapeXml(entry.loc)}</loc>${lastmodXml}${altsXml}</url>`;
    })
    .join('\n');

  const body = `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml">\n${urlsXml}\n</urlset>\n`;

  return new Response(body, {
    headers: {
      'Content-Type': 'application/xml; charset=utf-8',
    },
  });
};
