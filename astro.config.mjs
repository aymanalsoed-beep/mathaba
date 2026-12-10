import { defineConfig } from 'astro/config';

// يُنشر على mathaba.aaas.sa (نطاق يمن)، فالمسار من الجذر.
export default defineConfig({
  site: process.env.SITE ?? 'https://mathaba.aaas.sa',
  base: process.env.BASE ?? '/',
  trailingSlash: 'ignore',
  build: { format: 'directory', inlineStylesheets: 'never' },
});
