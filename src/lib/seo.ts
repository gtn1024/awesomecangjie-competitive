import type { ProblemView } from './problem';
import { getOjDisplayName } from '../adapters/types';
import { UI_TEXT, localePath } from './i18n';

export const SITE_URL = 'https://competitive.awesomecangjie.com';
export const SITE_NAME = 'Awesome Cangjie Competitive';
export const SITE_SHORT_NAME = 'Awesome Cangjie';
export const REPO_URL = 'https://github.com/gtn1024/awesomecangjie-competitive';
export const DEFAULT_DESCRIPTION =
  '用华为仓颉编程语言（Cangjie）刷算法竞赛题的开源题解库，包含思路分析、复杂度推导与可 AC 仓颉代码实现。';

export function canonicalUrl(pathname: string, site?: URL): string {
  const base = site ?? new URL(SITE_URL);
  return new URL(pathname, base).href;
}

function stripMarkdownAndLatex(raw: string): string {
  return raw
    .replace(/<details[\s\S]*?<\/details>/gi, ' ')
    .replace(/```[\s\S]*?```/g, ' ')
    .replace(/`([^`]+)`/g, '$1')
    .replace(/\$\$[\s\S]*?\$\$/g, ' ')
    .replace(/\$([^$]+)\$/g, '$1')
    .replace(/!\[[^\]]*\]\([^)]*\)/g, ' ')
    .replace(/\[([^\]]+)\]\([^)]*\)/g, '$1')
    .replace(/<[^>]+>/g, ' ')
    .replace(/^#{1,6}\s+/gm, '')
    .replace(/[*_~>-]/g, ' ')
    .replace(/\s+/g, ' ')
    .trim();
}

export function buildProblemDescription(view: ProblemView): string {
  if (view.description) return view.description;

  const ojName = getOjDisplayName(view.adapter, view.locale);
  const body = view.entry.body ?? '';

  if (view.locale === 'en') {
    const prefix = `${ojName} #${view.pid} "${view.title}" Cangjie solution`;
    const tagsPart = view.tags.length > 0 ? ` (${view.tags.slice(0, 4).join(', ')})` : '';
    const ideaMatch = body.match(/##\s*(?:Approach|Solution|Analysis|Idea)\s*\n+([\s\S]*?)(?=\n##\s|$)/i);
    const rawParagraph = ideaMatch?.[1]?.split(/\n\s*\n/)[0] ?? '';
    const summary = stripMarkdownAndLatex(rawParagraph);
    const combined = summary
      ? `${prefix}${tagsPart}. ${summary}`
      : `${prefix}${tagsPart} with algorithm analysis, complexity bounds, and AC Cangjie code.`;
    if (combined.length <= 160) return combined;
    return `${combined.slice(0, 159).trimEnd()}…`;
  }

  const prefix = `${ojName} #${view.pid}「${view.title}」仓颉语言题解`;
  const tagsPart = view.tags.length > 0 ? `，标签：${view.tags.slice(0, 4).join('、')}` : '';

  const ideaMatch = body.match(/##\s*思路\s*\n+([\s\S]*?)(?=\n##\s|$)/);
  const rawParagraph = ideaMatch?.[1]?.split(/\n\s*\n/)[0] ?? '';
  const summary = stripMarkdownAndLatex(rawParagraph);

  const combined = summary ? `${prefix}${tagsPart}。${summary}` : `${prefix}${tagsPart}，含思路分析、复杂度与完整仓颉实现。`;
  if (combined.length <= 155) return combined;
  return `${combined.slice(0, 154).trimEnd()}…`;
}

export interface BreadcrumbItem {
  name: string;
  url: string;
}

export function buildBreadcrumbJsonLd(items: BreadcrumbItem[]): Record<string, unknown> {
  return {
    '@context': 'https://schema.org',
    '@type': 'BreadcrumbList',
    itemListElement: items.map((item, idx) => ({
      '@type': 'ListItem',
      position: idx + 1,
      name: item.name,
      item: item.url,
    })),
  };
}

export function buildWebsiteJsonLd(siteUrl: string): Record<string, unknown>[] {
  return [
    {
      '@context': 'https://schema.org',
      '@type': 'WebSite',
      name: SITE_NAME,
      alternateName: SITE_SHORT_NAME,
      url: siteUrl,
      inLanguage: 'zh-CN',
      description: DEFAULT_DESCRIPTION,
      publisher: {
        '@type': 'Organization',
        name: SITE_SHORT_NAME,
        url: siteUrl,
        sameAs: [REPO_URL],
      },
    },
  ];
}

export function buildProblemJsonLd(
  view: ProblemView,
  pageUrl: string,
  description: string,
  siteUrl: string,
): Record<string, unknown>[] {
  const ojName = getOjDisplayName(view.adapter, view.locale);
  const ui = UI_TEXT[view.locale];
  const base = new URL(siteUrl);

  const article: Record<string, unknown> = {
    '@context': 'https://schema.org',
    '@type': 'TechArticle',
    headline: `${view.title} (${ojName} #${view.pid}) ${ui.solutionSuffix}`,
    description,
    url: pageUrl,
    mainEntityOfPage: pageUrl,
    inLanguage: view.locale,
    programmingLanguage: 'Cangjie',
    isPartOf: {
      '@type': 'WebSite',
      name: SITE_NAME,
      url: siteUrl,
    },
    publisher: {
      '@type': 'Organization',
      name: SITE_SHORT_NAME,
      url: siteUrl,
      sameAs: [REPO_URL],
    },
  };

  if (view.tags.length > 0) {
    article.keywords = view.tags;
  }
  if (view.date) {
    article.datePublished = view.date.toISOString();
  }
  if (view.sourceUrl) {
    article.about = {
      '@type': 'Thing',
      name: `${ojName} #${view.pid} ${view.title}`,
      url: view.sourceUrl,
    };
  }

  const breadcrumbs = buildBreadcrumbJsonLd([
    { name: ui.home, url: canonicalUrl('/', base) },
    { name: ojName, url: canonicalUrl(localePath('zh-CN', `/${view.oj}/`), base) },
    { name: `#${view.pid} ${view.title}`, url: pageUrl },
  ]);

  return [article, breadcrumbs];
}

export interface CollectionItemEntry {
  name: string;
  url: string;
}

export function buildCollectionJsonLd(
  name: string,
  description: string,
  pageUrl: string,
  breadcrumbs: BreadcrumbItem[],
  items?: CollectionItemEntry[],
): Record<string, unknown>[] {
  const collection: Record<string, unknown> = {
    '@context': 'https://schema.org',
    '@type': 'CollectionPage',
    name,
    description,
    url: pageUrl,
    inLanguage: 'zh-CN',
  };

  if (items && items.length > 0) {
    collection.mainEntity = {
      '@type': 'ItemList',
      numberOfItems: items.length,
      itemListElement: items.slice(0, 30).map((it, idx) => ({
        '@type': 'ListItem',
        position: idx + 1,
        name: it.name,
        url: it.url,
      })),
    };
  }

  return [collection, buildBreadcrumbJsonLd(breadcrumbs)];
}
