import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';

const problemMeta = defineCollection({
  loader: glob({
    pattern: '**/meta.yaml',
    base: './src/content/problems',
    generateId: ({ entry }) => entry.replace(/\/meta\.yaml$/, ''),
  }),
  schema: z.object({
    oj: z.string(),
    pid: z.string(),
    date: z.coerce.date().optional(),
    difficulty: z.string().optional(),
    tags: z.array(z.string()).default([]),
    timeLimit: z.string().optional(),
    memoryLimit: z.string().optional(),
    sourceUrl: z
      .string()
      .regex(/^https?:\/\//, 'must be a URL')
      .optional(),
  }),
});

const problems = defineCollection({
  loader: glob({
    pattern: '**/*.md',
    base: './src/content/problems',
    generateId: ({ entry }) => entry.replace(/\.md$/, ''),
    deferRender: true,
  }),
  schema: z.object({
    title: z.string(),
    description: z.string().optional(),
    // 以下字段仅用于向后兼容尚未迁移的旧 index.md
    oj: z.string().optional(),
    pid: z.string().optional(),
    date: z.coerce.date().optional(),
    difficulty: z.string().optional(),
    tags: z.array(z.string()).optional(),
    timeLimit: z.string().optional(),
    memoryLimit: z.string().optional(),
    sourceUrl: z
      .string()
      .regex(/^https?:\/\//, 'must be a URL')
      .optional(),
  }),
});

export const collections = { problemMeta, problems };
