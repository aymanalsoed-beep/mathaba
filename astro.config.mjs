import { defineConfig } from 'astro/config';
import { fileURLToPath } from 'node:url';
import { buildNusus } from './scripts/search/nusus.mjs';

// يُنشر على mathaba.aaas.sa (نطاق يمن)، فالمسار من الجذر.
export default defineConfig({
  site: process.env.SITE ?? 'https://mathaba.aaas.sa',
  base: process.env.BASE ?? '/',
  trailingSlash: 'ignore',
  build: { format: 'directory', inlineStylesheets: 'never' },
  // فهرس «نصوص الكتب» للبحث الموحّد (dist/data/nusus/) بعد بناء الصفحات: scripts/search/nusus.mjs
  integrations: [{
    name: 'mathaba-nusus',
    hooks: {
      'astro:build:done': async ({ dir }) => {
        await buildNusus(process.cwd(), fileURLToPath(dir), (process.env.BASE ?? '/').replace(/\/?$/, '/'));
      },
    },
  }],
});
