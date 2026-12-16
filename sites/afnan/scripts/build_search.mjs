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

await buildEntries();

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

// ── فهرس المداخل (dist/pagefind-e/): سجل لكل مدخل، برابطه في صفحة علمه، ومرشّحات العلم والسورة والحالة ──
// يقرأ content/ كما تقرؤه src/lib/data.ts، والحالة الظاهرة والتقسيم على السور كما هناك (shownStatus وSPLIT).
async function buildEntries() {
  const KIND = { sabab: 'أسباب النزول', makan: 'المكي والمدني', naskh: 'الناسخ والمنسوخ', munasaba: 'المناسبات', mutashabih: 'المتشابه اللفظي',
    mushkil: 'مشكل القرآن', hukm: 'آيات الأحكام', ijaz: 'الإعجاز', fadl: 'الفضائل', asma: 'أسماء السور', maqati: 'مقاطع السورة', maqsad: 'المقاصد', link: 'روابط بين الآيات' };
  const ST = { reviewed: 'موثّق', naql: 'النقل موثّق', draft: 'مسودة' };
  const SPLIT = 40;
  const Q = JSON.parse(fs.readFileSync('src/data/quran.json', 'utf8'));
  const sname = Object.fromEntries(Q.surahs.map((x) => [x.n, x.name]));
  const all = [];
  for (const d of fs.readdirSync('content')) {
    const dir = path.join('content', d);
    if (['library', 'surahs'].includes(d) || !fs.statSync(dir).isDirectory()) continue;
    for (const f of fs.readdirSync(dir).filter((f) => f.endsWith('.json')).sort()) {
      const j = JSON.parse(fs.readFileSync(path.join(dir, f), 'utf8'));
      all.push(...(Array.isArray(j) ? j : [j]));
    }
  }
  const perKind = {};
  for (const e of all) perKind[e.kind] = (perKind[e.kind] ?? 0) + 1;
  const shown = (e) => e.status === 'reviewed' ? 'reviewed'
    : ((e.evidence ?? []).length ? e.evidence.every((v) => v.verified) : Array.isArray(e.sections) && !!e.book) ? 'naql' : 'draft';
  const txt = (x) => esc(split(norm(String(x ?? ''))));
  const { index } = await pagefind.createIndex({ forceLanguage: 'ar' });
  for (const e of all) {
    const s = e.anchors?.[0]?.s ?? 0;
    const parts = [e.summary, e.event, ...(e.aqwal ?? []).map((q) => q.text), ...(e.names ?? []).map((x) => x.name),
      ...(e.sections ?? []).map((x) => x.title), ...(e.evidence ?? []).flatMap((v) => [v.text, v.note])].filter(Boolean);
    const url = `${BASE}علم/${e.kind}/${perKind[e.kind] > SPLIT ? `${s}/` : ''}#${e.id}`;
    const f = (k, v) => `<span data-pagefind-filter="${k}:${esc(String(v)).replace(/"/g, '')}"></span>`;
    const { errors } = await index.addHTMLFile({
      url,
      content: `<html lang="ar"><body><main data-pagefind-body>`
        + `<h1 data-pagefind-meta="title">${esc(e.title)}</h1>`
        + f('kind', KIND[e.kind] ?? e.kind) + f('surah', sname[s] ?? s) + f('status', ST[shown(e)])
        + `<span data-pagefind-meta="info:${esc(`${KIND[e.kind] ?? e.kind} · سورة ${sname[s] ?? s} · ${ST[shown(e)]}`)}"></span>`
        + `<p>${txt(e.title)}</p>${parts.map((p) => `<p>${txt(p)}</p>`).join('')}</main></body></html>`,
    });
    if (errors.length) throw new Error(errors.join('\n'));
  }
  await index.writeFiles({ outputPath: 'dist/pagefind-e' });
  console.log(`فهرس المداخل: ${all.length} مدخل.`);
}
