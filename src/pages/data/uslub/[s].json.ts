// تبويب «الأسلوب» في لوحة الكلمة: ما قاله عضيمة في «دراسات لأسلوب القرآن الكريم» عن الأداة في هذا الموضع: /data/uslub/2.json
// المصدر data/uslub/<أداة>.json، وربط المواضع بمعرّفات الكلمات في data/uslub/words.json (يولّده scripts/uslub/build.py).
// { t: { lan: {tool, chapter, vol, pages, page_id, status, lamahat, roles:[{name,p,n}]} }, w: { "2:24:7": [["lan", [10], [تعليقات], [تصحيحات]]] } }
import fs from 'node:fs';
import path from 'node:path';
import { surahs } from '../../../../packages/mushaf/lib/data';

const DIR = path.resolve(process.cwd(), 'data/uslub');
const read = (f: string) => JSON.parse(fs.readFileSync(path.join(DIR, f), 'utf8'));

export function getStaticPaths() {
  return surahs.map((s) => ({ params: { s: String(s.n) } }));
}
export function GET({ params }: { params: { s: string } }) {
  const map: Record<string, Record<string, number[]>> = fs.existsSync(path.join(DIR, 'words.json')) ? read('words.json') : {};
  const out: { t: Record<string, unknown>; w: Record<string, unknown[]> } = { t: {}, w: {} };
  for (const [id, keys] of Object.entries(map)) {
    const d = read(`${id}.json`);
    for (const [k, roles] of Object.entries(keys)) {
      if (k.split(':')[0] !== params.s) continue;
      const ref = k.split(':').slice(0, 2).join(':');
      const fix = (d.fix || []).filter((x: { ref: string }) => x.ref === ref);
      (out.w[k] ||= []).push([id, roles, d.notes?.[ref] || [], fix]);
      if (!out.t[id]) {
        const n = (spec: string) => spec.split(';').reduce((c, part) => c + part.split(':')[1].split(',').length, 0);
        out.t[id] = { tool: d.tool, chapter: d.source.chapter, book: d.source.book, author: d.source.author, vol: d.source.vol,
          pages: d.source.pages, page_id: d.source.page_id, status: d.status, lamahat: d.lamahat,
          roles: d.roles.map((r: { name: string; p: number; refs: string }) => ({ name: r.name, p: r.p, n: n(r.refs) })) };
      }
    }
  }
  return new Response(JSON.stringify(out), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
