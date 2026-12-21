// خط المصحف (KFGQPC Hafs) برابط ثابت تعرفه الأقسام كلها: لبطاقات «المصحف مع التفسير» في إعدادات القراءة (public/mushaf-read.js).
// يُقرأ من packages/mushaf/fonts ولا يُنسخ.
import fs from 'node:fs';
import path from 'node:path';

export function GET() {
  const f = fs.readFileSync(path.resolve(process.cwd(), 'packages/mushaf/fonts/kfgqpc-hafs-v30.ttf'));
  return new Response(f, { headers: { 'Content-Type': 'font/ttf' } });
}
