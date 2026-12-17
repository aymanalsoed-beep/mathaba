// فهرس «نصوص الكتب» في بحث مثابة الموحّد: نصوص الكتب نفسها من الأقسام، لا عناوينها ومقتطفاتها فقط.
// يُبنى بعد بناء مثابة (astro.config.mjs، خطاف astro:build:done) في dist/data/nusus/، ويقرؤه /بحث/ بـpagefind عند الطلب.
//
// المصادر الآن:
//   أفنان: كتب المكتبة (content/library) صفحةً صفحة، ومداخل العلوم بأقوالها ونقولها.
//   فسر:   إعراب «التفصيل» آيةً آية (content/irab)، ونصوص المعاجم لكل جذر (content/mawad).
// ولكل سجل مرشّح القسم (sec) والكتاب (book)، فتُجمع النتائج حسب القسم ويُقدَّم القسم الذي جاء منه الباحث.
//
// عدد الملفات: سجلّ لكل ٥٠ صفحة من الكتاب ولكل ٢٠ آية من الإعراب (كقارئ أفنان)، لا لكل صفحة أو آية،
// فيبقى الفهرس بضعة آلاف ملف (حد Cloudflare ١٠٠ ألف ملف للموقع). وفي كل سجل عناوين بمعرّفات
// (ج٢/ص١٠٦ في الكتب، a-2-255 في الإعراب) تأتي بها النتائج (sub_results) فيُبنى منها الرابط إلى الصفحة أو الآية.
//
// التطبيع كما في أفنان: بلا تشكيل، وبتوحيد الهمزات والألف المقصورة والتاء المربوطة، وتُفصل واو العطف وفاؤه
// وباء الجر وكافه عن «ال»؛ ويطبّع /بحث/ سؤال الباحث بالطريقة نفسها.
import fs from 'node:fs';
import path from 'node:path';

const norm = (s) => String(s ?? '').replace(/[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u0640]/g, '')
  .replace(/[أإآٱ]/g, 'ا').replace(/ى/g, 'ي').replace(/ة/g, 'ه');
const split = (s) => s.replace(/(^|[\s(«"])([وفبك])(ال)/g, '$1$2 $3');
const esc = (s) => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');
const txt = (s) => esc(split(norm(String(s ?? '').replace(/\*\*/g, '').replace(/^#+ /gm, ''))));
const ar = (s) => String(s).replace(/\d/g, (d) => '٠١٢٣٤٥٦٧٨٩'[d]);
const J = (f) => JSON.parse(fs.readFileSync(f, 'utf8'));
const jsons = (d) => (fs.existsSync(d) ? fs.readdirSync(d).filter((f) => f.endsWith('.json')).sort() : []);

export async function buildNusus(root, dist, base) {
  const pagefind = await import('pagefind');
  const { index } = await pagefind.createIndex({ forceLanguage: 'ar' });
  const counts = {};
  async function add(sec, book, title, url, body, info = '') {
    const { errors } = await index.addHTMLFile({
      url,
      content: `<html lang="ar"><body><main data-pagefind-body data-pagefind-filter="sec:${sec}">`
        + `<span data-pagefind-filter="book:${esc(book)}"></span><h1 data-pagefind-meta="title">${esc(title)}</h1>`
        + (info ? `<span data-pagefind-meta="info:${esc(info)}"></span>` : '') + `${body}</main></body></html>`,
    });
    if (errors.length) throw new Error(errors.join('\n'));
    counts[sec] = (counts[sec] ?? 0) + 1;
  }
  const P = (...a) => path.join(root, ...a);

  // ── أفنان: كتب المكتبة، ٥٠ صفحة في السجل كما في قارئها (sites/afnan/src/lib/library.ts) ──
  const AF = P('sites/afnan/content');
  const afBooks = fs.existsSync(path.join(AF, 'books.json')) ? J(path.join(AF, 'books.json')) : {};
  const LIB = path.join(AF, 'library');
  for (const k of fs.existsSync(LIB) ? fs.readdirSync(LIB).sort() : []) {
    if (!fs.existsSync(path.join(LIB, k, 'meta.json')) || !afBooks[k]) continue;
    const m = J(path.join(LIB, k, 'meta.json')), one = m.volumes.length === 1, CHUNK = 50;
    for (const { v } of m.volumes) {
      const pages = J(path.join(LIB, k, `${v}.json`));
      for (let i = 0; i * CHUNK < pages.length; i++) {
        const body = pages.slice(i * CHUNK, (i + 1) * CHUNK).map((pg) =>
          `<h2 id="ج${v}/ص${pg.p}">${one ? '' : `ج${ar(v)}/`}ص${ar(pg.p)}</h2><p>${txt(pg.t)}</p>`).join('');
        await add('afnan', afBooks[k].title, afBooks[k].title, `${base}أفنان/كتاب/${k}/?c=${v}-${i}`, body, afBooks[k].author ?? '');
      }
    }
  }

  // ── أفنان: مداخل العلوم بخلاصاتها وأقوالها ونقولها، والرابط إلى المدخل في صفحة علمه كما في فهرس أفنان ──
  const KIND = { sabab: 'أسباب النزول', makan: 'المكي والمدني', naskh: 'الناسخ والمنسوخ', munasaba: 'المناسبات', mutashabih: 'المتشابه اللفظي',
    mushkil: 'مشكل القرآن', hukm: 'آيات الأحكام', ijaz: 'الإعجاز', fadl: 'الفضائل', asma: 'أسماء السور', maqati: 'مقاطع السورة', maqsad: 'المقاصد', link: 'روابط بين الآيات' };
  const all = [];
  for (const d of fs.existsSync(AF) ? fs.readdirSync(AF) : []) {
    const dir = path.join(AF, d);
    if (['library', 'surahs'].includes(d) || !fs.statSync(dir).isDirectory()) continue;
    for (const f of jsons(dir)) { const j = J(path.join(dir, f)); all.push(...(Array.isArray(j) ? j : [j])); }
  }
  const perKind = {};
  for (const e of all) perKind[e.kind] = (perKind[e.kind] ?? 0) + 1;
  // سجلّ لكل علم في كل سورة (لا لكل مدخل)، وعنوان كل مدخل بمعرّفه فتأتي النتيجة برابط المدخل نفسه
  const seen = new Set(), groups = new Map();
  for (const e of all) {
    if (!e?.id || seen.has(e.id)) continue; seen.add(e.id);
    const s = e.anchors?.[0]?.s ?? 0, g = `${e.kind}|${perKind[e.kind] > 40 ? s : 0}`;
    if (!groups.has(g)) groups.set(g, []);
    groups.get(g).push(e);
  }
  for (const [g, es] of groups) {
    const [k, s] = g.split('|'), kind = KIND[k] ?? k;
    const body = es.map((e) => {
      const parts = [e.summary, e.event, ...(e.aqwal ?? []).map((q) => q.text), ...(e.names ?? []).map((x) => x.name),
        ...(e.sections ?? []).map((x) => x.title), ...(e.evidence ?? []).flatMap((v) => [v.text, v.note])].filter(Boolean);
      return `<h2 id="${esc(e.id)}">${esc(e.title)}</h2><p>${txt(e.title)}</p>${parts.map((p) => `<p>${txt(p)}</p>`).join('')}`;
    }).join('');
    await add('afnan', kind, kind, `${base}أفنان/علم/${k}/${s !== '0' ? `${s}/` : ''}`, body, 'مداخل علوم القرآن');
  }

  // ── فسر: إعراب «التفصيل»، ٢٠ آية في السجل، وعنوان لكل آية (a-<سورة>-<آية>) يُبنى منه رابط صفحة الآية في فسر ──
  const IR = P('sites/fasr/content/irab');
  for (const f of jsons(IR)) {
    const d = J(path.join(IR, f)), works = d.works ?? {};
    const byWork = {};
    for (const a of d.ayat ?? []) {
      for (const [w, v] of Object.entries(a)) {
        if (!works[w] || works[w].visible === false || !v?.text) continue;
        (byWork[w] ||= []).push([a.id, v.text]);
      }
    }
    for (const [w, list] of Object.entries(byWork)) {
      for (let i = 0; i < list.length; i += 20) {
        const part = list.slice(i, i + 20), [s, a0] = part[0][0].split(':');
        const body = part.map(([id, t]) => { const [s, a] = id.split(':'); return `<h2 id="a-${s}-${a}">${ar(s)}:${ar(a)}</h2><p>${txt(t)}</p>`; }).join('');
        await add('fasr', works[w].title, works[w].title, `${base}فسر/آية/${s}/${a0}/`, body, works[w].author ?? '');
      }
    }
  }

  // ── فسر: نصوص المعاجم لكل جذر، والرابط صفحة الجذر في فسر ──
  const fsBooks = fs.existsSync(P('sites/fasr/content/books.json')) ? J(P('sites/fasr/content/books.json')) : {};
  const MW = P('sites/fasr/content/mawad');
  for (const f of jsons(MW)) {
    const d = J(path.join(MW, f)), r = f.replace(/\.json$/, '');
    const body = Object.entries(d.books ?? {}).map(([k, locs]) =>
      `<h2>${esc(fsBooks[k]?.title ?? k)}</h2>${(locs ?? []).map((l) => (l.paras ?? []).map((p) => `<p>${txt(p)}</p>`).join('')).join('')}`).join('');
    if (body) await add('fasr', 'المعاجم', `مادة ${r.replaceAll('-', ' ')}`, `${base}فسر/جذر/${r}/`, body, 'نصوص المعاجم');
  }

  const out = path.join(dist, 'data', 'nusus');
  await index.writeFiles({ outputPath: out });
  await pagefind.close();
  const files = (function count(d) { return fs.readdirSync(d, { withFileTypes: true }).reduce((n, e) => n + (e.isDirectory() ? count(path.join(d, e.name)) : 1), 0); })(out);
  console.log(`فهرس نصوص الكتب: ${Object.entries(counts).map(([k, n]) => `${k} ${n} سجلًّا`).join('، ')}؛ ${files} ملف.`);
}

// تشغيل مستقل للتجربة: node scripts/search/nusus.mjs <مجلد الناتج>
if (import.meta.url === `file://${process.argv[1]}`) {
  await buildNusus(process.cwd(), process.argv[2] ?? 'dist', (process.env.BASE ?? '/').replace(/\/?$/, '/'));
}
