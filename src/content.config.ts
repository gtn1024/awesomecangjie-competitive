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
  }),
});

const topics = defineCollection({
  loader: glob({
    pattern: '**/*.md',
    base: './src/content/topics',
    generateId: ({ entry }) => entry.replace(/\.md$/, ''),
    deferRender: true,
  }),
  schema: z.object({
    title: z.string(),
    shortTitle: z.string().optional(),
    summary: z.string(),
    description: z.string().optional(),
  }),
});

const topicMeta = defineCollection({
  loader: glob({
    pattern: '**/meta.yaml',
    base: './src/content/topics',
    generateId: ({ entry }) => entry.replace(/\/meta\.yaml$/, ''),
  }),
  schema: z.object({
    slug: z.string(),
    order: z.number().default(100),
    tags: z.array(z.string()).min(1),
    groups: z
      .array(
        z.object({
          title: z.string(),
          description: z.string().optional(),
          tags: z.array(z.string()).min(1),
        }),
      )
      .default([]),
    fallbackGroupTitle: z.string().default('综合题目'),
    featured: z
      .array(
        z.object({
          key: z.string(),
          note: z.string(),
        }),
      )
      .default([]),
    relatedTopics: z.array(z.string()).default([]),
  }),
});

export const collections = { problemMeta, problems, topicMeta, topics };
