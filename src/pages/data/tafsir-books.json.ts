// فهرس كتب التفسير في فسر (sites/fasr/content/tafsir/books.json) مختصرًا، لقائمة الكتب في لوحة الآية.
// النصوص نفسها تُجلب آيةً آية من نسخة QUL المثبتة (tafsir_api) كما في فسر،
// إلا الكتب ذات الحقل السادس فمن ملفات فسر نفسه (sites/fasr/public/data/tafsir).
import fs from 'node:fs';
import path from 'node:path';

const f = path.resolve(process.cwd(), 'sites/fasr/content/tafsir/books.json');
const M = fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : { source: {}, categories: [], books: [] };

export function GET() {
  const out = {
    repo: M.source.repo, version: M.source.version,
    cats: M.categories.map((c: any) => [c.id, c.label]),
    // [المعرّف، التصنيف، الكتاب، المؤلف، الوفاة، ملفات النص المستضاف: {سورة: [أول آية في كل ملف بعد الأول]}]
    books: M.books.map((b: any) => [b.slug, b.cat, b.title, b.author, b.death ?? 0, ...(b.local ? [b.local] : [])]),
  };
  return new Response(JSON.stringify(out), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
