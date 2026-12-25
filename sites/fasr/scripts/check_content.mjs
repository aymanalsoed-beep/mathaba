// يفحص ملفات المحتوى قبل البناء: المعرّفات موجودة، والكتب معرّفة، والجذور بالصيغة المعتمدة.
import fs from 'node:fs';
import path from 'node:path';

const root = path.resolve(import.meta.dirname, '..');
const quran = JSON.parse(fs.readFileSync(path.join(root, 'src/data/quran.json'), 'utf8'));
const books = JSON.parse(fs.readFileSync(path.join(root, 'content/books.json'), 'utf8'));
const errors = [];
const warn = [];
const readDir = (d) => fs.existsSync(path.join(root, d)) ? fs.readdirSync(path.join(root, d)).filter((f) => f.endsWith('.json')).map((f) => [path.join(d, f), JSON.parse(fs.readFileSync(path.join(root, d, f), 'utf8'))]) : [];
const ROOT_RE = /^[ء-ي](-[ء-ي]){1,4}$/;
const inJuz = () => true;

for (const [f, list] of readDir('content/gharib')) {
  for (const g of list) {
    if (!g.id || !g.lafz) errors.push(`${f}: مدخل بلا id أو lafz`);
    if (g.root && !ROOT_RE.test(g.root)) warn.push(`${f} ${g.id}: الجذر «${g.root}» ليس بصيغة ث-ج-ج`);
    for (const loc of g.locations ?? []) if (inJuz(loc) && !quran.words[loc]) errors.push(`${f} ${g.id}: الموضع ${loc} غير موجود`);
    for (const n of g.nuqul ?? []) if (!books[n.book]) errors.push(`${f} ${g.id}: الكتاب «${n.book}» غير معرّف في books.json`);
  }
}
for (const [f, l] of readDir('content/lexicon')) {
  if (!ROOT_RE.test(l.root)) warn.push(`${f}: الجذر «${l.root}» ليس بصيغة ث-ج-ج`);
  if (l.word && !quran.words[l.word]) errors.push(`${f}: الكلمة ${l.word} غير موجودة`);
  for (const e of l.entries ?? []) if (!books[e.book]) errors.push(`${f}: الكتاب «${e.book}» غير معرّف في books.json`);
}
const qroots = new Set(Object.values(quran.words).map((w) => w.root).filter(Boolean));
for (const [f, m] of readDir('content/mawad')) {
  if (!qroots.has(m.root)) errors.push(`${f}: الجذر «${m.root}» ليس من جذور القرآن`);
  for (const [b, items] of Object.entries(m.books ?? {})) {
    if (!books[b]) errors.push(`${f}: الكتاب «${b}» غير معرّف في books.json`);
    for (const it of items) if (!it.loc || !it.paras?.length) errors.push(`${f}: مادة ${b} بلا موضع أو نص`);
  }
}
for (const [f, s] of readDir('content/irab')) {
  for (const a of s.ayat ?? []) {
    if (!quran.ayat[a.id]) errors.push(`${f}: الآية ${a.id} غير موجودة`);
    for (const w of a.words ?? []) if (!quran.words[w.id]) errors.push(`${f}: الكلمة ${w.id} غير موجودة`);
  }
}
// فوائد ابن عثيمين (data/fawaid): الآيات موجودة، ولكل فقرة نص وموضع، والترقيم متصاعد (قد يسقط رقم في المطبوع أو يتكرر)
const FAWAID = path.join(root, '../../data/fawaid/uthaymin');
for (const f of fs.existsSync(FAWAID) ? fs.readdirSync(FAWAID).filter((x) => x.endsWith('.json')) : []) {
  const d = JSON.parse(fs.readFileSync(path.join(FAWAID, f), 'utf8'));
  for (const g of d.groups) {
    const at = `fawaid/${f} ${g.from}-${g.to}`;
    if (g.from > g.to || !quran.ayat[`${d.surah}:${g.from}`] || !quran.ayat[`${d.surah}:${g.to}`]) errors.push(`${at}: آيات غير موجودة`);
    if (!g.items.length) errors.push(`${at}: قسم بلا فوائد`);
    let last = 0;
    for (const i of g.items.filter((x) => x.n)) {
      if (i.n < last || i.n > last + 4 || (i.to && i.to <= i.n)) errors.push(`${at}: ترقيم غير سليم عند ${i.n}`);
      last = i.to ?? i.n;
    }
    for (const i of g.items) if (!i.paras.length || i.paras.some((p) => !p.t || !/^ج\d+\/ص\d+$/.test(p.p) || !p.pg)) errors.push(`${at} (${i.n}): فقرة بلا نص أو موضع`);
  }
}
// التفاسير المستضافة (public/data/tafsir): كل آية في مقطع واحد أو في قائمة ما لا كلام عليه، والملفات كما في الفهرس؛
// ونسخ QUL (from: qul) قد يبقى منها مقاطع لم تُعرف صفحتها
const TAFSIR = path.join(root, 'content/tafsir');
const [tb, tsp, tpg] = ['books', 'spans', 'pages'].map((f) => JSON.parse(fs.readFileSync(path.join(TAFSIR, `${f}.json`), 'utf8')));
for (const b of tb.books) {
  if (!b.local) { errors.push(`${b.slug}: نصه غير مستضاف في الموقع`); continue; }
  let cover = 0;
  // الحزم p0 وp1 …: [سورة، من، إلى، النص]، وأوائلها في local
  const packs = Array.isArray(b.local) ? b.local.map(([s0, a0], k) => {
    const f = `tafsir/${b.slug}/p${k}.json`, rows = JSON.parse(fs.readFileSync(path.join(root, 'public/data', f), 'utf8'));
    if (rows[0][0] !== s0 || rows[0][1] !== a0) errors.push(`${f}: أوله ${rows[0][0]}:${rows[0][1]} لا ${s0}:${a0}`);
    return rows;
  }).flat() : null;
  packs?.forEach((r, i) => { const q = packs[i - 1]; if (q && (q[0] > r[0] || (q[0] === r[0] && q[2] >= r[1]))) errors.push(`${b.slug} ${r[0]}:${r[1]}: ليس على ترتيب المصحف`); });
  for (const { n, ayat } of quran.surahs) {
    const miss = tsp.miss[b.slug]?.[n] ?? [], seen = new Set();
    if (miss === 'all') continue;
    const firsts = [0, ...(packs ? [] : b.local[n] ?? [])];
    firsts.forEach((first, k) => {
      const f = packs ? `${b.slug} ${n}` : `tafsir/${b.slug}/${n}${first ? `-${first}` : ''}.json`, p = path.join(root, 'public/data', f);
      if (!packs && !fs.existsSync(p)) return errors.push(`${f}: غير موجود`);
      for (const [from, to, t] of packs ? packs.filter((r) => r[0] === n).map((r) => r.slice(1)) : JSON.parse(fs.readFileSync(p, 'utf8'))) {
        if (from > to || from < (first || 1) || to > ayat || to >= (firsts[k + 1] ?? Infinity) || !t?.trim()) errors.push(`${f}: مقطع غير سليم ${from}-${to}`);
        if (b.from !== 'qul' && !b.edition.unpaged && !tpg.pages[b.slug][`${n}:${from}`]) errors.push(`${f}: ${from} بلا صفحة`);
        if (to > from && !tsp.spans[b.slug][n]?.some(([x, y]) => x === from && y === to)) errors.push(`${f}: مدى ${from}-${to} ليس في spans.json`);
        for (let a = from; a <= to; a++) { if (seen.has(a)) errors.push(`${f}: الآية ${a} في مقطعين`); seen.add(a); }
      }
    });
    cover += seen.size;
    for (let a = 1; a <= ayat; a++) if (seen.has(a) === miss.includes(a)) errors.push(`${b.slug} ${n}:${a}: لا يتفق النص وقائمة ما لا كلام عليه`);
  }
  if (cover !== b.cover) errors.push(`${b.slug}: عدد الآيات ${cover} لا ${b.cover}`);
}
for (const w of warn) console.warn('تنبيه:', w);
if (errors.length) { for (const e of errors) console.error('خطأ:', e); process.exit(1); }
console.log('المحتوى سليم.');
