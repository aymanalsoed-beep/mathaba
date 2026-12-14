// غريب كلمات السورة من فسر (sites/fasr/content/gharib)، لكل كلمة نقول كتب الغريب مختصرة.
// تقرؤه لوحة الآية وبطاقة الكلمة في مثابة وأقسامها: /data/gharib/2.json
// { w: { "2:2:1": [[الكتاب، المؤلف، الموضع، النص]…] } }، وأكثر النقول ثلاثة لكل كلمة.
import fs from 'node:fs';
import path from 'node:path';
import { surahs } from '../../../../packages/mushaf/lib/data';

const DIR = path.resolve(process.cwd(), 'sites/fasr/content');
type Naql = { book: string; loc?: string; text: string };
type Entry = { locations: string[]; nuqul: Naql[] };
const books: Record<string, { title: string; author: string }> = fs.existsSync(path.join(DIR, 'books.json'))
  ? JSON.parse(fs.readFileSync(path.join(DIR, 'books.json'), 'utf8')) : {};
const byWord = new Map<string, Naql[]>();
if (fs.existsSync(path.join(DIR, 'gharib'))) {
  for (const f of fs.readdirSync(path.join(DIR, 'gharib')).filter((x) => x.endsWith('.json')).sort()) {
    for (const g of JSON.parse(fs.readFileSync(path.join(DIR, 'gharib', f), 'utf8')) as Entry[]) {
      for (const loc of g.locations) {
        const list = byWord.get(loc) ?? [];
        for (const q of g.nuqul) if (!list.some((x) => x.book === q.book && x.text === q.text)) list.push(q);
        byWord.set(loc, list);
      }
    }
  }
}

export function getStaticPaths() {
  return surahs.map((s) => ({ params: { s: String(s.n) } }));
}
export function GET({ params }: { params: { s: string } }) {
  const pre = `${params.s}:`;
  const w: Record<string, string[][]> = {};
  for (const [k, list] of byWord) {
    if (!k.startsWith(pre)) continue;
    w[k] = list.slice(0, 3).map((q) => [books[q.book]?.title ?? q.book, books[q.book]?.author ?? '', q.loc ?? '', q.text.length > 420 ? q.text.slice(0, 420) + '…' : q.text]);
  }
  return new Response(JSON.stringify({ w }), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
