// إعراب «الجدول في إعراب القرآن وصرفه وبيانه» لمحمود صافي، لتبويب «الإعراب» في لوحة المصحف: /data/jadwal-irab/2.json
// المصدر: sites/fasr/content/jadwal (يولّده sites/fasr/scripts/jadwal/build.py).
// { book, g: [{ a: [من، إلى], p: [[ج، ص]], irab: [[اللفظ، النص، [مفاتيح الكلمات]]] }] }
import fs from 'node:fs';
import path from 'node:path';
import { surahs } from '../../../../packages/mushaf/lib/data';

const DIR = path.resolve(process.cwd(), 'sites/fasr/content/jadwal');

export function getStaticPaths() {
  return surahs.map((s) => ({ params: { s: String(s.n) } }));
}
export function GET({ params }: { params: { s: string } }) {
  const f = path.join(DIR, `${params.s}.json`);
  const d = fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : { book: null, g: [] };
  const out = { book: d.book, g: d.g.filter((g: any) => g.irab).map((g: any) => ({ a: g.a, p: g.p, irab: g.irab })) };
  return new Response(JSON.stringify(out), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
