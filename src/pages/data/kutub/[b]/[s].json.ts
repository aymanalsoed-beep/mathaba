// كتب الإعراب الإضافية خياراتٍ في لوحة الكلمة: /data/kutub/darwish-irab/2.json و/data/kutub/darwish-sarf/2.json …
// المصدر: sites/fasr/content/<الكتاب> (يولّده sites/fasr/scripts/irab_books/build.py). يُقسم كل كتاب أجزاءً
// لكل تبويب جزؤه، فلا يُحمَّل الكتاب كله لتبويب واحد: irab (الإعراب)، sarf (اللغة والصرف)، bayan (البلاغة والفوائد).
import fs from 'node:fs';
import path from 'node:path';
import { surahs } from '../../../../../packages/mushaf/lib/data';

const PARTS: Record<string, Record<string, string[]>> = {
  darwish: { irab: ['irab'], sarf: ['lugha'], bayan: ['bayan', 'fawaid'] },
  daas: { irab: ['irab'] },
};

export function getStaticPaths() {
  return Object.entries(PARTS).flatMap(([book, parts]) => Object.keys(parts).flatMap((part) =>
    surahs.map((s) => ({ params: { b: `${book}-${part}`, s: String(s.n) }, props: { book, fields: parts[part] } }))));
}
export function GET({ params, props }: { params: { s: string }; props: { book: string; fields: string[] } }) {
  const f = path.resolve(process.cwd(), 'sites/fasr/content', props.book, `${params.s}.json`);
  const d = fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : { book: null, g: [] };
  const g = d.g.filter((x: any) => props.fields.some((k) => x[k])).map((x: any) =>
    Object.fromEntries([['a', x.a], ['p', x.p], ...props.fields.filter((k) => x[k]).map((k) => [k, x[k]])]));
  return new Response(JSON.stringify({ book: d.book, g }), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
