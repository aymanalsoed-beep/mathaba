// يبني فهرس البحث في نص «دراسات لأسلوب القرآن الكريم» (dist/pagefind/) بعد بناء الموقع، لصفحة /أسلوب/بحث/.
// سجلّ لكل عشر صفحات من الكتاب (لا لكل صفحة) فتبقى ملفات الفهرس قليلة (حد عدد الملفات في Cloudflare)،
// وفي السجل عنوان لكل صفحة بمعرّفها «ص<page_id>»، فتأتي النتائج بالصفحة نفسها ورابطها في صفحة القراءة.
// المرشّحات: القسم، والسورة (السور التي تحقق المستخرج من آياتها في تلك الصفحات).
// يُطبَّع النص كما في afnan/scripts/build_search.mjs: بلا تشكيل، وبتوحيد الهمزات والألف المقصورة والتاء المربوطة.
import fs from 'node:fs';
import * as pagefind from 'pagefind';

const F = '../../data/uslub/adhima-text.json';
if (!fs.existsSync(F)) { console.log('لا نص لدراسات عضيمة: لا فهرس بحث.'); process.exit(0); }
const BASE = (process.env.BASE ?? '/').replace(/\/?$/, '/');
const T = JSON.parse(fs.readFileSync(F, 'utf8'));
const Q = JSON.parse(fs.readFileSync('src/data/quran.json', 'utf8'));
const sname = Object.fromEntries(Q.surahs.map((x) => [x.n, x.name]));
const PART = 20, REC = 10; // PART كما في src/lib/adhimaText.ts
const norm = (s) => s.replace(/[\u064B-\u065F\u0670\u06D6-\u06ED\u0640]/g, '')  // لا [ً-ٰ]: فيه الأرقام ٠-٩
 .replace(/[أإآٱ]/g, 'ا').replace(/ى/g, 'ي').replace(/ة/g, 'ه');
const split = (s) => s.replace(/(^|[\s(«"])([وفبك])(ال)/g, '$1$2 $3');
const esc = (s) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const ar = (s) => String(s).replace(/\d/g, (d) => '٠١٢٣٤٥٦٧٨٩'[d]);
const secs = T.toc.filter((h) => h[1] === 1);
// آخر عنوان قبل الصفحة أو فيها (إلى المستوى الرابع) ليُعرف موضع النتيجة
const headAt = (pid) => T.toc.filter((h) => h[1] <= 4 && h[2] <= pid).at(-1)?.[0] ?? '';
const secOf = (pid) => (secs.filter((h) => h[2] <= pid).at(-1)?.[0] ?? 'المقدمة').replace(/^(تصدير|مقدمة).*/, 'المقدمة');

const { index } = await pagefind.createIndex({ forceLanguage: 'ar' });
for (let i = 0; i * REC < T.pages.length; i++) {
  const ps = T.pages.slice(i * REC, (i + 1) * REC);
  const part = Math.floor((i * REC) / PART) + 1;
  const surahs = new Set(ps.flatMap((p) => Object.values(T.refs[p[0]] ?? {}).map((r) => sname[r.split(':')[0]])));
  const filters = [`sec:${secOf(ps[0][0])}`, ...[...surahs].map((s) => `surah:${s}`)];
  const body = ps.map((p) => `<h2 id="ص${p[0]}">${/^\d+$/.test(p[1]) ? `${ar(p[1])}/` : ''}${ar(p[2])} · ${esc(headAt(p[0]))}</h2><p>${esc(split(norm(p[3].replace(/^## /gm, ''))))}</p>`).join('');
  const { errors } = await index.addHTMLFile({
    url: `${BASE}أسلوب/كتاب/${part}/?r=${i}`,
    content: `<html lang="ar"><body><main data-pagefind-body>${filters.map((f) => `<span data-pagefind-filter="${f}"></span>`).join('')}<h1 data-pagefind-meta="title">${esc(secOf(ps[0][0]))}</h1>${body}</main></body></html>`,
  });
  if (errors.length) throw new Error(errors.join('\n'));
}
await index.writeFiles({ outputPath: 'dist/pagefind' });
await pagefind.close();
console.log(`فهرس البحث في دراسات عضيمة: ${T.pages.length} صفحة.`);
