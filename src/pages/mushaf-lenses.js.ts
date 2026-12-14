// ألواح الأقسام (packages/mushaf/lib/lenses.js وwords.js) وحدةً واحدة بروابط الأقسام من sites.ts،
// تستوردها صفحات مصاحف الأقسام عبر public/mushaf-tap.js، لأن Astro لا يحزم لها سكربتات مثابة.
import fs from 'node:fs';
import path from 'node:path';
import { SITES } from '../../packages/mushaf/lib/sites';

const LIB = path.resolve(process.cwd(), 'packages/mushaf/lib');
const strip = (f: string) => fs.readFileSync(path.join(LIB, f), 'utf8').replace(/^import [^;]+;\n/gm, '');

export function GET() {
  const js = `const SITES = ${JSON.stringify(SITES)};\n${strip('lenses.js')}\n${strip('words.js')}`;
  return new Response(js, { headers: { 'Content-Type': 'text/javascript; charset=utf-8' } });
}
