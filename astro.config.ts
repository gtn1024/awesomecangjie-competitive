// @ts-check
import { defineConfig } from 'astro/config';
import tailwindcss from '@tailwindcss/vite';
import remarkMath from 'remark-math';
import rehypeKatex from 'rehype-katex';
import cangjieGrammar from './src/grammars/cangjie.json';
import { remarkIncludeCode } from './src/lib/remarkIncludeCode';

function watchProblemCodeIncludes() {
  return {
    name: 'watch-problem-code-includes',
    configureServer(server: {
      watcher: { add: (path: string) => void; on: (event: string, cb: (file: string) => void) => void };
      ws: { send: (payload: { type: 'full-reload' }) => void };
    }) {
      server.watcher.add('src/content/problems');
      server.watcher.on('change', (file: string) => {
        if (file.endsWith('.cj')) {
          server.ws.send({ type: 'full-reload' });
        }
      });
    },
  };
}

export default defineConfig({
  site: 'https://competitive.awesomecangjie.com',
  trailingSlash: 'always',
  vite: {
    plugins: [tailwindcss(), watchProblemCodeIncludes()],
  },
  markdown: {
    remarkPlugins: [remarkIncludeCode, remarkMath],
    rehypePlugins: [[rehypeKatex, { throwOnError: false }]],
    shikiConfig: {
      langs: [
        {
          ...cangjieGrammar,
          name: 'cangjie',
          aliases: ['cj'],
        },
      ],
      themes: {
        light: 'github-light',
        dark: 'github-dark',
      },
    },
  },
});
