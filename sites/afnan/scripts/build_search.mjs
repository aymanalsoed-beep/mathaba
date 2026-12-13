// يبني فهرس البحث في نصوص المكتبة (dist/pagefind/) بعد بناء الموقع.
// سجلّ لكل CHUNK صفحة (كملفات القارئ) لا لكل صفحة، فتبقى ملفات الفهرس قليلة (حد عدد الملفات في Cloudflare)؛
// وكل صفحة فيه عنوان بمعرّف «ج<الجزء>/ص<الصفحة>»، فتأتي النتائج بالصفحة نفسها (sub_results) ورابطها في القارئ.
// يُفهرس النص من content/library مباشرة بعد تطبيعه (بلا تشكيل، وبتوحيد الهمزات والألف المقصورة والتاء المربوطة)
// فيجد الباحث «الصلاة» في «الصَّلَاةَ»، ويطبّع مربع البحث سؤاله بالطريقة نفسها (src/components/LibSearch.astro).
import fs from 'node:fs';
import path from 'node:path';
import * as pagefind from 'pagefind';

const BASE = (process.env.BASE ?? '/').replace(/\/?$/, '/');
const LIB = 'content/library';
const books = JSON.parse(fs.readFileSync('content/books.json', 'utf8'));
const norm = (s) => s.replace(/[ً-ٰٟۖ-ۭـ]/g, '').replace(/[أإآٱ]/g, 'ا').replace(/ى/g, 'ي').replace(/ة/g, 'ه');
// الواو والفاء والباء والكاف المتصلة بـ«ال» تُفصل في المفهرس وحده، فيجد الباحث «المقصود» في «والمقصود».
const split = (s) => s.replace(/(^|[\s(«"])([وفبك])(ال)/g, '$1$2 $3');
const ar = (s) => String(s).replace(/\d/g, (d) => '٠١٢٣٤٥٦٧٨٩'[d]);
const esc = (s) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const CHUNK = 50; // كما في src/lib/library.ts

const keys = fs.existsSync(LIB) ? fs.readdirSync(LIB).filter((k) => fs.existsSync(path.join(LIB, k, 'meta.json')) && books[k]) : [];
if (!keys.length) { console.log('لا كتب في المكتبة: لا فهرس بحث.'); process.exit(0); }

const { index } = await pagefind.createIndex({ forceLanguage: 'ar' });
let n = 0;
for (const k of keys) {
  const m = JSON.parse(fs.readFileSync(path.join(LIB, k, 'meta.json'), 'utf8'));
  const one = m.volumes.length === 1;
  for (const { v } of m.volumes) {
    const pages = JSON.parse(fs.readFileSync(path.join(LIB, k, `${v}.json`), 'utf8'));
    for (let i = 0; i * CHUNK < pages.length; i++) {
      const part = pages.slice(i * CHUNK, (i + 1) * CHUNK);
      const body = part.map((pg) => `<h2 id="ج${v}/ص${pg.p}">${one ? '' : `ج${ar(v)}/`}ص${ar(pg.p)}</h2>`
        + `<p>${esc(split(norm(pg.t.replace(/^## /gm, ''))))}</p>`).join('');
      const { errors } = await index.addHTMLFile({
        url: `${BASE}كتاب/${k}/?c=${v}-${i}`,
        content: `<html lang="ar"><body><main data-pagefind-body data-pagefind-filter="book:${k}"><h1 data-pagefind-meta="title">${esc(books[k].title)}</h1>${body}</main></body></html>`,
      });
      if (errors.length) throw new Error(errors.join('\n'));
      n += part.length;
    }
  }
}
await index.writeFiles({ outputPath: 'dist/pagefind' });
await pagefind.close();
console.log(`فهرس البحث: ${n} صفحة من ${keys.length} كتب.`);
