export const SUPPORTED_LOCALES = ['zh-CN', 'en'] as const;
export type Locale = (typeof SUPPORTED_LOCALES)[number];
export const DEFAULT_LOCALE: Locale = 'zh-CN';

export function isLocale(value: string): value is Locale {
  return (SUPPORTED_LOCALES as readonly string[]).includes(value);
}

export function localePath(locale: Locale, pathname: string): string {
  const normalized = pathname.startsWith('/') ? pathname : `/${pathname}`;
  if (locale === DEFAULT_LOCALE) return normalized;
  return `/${locale}${normalized}`;
}

export function ogLocale(locale: Locale): string {
  return locale === 'en' ? 'en_US' : 'zh_CN';
}

export interface UiStrings {
  home: string;
  problems: string;
  tags: string;
  difficulty: string;
  timeLimit: string;
  memoryLimit: string;
  date: string;
  compiler: string;
  sourceProblem: string;
  editPage: string;
  backToOj: (ojName: string) => string;
  loadAll: (count: number) => string;
  loading: string;
  solutionSuffix: string;
  languageLabel: string;
  prevProblem: string;
  nextProblem: string;
  relatedProblems: string;
  belongsToTopics: string;
}

export const UI_TEXT: Record<Locale, UiStrings> = {
  'zh-CN': {
    home: '首页',
    problems: '题库',
    tags: '标签',
    difficulty: '难度',
    timeLimit: '时限',
    memoryLimit: '空限',
    date: '日期',
    compiler: '编译器',
    sourceProblem: '原题',
    editPage: '编辑此页',
    backToOj: (ojName) => `返回 ${ojName}`,
    loadAll: (count) => `展开全部 ${count} 题`,
    loading: '加载中...',
    solutionSuffix: '仓颉题解',
    languageLabel: '中文',
    prevProblem: '上一题',
    nextProblem: '下一题',
    relatedProblems: '相关题目',
    belongsToTopics: '所属专题',
  },
  en: {
    home: 'Home',
    problems: 'Problems',
    tags: 'Tags',
    difficulty: 'Difficulty',
    timeLimit: 'Time Limit',
    memoryLimit: 'Memory Limit',
    date: 'Date',
    compiler: 'Compiler',
    sourceProblem: 'Problem',
    editPage: 'Edit',
    backToOj: (ojName) => `Back to ${ojName}`,
    loadAll: (count) => `Show all ${count} problems`,
    loading: 'Loading...',
    solutionSuffix: 'Cangjie Solution',
    languageLabel: 'EN',
    prevProblem: 'Previous',
    nextProblem: 'Next',
    relatedProblems: 'Related Problems',
    belongsToTopics: 'Topics',
  },
};

export const DIFFICULTY_EN: Record<string, string> = {
  入门: 'Beginner',
  '普及-': 'Basic',
  普及: 'Easy',
  '普及/提高-': 'Easy+',
  提高: 'Medium',
  '提高+': 'Medium+',
  '提高+/省选-': 'Hard-',
  省选: 'Hard',
  '省选/NOI-': 'Hard+',
  NOI: 'Expert',
};

export function translateDifficulty(value: string, locale: Locale): string {
  if (locale === 'en') {
    return DIFFICULTY_EN[value] ?? value;
  }
  return value;
}
