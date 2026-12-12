import { getCollection, type CollectionEntry } from 'astro:content';
import { getOjDisplayName } from '../adapters/types';
import { gitDirLastModified } from './gitDate';
import {
  DEFAULT_LOCALE,
  SUPPORTED_LOCALES,
  isLocale,
  type Locale,
} from './i18n';
import {
  DIFFICULTY_TIERS,
  countDifficultyTiers,
  getDifficultyTier,
  loadProblemViews,
  normalizeTag,
  type DifficultyTier,
  type ProblemView,
} from './problem';

export type TopicEntry = CollectionEntry<'topics'>;
export type TopicMetaEntry = CollectionEntry<'topicMeta'>;

export interface TopicGroupView {
  title: string;
  description?: string;
  tags: string[];
  items: ProblemView[];
}

export interface FeaturedProblemView {
  problem: ProblemView;
  note: string;
}

export interface TopicView {
  slug: string;
  order: number;
  locale: Locale;
  availableLocales: Locale[];
  title: string;
  shortTitle: string;
  summary: string;
  description: string;
  tags: string[];
  problems: ProblemView[];
  difficultyCounts: Array<{ tier: DifficultyTier; count: number }>;
  groups: TopicGroupView[];
  featured: FeaturedProblemView[];
  relatedTopicSlugs: string[];
  lastmod?: Date;
  entry: TopicEntry;
}

function parseTopicEntryId(id: string): { slug: string; locale: Locale } {
  const parts = id.split('/');
  if (parts.length !== 2) {
    throw new Error(
      `Invalid topic entry id "${id}". Expected "<slug>/<locale>".`,
    );
  }
  const [slug, stem] = parts;
  if (!isLocale(stem)) {
    throw new Error(
      `Unsupported locale "${stem}" in topic "${id}". Expected one of: ${SUPPORTED_LOCALES.join(', ')}.`,
    );
  }
  return { slug, locale: stem };
}

function normalizeUniqueTags(rawTags: string[]): string[] {
  const seen = new Set<string>();
  const out: string[] = [];
  for (const raw of rawTags) {
    const tag = normalizeTag(raw);
    if (tag && !seen.has(tag)) {
      seen.add(tag);
      out.push(tag);
    }
  }
  return out;
}

function difficultyRank(difficulty?: string): number {
  const tier = getDifficultyTier(difficulty);
  if (!tier) return 99;
  const idx = DIFFICULTY_TIERS.indexOf(tier);
  return idx >= 0 ? idx : 99;
}

export function sortTopicProblems(items: ProblemView[]): ProblemView[] {
  return [...items].sort(
    (a, b) =>
      difficultyRank(a.difficulty) - difficultyRank(b.difficulty) ||
      (a.oj === b.oj
        ? a.pid.localeCompare(b.pid, 'en', { numeric: true })
        : a.oj.localeCompare(b.oj, 'en')),
  );
}

export async function loadTopicViews(
  locale: Locale = DEFAULT_LOCALE,
  problemsPool?: ProblemView[],
): Promise<TopicView[]> {
  const [metaEntries, mdEntries, problems] = await Promise.all([
    getCollection('topicMeta'),
    getCollection('topics'),
    problemsPool ? Promise.resolve(problemsPool) : loadProblemViews(locale),
  ]);

  const metaMap = new Map<string, TopicMetaEntry>();
  for (const meta of metaEntries) {
    metaMap.set(meta.id, meta);
  }

  const problemByKey = new Map<string, ProblemView>();
  for (const p of problems) {
    problemByKey.set(`${p.oj}/${p.pid}`, p);
  }

  const localesBySlug = new Map<string, Set<Locale>>();
  const parsedEntries: Array<{
    slug: string;
    locale: Locale;
    entry: TopicEntry;
  }> = [];

  for (const entry of mdEntries) {
    const parsed = parseTopicEntryId(entry.id);
    parsedEntries.push({ ...parsed, entry });
    let set = localesBySlug.get(parsed.slug);
    if (!set) {
      set = new Set<Locale>();
      localesBySlug.set(parsed.slug, set);
    }
    set.add(parsed.locale);
  }

  const views: TopicView[] = [];

  for (const { slug, locale: entryLocale, entry } of parsedEntries) {
    if (entryLocale !== locale) continue;

    const meta = metaMap.get(slug);
    if (!meta) {
      throw new Error(`Missing meta.yaml for topic "${slug}".`);
    }
    if (meta.data.slug !== slug) {
      throw new Error(
        `meta.yaml mismatch in topic "${slug}": slug="${meta.data.slug}".`,
      );
    }

    const tags = normalizeUniqueTags(meta.data.tags);
    const topicTagSet = new Set(tags);

    const matched = sortTopicProblems(
      problems.filter((p) => p.tags.some((t) => topicTagSet.has(t))),
    );

    const assignedKeys = new Set<string>();
    const groups: TopicGroupView[] = [];

    for (const groupSpec of meta.data.groups) {
      const groupTags = normalizeUniqueTags(groupSpec.tags);
      const groupTagSet = new Set(groupTags);
      const groupItems: ProblemView[] = [];

      for (const p of matched) {
        const key = `${p.oj}/${p.pid}`;
        if (assignedKeys.has(key)) continue;
        if (p.tags.some((t) => groupTagSet.has(t))) {
          assignedKeys.add(key);
          groupItems.push(p);
        }
      }

      if (groupItems.length > 0) {
        groups.push({
          title: groupSpec.title,
          description: groupSpec.description,
          tags: groupTags,
          items: groupItems,
        });
      }
    }

    const leftover = matched.filter(
      (p) => !assignedKeys.has(`${p.oj}/${p.pid}`),
    );
    if (leftover.length > 0) {
      groups.push({
        title: meta.data.fallbackGroupTitle,
        tags,
        items: leftover,
      });
    }

    const featured: FeaturedProblemView[] = meta.data.featured.map((item) => {
      const found = problemByKey.get(item.key);
      if (!found) {
        throw new Error(
          `Featured problem "${item.key}" in topic "${slug}" was not found.`,
        );
      }
      return { problem: found, note: item.note };
    });

    const difficultyCounts = countDifficultyTiers(matched);

    let lastmod = entry.filePath ? gitDirLastModified(entry.filePath) : undefined;
    for (const p of matched) {
      const pMod = p.lastModified ?? p.date;
      if (pMod && (!lastmod || pMod.getTime() > lastmod.getTime())) {
        lastmod = pMod;
      }
    }

    const localeSet = localesBySlug.get(slug) ?? new Set([locale]);
    const availableLocales = SUPPORTED_LOCALES.filter((l) => localeSet.has(l));
    const title = entry.data.title;
    const shortTitle = entry.data.shortTitle ?? title;
    const summary = entry.data.summary;
    const description =
      entry.data.description ??
      `${title}：收录 ${matched.length} 道仓颉语言 AC 题解，${summary}`;

    views.push({
      slug,
      order: meta.data.order,
      locale,
      availableLocales,
      title,
      shortTitle,
      summary,
      description,
      tags,
      problems: matched,
      difficultyCounts,
      groups,
      featured,
      relatedTopicSlugs: meta.data.relatedTopics,
      lastmod,
      entry,
    });
  }

  views.sort((a, b) => a.order - b.order || a.slug.localeCompare(b.slug));
  return views;
}

export function topicsForProblem(
  problem: ProblemView,
  topics: TopicView[],
): TopicView[] {
  if (problem.tags.length === 0) return [];
  const pTags = new Set(problem.tags);
  return topics.filter((t) => t.tags.some((tag) => pTags.has(tag)));
}

export function topicsForTag(tag: string, topics: TopicView[]): TopicView[] {
  const normalized = normalizeTag(tag);
  return topics.filter((t) => t.tags.includes(normalized));
}

export function formatProblemMetaLabel(p: ProblemView): string {
  const ojName = getOjDisplayName(p.adapter, p.locale);
  return `${ojName}#${p.pid}`;
}
