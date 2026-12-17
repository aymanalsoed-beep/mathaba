// الصرف والبيان من «الجدول في إعراب القرآن وصرفه وبيانه» لمحمود صافي، لتبويبَي «التصريف» و«البيان» في لوحة المصحف: /data/jadwal/2.json
// المصدر: sites/fasr/content/jadwal (يولّده sites/fasr/scripts/jadwal/build.py من نسخة «تراث»).
// { book, status, g: [{ a: [من، إلى], p: [[ج، ص]], sarf: [[اللفظ، النص، [مفاتيح الكلمات]]], bayan, fawaid }] }
import fs from 'node:fs';
import path from 'node:path';
import { surahs } from '../../../../packages/mushaf/lib/data';

const DIR = path.resolve(process.cwd(), 'sites/fasr/content/jadwal');

export function getStaticPaths() {
  return surahs.map((s) => ({ params: { s: String(s.n) } }));
}
export function GET({ params }: { params: { s: string } }) {
  const f = path.join(DIR, `${params.s}.json`);
  const body = fs.existsSync(f) ? fs.readFileSync(f, 'utf8') : JSON.stringify({ book: null, g: [] });
  return new Response(body, { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
