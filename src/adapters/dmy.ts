import { defineOjAdapter } from './types';

export default defineOjAdapter({
  id: 'dmy',
  displayName: '代码源',
  displayNames: {
    'zh-CN': '代码源',
    en: 'Daimayuan',
  },
  cangjie: {
    channel: 'lts',
    version: '1.0.5',
  },
  normalizeId: (raw) => raw.trim(),
  validateId: (id) => /^\d+$/.test(id),
  problemUrl: (id) => `https://bs.daimayuan.top/p/${id}`,
});
