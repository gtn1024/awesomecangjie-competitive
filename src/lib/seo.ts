import fs from 'node:fs';
import path from 'node:path';
import type { ProblemView } from './problem';
import { listOjs } from '../adapters/registry';
import { getOjDisplayName } from '../adapters/types';
import { UI_TEXT, localePath, type Locale } from './i18n';

export const SITE_URL = 'https://competitive.awesomecangjie.com';
export const SITE_NAME = 'Awesome Cangjie Competitive';
export const SITE_SHORT_NAME = 'Awesome Cangjie';
export const REPO_URL = 'https://github.com/gtn1024/awesomecangjie-competitive';
export const CANGJIE_SITE_URL = 'https://cangjie-lang.cn/';
export const DEFAULT_OG_IMAGE_PATH = '/og-default.png';
export const DEFAULT_OG_IMAGE_WIDTH = 1200;
export const DEFAULT_OG_IMAGE_HEIGHT = 630;
export const DEFAULT_DESCRIPTION =
  '面向华为仓颉编程语言（Cangjie）的算法竞赛开源站，提供算法专题导读、仓颉实现要点与经编译校验的可 AC 竞赛题解。';

export function getDefaultCangjieVersion(): string {
  for (const adapter of listOjs()) {
    if (adapter.cangjie?.version) return adapter.cangjie.version;
  }
  return '1.0.5';
}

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
  const base = new URL(siteUrl);
  return [
    {
      '@context': 'https://schema.org',
      '@type': 'WebSite',
      name: SITE_NAME,
      alternateName: SITE_SHORT_NAME,
      url: siteUrl,
      inLanguage: ['zh-CN', 'en'],
      description: DEFAULT_DESCRIPTION,
      knowsAbout: [
        'Cangjie Programming Language',
        '仓颉编程语言',
        'Competitive Programming',
        'Algorithms',
        'Data Structures',
      ],
      image: canonicalUrl(DEFAULT_OG_IMAGE_PATH, base),
      publisher: {
        '@type': 'Organization',
        name: SITE_SHORT_NAME,
        url: siteUrl,
        logo: canonicalUrl('/favicon-192.png', base),
        sameAs: [REPO_URL],
      },
    },
  ];
}

function resolveSolutionCodeUrl(filePath: string | undefined, pageUrl: string): string {
  if (!filePath) return pageUrl;
  const solutionPath = path.join(path.dirname(path.resolve(process.cwd(), filePath)), 'solution.cj');
  if (!fs.existsSync(solutionPath)) return pageUrl;
  const relPosix = path.relative(process.cwd(), solutionPath).split(path.sep).join('/');
  return `${REPO_URL}/blob/master/${relPosix}`;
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
  const orgPublisher = {
    '@type': 'Organization',
    name: SITE_SHORT_NAME,
    url: siteUrl,
    logo: canonicalUrl('/favicon-192.png', base),
    sameAs: [REPO_URL],
  };

  const sourceCode: Record<string, unknown> = {
    '@type': 'SoftwareSourceCode',
    name: `${view.title} (${ojName} #${view.pid}) Cangjie Source Code`,
    programmingLanguage: {
      '@type': 'ComputerLanguage',
      name: 'Cangjie',
      alternateName: '仓颉',
      url: CANGJIE_SITE_URL,
    },
    codeRepository: REPO_URL,
    url: resolveSolutionCodeUrl(view.entry.filePath, pageUrl),
  };

  if (view.adapter.cangjie) {
    sourceCode.runtimePlatform = `Cangjie ${view.adapter.cangjie.version}`;
  }

  const article: Record<string, unknown> = {
    '@context': 'https://schema.org',
    '@type': 'TechArticle',
    headline: `${view.title} (${ojName} #${view.pid}) ${ui.solutionSuffix}`,
    description,
    url: pageUrl,
    mainEntityOfPage: pageUrl,
    inLanguage: view.locale,
    image: canonicalUrl(DEFAULT_OG_IMAGE_PATH, base),
    author: orgPublisher,
    isPartOf: {
      '@type': 'WebSite',
      name: SITE_NAME,
      url: siteUrl,
    },
    publisher: orgPublisher,
    hasPart: sourceCode,
  };

  if (view.tags.length > 0) {
    article.keywords = view.tags;
  }
  if (view.date) {
    article.datePublished = view.date.toISOString();
  }
  if (view.lastModified) {
    article.dateModified = view.lastModified.toISOString();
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
  inLanguage: Locale = 'zh-CN',
): Record<string, unknown>[] {
  const collection: Record<string, unknown> = {
    '@context': 'https://schema.org',
    '@type': 'CollectionPage',
    name,
    description,
    url: pageUrl,
    inLanguage,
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
