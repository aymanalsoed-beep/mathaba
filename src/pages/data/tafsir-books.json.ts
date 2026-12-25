// فهرس كتب التفسير في فسر (sites/fasr/content/tafsir/books.json) مختصرًا، لقائمة الكتب في لوحة الآية.
// والنصوص من ملفات فسر نفسه (sites/fasr/public/data/tafsir)، والحقل السادس يدل على أماكنها.
import fs from 'node:fs';
import path from 'node:path';

const f = path.resolve(process.cwd(), 'sites/fasr/content/tafsir/books.json');
const M = fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : { source: {}, categories: [], books: [] };

export function GET() {
  const out = {
    cats: M.categories.map((c: any) => [c.id, c.label]),
    // [المعرّف، التصنيف، الكتاب، المؤلف، الوفاة، أماكن النص (local)]
    books: M.books.map((b: any) => [b.slug, b.cat, b.title, b.author, b.death ?? 0, ...(b.local ? [b.local] : [])]),
  };
  return new Response(JSON.stringify(out), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
