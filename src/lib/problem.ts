import { getCollection, type CollectionEntry } from 'astro:content';
import { getAdapter, listOjs } from '../adapters/registry';
import type { OjAdapter } from '../adapters/types';
import { gitDirDates } from './gitDate';
import {
  DEFAULT_LOCALE,
  SUPPORTED_LOCALES,
  isLocale,
  type Locale,
} from './i18n';

export type ProblemEntry = CollectionEntry<'problems'>;
export type ProblemMetaEntry = CollectionEntry<'problemMeta'>;

export interface ProblemView {
  oj: string;
  pid: string;
  locale: Locale;
  availableLocales: Locale[];
  title: string;
  description?: string;
  difficulty?: string;
  tags: string[];
  timeLimit?: string;
  memoryLimit?: string;
  sourceUrl?: string;
  date?: Date;
  lastModified?: Date;
  adapter: OjAdapter;
  entry: ProblemEntry;
}

export function assertOjRegistered(oj: string): OjAdapter {
  const adapter = getAdapter(oj);
  if (!adapter) {
    throw new Error(
      `No adapter registered for OJ "${oj}". ` +
        `Add src/adapters/${oj}.ts.`,
    );
  }
  return adapter;
}

export const MIN_INDEXABLE_TAG_COUNT = 3;

const TAG_ALIASES: Record<string, string> = {
  DP: '动态规划',
  线性DP: '线性 DP',
  树形DP: '树形 DP',
  树形动态规划: '树形 DP',
  '树上 DP': '树形 DP',
  区间DP: '区间 DP',
  数位DP: '数位 DP',
  背包DP: '背包 DP',
  '状态压缩 DP': '状压 DP',
  容斥: '容斥原理',
  二分查找: '二分',
  深度优先搜索: 'DFS',
  最近公共祖先: 'LCA',
  'ST 表': '稀疏表',
  离线处理: '离线',
  前缀最大值: '前缀最值',
};

export function normalizeTag(raw: string): string {
  const trimmed = raw.trim();
  return TAG_ALIASES[trimmed] ?? trimmed;
}

export const DIFFICULTY_TIERS = ['入门', '普及', '提高', '省选 / NOI'] as const;
export type DifficultyTier = (typeof DIFFICULTY_TIERS)[number];

const DIFFICULTY_TIER_MAP: Record<string, DifficultyTier> = {
  入门: '入门',
  简单: '入门',
  '入门/普及-': '入门',
  '普及-': '普及',
  普及: '普及',
  '普及+': '普及',
  '普及/普及+': '普及',
  '普及/提高-': '普及',
  中等: '普及',
  '普及+/提高': '提高',
  提高: '提高',
  '提高+': '提高',
  '提高+/省选-': '省选 / NOI',
  省选: '省选 / NOI',
  '省选/NOI-': '省选 / NOI',
  NOI: '省选 / NOI',
};

export function normalizeDifficulty(raw?: string): string | undefined {
  if (!raw) return undefined;
  const normalized = raw.trim().replace(/\u2212/g, '-');
  return normalized || undefined;
}

export function getDifficultyTier(difficulty?: string): DifficultyTier | undefined {
  const norm = normalizeDifficulty(difficulty);
  return norm ? DIFFICULTY_TIER_MAP[norm] : undefined;
}

export function countDifficultyTiers(
  problems: ProblemView[],
): Array<{ tier: DifficultyTier; count: number }> {
  const counts = new Map<DifficultyTier, number>();
  for (const tier of DIFFICULTY_TIERS) counts.set(tier, 0);
  for (const p of problems) {
    const tier = getDifficultyTier(p.difficulty);
    if (tier) counts.set(tier, (counts.get(tier) ?? 0) + 1);
  }
  return DIFFICULTY_TIERS
    .map((tier) => ({ tier, count: counts.get(tier) ?? 0 }))
    .filter((entry) => entry.count > 0);
}

function normalizeTags(tags: string[]): string[] {
  const seen = new Set<string>();
  const result: string[] = [];
  for (const raw of tags) {
    const tag = normalizeTag(raw);
    if (tag && !seen.has(tag)) {
      seen.add(tag);
      result.push(tag);
    }
  }
  return result;
}

function parseEntryId(id: string): { oj: string; pid: string; locale: Locale } {
  const parts = id.split('/');
  if (parts.length !== 3) {
    throw new Error(
      `Invalid problem entry id "${id}". Expected "<oj>/<pid>/<locale>".`,
    );
  }
  const [oj, pid, stem] = parts;
  if (!isLocale(stem)) {
    throw new Error(
      `Unsupported locale "${stem}" in "${id}". Expected one of: ${SUPPORTED_LOCALES.join(', ')}.`,
    );
  }
  return { oj, pid, locale: stem };
}

export async function loadAllProblemViews(): Promise<ProblemView[]> {
  const [metaEntries, mdEntries] = await Promise.all([
    getCollection('problemMeta'),
    getCollection('problems'),
  ]);

  const metaMap = new Map<string, ProblemMetaEntry>();
  for (const meta of metaEntries) {
    metaMap.set(meta.id, meta);
  }

  const parsedEntries: Array<{
    key: string;
    oj: string;
    pid: string;
    locale: Locale;
    entry: ProblemEntry;
  }> = [];
  const localesByKey = new Map<string, Set<Locale>>();

  for (const entry of mdEntries) {
    const { oj, pid, locale } = parseEntryId(entry.id);
    const key = `${oj}/${pid}`;
    parsedEntries.push({ key, oj, pid, locale, entry });

    let set = localesByKey.get(key);
    if (!set) {
      set = new Set<Locale>();
      localesByKey.set(key, set);
    }
    set.add(locale);
  }

  return parsedEntries.map(({ key, oj, pid, locale, entry }) => {
    const meta = metaMap.get(key);
    if (!meta) {
      throw new Error(`Missing meta.yaml for problem "${key}".`);
    }
    if (meta.data.oj !== oj || meta.data.pid !== pid) {
      throw new Error(
        `meta.yaml mismatch in "${key}": oj="${meta.data.oj}", pid="${meta.data.pid}".`,
      );
    }

    const adapter = assertOjRegistered(meta.data.oj);
    const sourceUrl = adapter.problemUrl(meta.data.pid) ?? meta.data.sourceUrl;
    const dirDates = entry.filePath ? gitDirDates(entry.filePath) : {};
    const date = meta.data.date ?? dirDates.added;
    const lastModified = dirDates.modified ?? date;

    const localeSet = localesByKey.get(key) ?? new Set([locale]);
    const availableLocales = SUPPORTED_LOCALES.filter((l) => localeSet.has(l));

    return {
      oj: meta.data.oj,
      pid: meta.data.pid,
      locale,
      availableLocales,
      title: entry.data.title,
      description: entry.data.description,
      difficulty: normalizeDifficulty(meta.data.difficulty),
      tags: normalizeTags(meta.data.tags),
      timeLimit: meta.data.timeLimit,
      memoryLimit: meta.data.memoryLimit,
      sourceUrl,
      date,
      lastModified,
      adapter,
      entry,
    };
  });
}

export async function loadProblemViews(
  locale: Locale = DEFAULT_LOCALE,
): Promise<ProblemView[]> {
  const all = await loadAllProblemViews();
  return all.filter((v) => v.locale === locale);
}

export function sortProblems(problems: ProblemView[]): ProblemView[] {
  return [...problems].sort((a, b) =>
    a.oj === b.oj
      ? a.pid.localeCompare(b.pid, 'en', { numeric: true })
      : a.oj.localeCompare(b.oj, 'en'),
  );
}

export interface OjCount {
  id: string;
  name: string;
  count: number;
}

export function countOjs(problems: ProblemView[]): OjCount[] {
  const byOj = groupProblemsByOj(problems);
  const result: OjCount[] = [];
  for (const [id, list] of byOj) {
    if (list.length === 0) continue;
    const adapter = assertOjRegistered(id);
    result.push({ id, name: adapter.displayName, count: list.length });
  }
  result.sort((a, b) => b.count - a.count || a.id.localeCompare(b.id, 'en'));
  return result;
}

export interface TagCount {
  tag: string;
  count: number;
}

export function countTags(problems: ProblemView[]): TagCount[] {
  const byTag = groupProblemsByTag(problems);
  const result: TagCount[] = [];
  for (const [tag, list] of byTag) {
    result.push({ tag, count: list.length });
  }
  result.sort((a, b) => b.count - a.count || a.tag.localeCompare(b.tag, 'zh-CN'));
  return result;
}

export function groupProblemsByOj(
  problems: ProblemView[],
): Map<string, ProblemView[]> {
  const adapters = listOjs();
  const byOj = new Map<string, ProblemView[]>();
  for (const a of adapters) byOj.set(a.id, []);
  for (const p of problems) {
    if (!byOj.has(p.oj)) byOj.set(p.oj, []);
    byOj.get(p.oj)!.push(p);
  }
  for (const list of byOj.values()) {
    list.sort((a, b) => a.pid.localeCompare(b.pid, 'en', { numeric: true }));
  }
  return byOj;
}

export function groupProblemsByTag(
  problems: ProblemView[],
): Map<string, ProblemView[]> {
  const byTag = new Map<string, ProblemView[]>();
  for (const p of problems) {
    for (const tag of p.tags) {
      let list = byTag.get(tag);
      if (!list) {
        list = [];
        byTag.set(tag, list);
      }
      list.push(p);
    }
  }
  for (const [tag, list] of byTag) {
    byTag.set(tag, sortProblems(list));
  }
  return byTag;
}

export const PAGE_SIZE = 30;

export interface Pagination {
  items: ProblemView[];
  page: number;
  totalPages: number;
  total: number;
}

export function paginate(
  list: ProblemView[],
  page: number,
): Pagination {
  const total = list.length;
  const totalPages = Math.max(1, Math.ceil(total / PAGE_SIZE));
  const safePage = Math.min(Math.max(1, page), totalPages);
  const start = (safePage - 1) * PAGE_SIZE;
  return {
    items: list.slice(start, start + PAGE_SIZE),
    page: safePage,
    totalPages,
    total,
  };
}

export const RECENT_LIMIT = 20;

export function recentSolutions(
  problems: ProblemView[],
  limit: number = RECENT_LIMIT,
): ProblemView[] {
  return [...problems]
    .sort((a, b) => {
      if (!a.date && !b.date) return 0;
      if (!a.date) return 1;
      if (!b.date) return -1;
      return b.date.getTime() - a.date.getTime();
    })
    .slice(0, limit);
}

export function relatedProblems(
  current: ProblemView,
  pool: ProblemView[],
  limit = 5,
): ProblemView[] {
  if (current.tags.length === 0) return [];

  const tagFreq = new Map<string, number>();
  for (const p of pool) {
    for (const tag of p.tags) {
      tagFreq.set(tag, (tagFreq.get(tag) ?? 0) + 1);
    }
  }

  const currentTags = new Set(current.tags);
  const currentTier = getDifficultyTier(current.difficulty);
  const scored: Array<{ item: ProblemView; score: number }> = [];

  for (const candidate of pool) {
    if (candidate.oj === current.oj && candidate.pid === current.pid) continue;

    let tagScore = 0;
    for (const tag of candidate.tags) {
      if (currentTags.has(tag)) {
        const freq = tagFreq.get(tag) ?? 1;
        tagScore += 1 / Math.log2(freq + 1);
      }
    }
    if (tagScore === 0) continue;

    let score = tagScore;
    if (currentTier && getDifficultyTier(candidate.difficulty) === currentTier) {
      score += 0.15;
    }
    if (candidate.oj === current.oj) {
      score += 0.05;
    }
    scored.push({ item: candidate, score });
  }

  scored.sort(
    (a, b) =>
      b.score - a.score ||
      (a.item.oj === b.item.oj
        ? a.item.pid.localeCompare(b.item.pid, 'en', { numeric: true })
        : a.item.oj.localeCompare(b.item.oj, 'en')),
  );

  return scored.slice(0, limit).map((s) => s.item);
}
