// الإعراب الجامع لتبويب «الإعراب» في لوحة الكلمة: /data/jami/19.json (والصيغة في sites/fasr/scripts/jami/build.py)
// السورة التي لم تُجمع بعد ملفها { a: {} }.
import fs from 'node:fs';
import path from 'node:path';
import { surahs } from '../../../../packages/mushaf/lib/data';

const DIR = path.resolve(process.cwd(), 'sites/fasr/content/jami');

export function getStaticPaths() {
  return surahs.map((s) => ({ params: { s: String(s.n) } }));
}
export function GET({ params }: { params: { s: string } }) {
  const f = path.join(DIR, `${params.s}.json`);
  const { x, a } = fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : { x: undefined, a: {} };
  return new Response(JSON.stringify({ x, a }), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
