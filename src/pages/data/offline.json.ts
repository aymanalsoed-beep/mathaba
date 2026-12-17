// ما يُنزَّل للقراءة بلا إنترنت من «الإعدادات ← الملفات»: المصحف كاملًا، وكتب مكتبة أفنان.
// القائمة هنا، وملفات كل كتاب يحسبها المتصفح من فهرسه (/أفنان/data/lib/<key>/index.json).
import fs from 'node:fs';
import path from 'node:path';
import { mushafPages } from '../../../packages/mushaf/lib/data';
import { SITES } from '../../../packages/mushaf/lib/sites';

const LIB = path.resolve(process.cwd(), 'sites/afnan/content/library');
const BOOKS = path.resolve(process.cwd(), 'sites/afnan/content/books.json');
const meta = JSON.parse(fs.existsSync(BOOKS) ? fs.readFileSync(BOOKS, 'utf8') : '{}') as Record<string, { title?: string; author?: string; death?: number }>;
const afnan = SITES.find((s) => s.id === 'afnan')!.home;

export function GET() {
  const books = (fs.existsSync(LIB) ? fs.readdirSync(LIB) : [])
    .filter((k) => fs.existsSync(path.join(LIB, k, 'meta.json')) && meta[k])
    .map((k) => {
      const m = JSON.parse(fs.readFileSync(path.join(LIB, k, 'meta.json'), 'utf8')) as { name: string; pages: number; volumes: unknown[] };
      const mb = fs.readdirSync(path.join(LIB, k)).reduce((t, f) => t + fs.statSync(path.join(LIB, k, f)).size, 0) / 1e6;
      return { key: k, mb: Math.round(mb * 10) / 10, title: meta[k].title ?? m.name, author: meta[k].author ?? '', death: meta[k].death ?? null, pages: m.pages, vols: m.volumes.length,
        page: `${afnan}كتاب/${k}/`, data: `${afnan}data/lib/${k}/` };
    })
    .sort((a, b) => (a.death ?? 9999) - (b.death ?? 9999));
  return new Response(JSON.stringify({ mushaf: { pages: mushafPages.length }, books }), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
