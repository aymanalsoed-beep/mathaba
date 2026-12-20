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
  // الإعراب في ملف مستقل (/data/jadwal-irab/) لأنه أكبر الأبواب، فلا يُحمَّل مع الصرف والبيان
  const d = fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : { book: null, g: [] };
  for (const g of d.g) delete g.irab;
  const body = JSON.stringify(d);
  return new Response(body, { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
