import { DEFAULT_LOCALE, type Locale } from '../lib/i18n';

export type CangjieChannel = 'lts' | 'sts' | 'nightly';

export interface OjCangjieConfig {
  channel: CangjieChannel;
  version: string;
}

export interface ProblemMetadata {
  title: string;
  difficulty?: string;
  tags?: string[];
  timeLimit?: string;
  memoryLimit?: string;
  sourceUrl?: string;
}

export interface OjAdapter {
  id: string;
  displayName: string;
  displayNames?: Partial<Record<Locale, string>>;
  cangjie?: OjCangjieConfig;
  normalizeId(raw: string): string;
  validateId(id: string): boolean;
  problemUrl(id: string): string;
  fetchMetadata?(id: string): Promise<Partial<ProblemMetadata>>;
}

export function getOjDisplayName(
  adapter: OjAdapter,
  locale: Locale = DEFAULT_LOCALE,
): string {
  return adapter.displayNames?.[locale] ?? adapter.displayName;
}

export function defineOjAdapter<T extends OjAdapter>(adapter: T): T {
  return adapter;
}
