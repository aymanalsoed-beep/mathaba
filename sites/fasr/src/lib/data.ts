import fs from 'node:fs';
import path from 'node:path';

// طبقة البيانات: تقرأ نص القرآن (src/data/quran.json) والمحتوى العلمي (content/)
// وتبني منها الفهارس التي تحتاجها الصفحات وقت البناء.
// حين تنتقل البيانات إلى Supabase تُستبدل هذه الدوال باستعلامات، وتبقى الصفحات كما هي.



export type Word = {
  id: string; t: string; plain: string; pos: string;
  root?: string; lemma?: string; wazn?: string; sarf: string;
  prefix?: string; suffix?: string;
};
export type Ayah = { id: string; s: number; a: number; words: string[]; hizb?: boolean };
export type Surah = { n: number; name: string; type: string; ayat: number; bismillah?: string | null };
export type Book = {
  title: string; author: string; death?: number | null; kind: string;
  arrangement?: string; edition?: string; core?: boolean;
};
export type Naql = {
  book: string; loc?: string; text?: string; voice?: 'own' | 'reported';
  speaker?: string; note?: string; verified?: boolean | string;
  shahid?: { v: string; n?: string }[];
};
export type GharibEntry = {
  id: string; lafz: string; root: string; locations: string[]; degree: number;
  meaning?: string; status: string; nuqul: Naql[]; note?: string | null;
  occurrences_note?: string; by_usage?: boolean; implicit?: boolean; ishtiqaq?: Naql[];
};
export type LexiconEntry = {
  root: string; display: string; word?: string | null; asl?: string;
  lexicon_count?: number; status: string; normalization?: string | null;
  editor_note?: string | null;
  entries: { book: string; loc: string; texts: string[]; note?: string | null; verified?: boolean }[];
};

const Q = JSON.parse(fs.readFileSync(path.resolve(process.cwd(), 'src/data/quran.json'), 'utf8')) as {
  surahs: Surah[];
  ayat: Record<string, Omit<Ayah, 'id'>>;
  words: Record<string, Omit<Word, 'id'>>;
};

export const surahs: Surah[] = Q.surahs;
export const surahByNum = new Map(surahs.map((s) => [s.n, s]));
export const ayat: Ayah[] = Object.entries(Q.ayat).map(([id, a]) => ({ id, ...a }));
export const ayahById = new Map(ayat.map((a) => [a.id, a]));
export const words: Word[] = Object.entries(Q.words).map(([id, w]) => ({ id, ...w }));
export const wordById = new Map(words.map((w) => [w.id, w]));


// ── المحتوى العلمي: كل ملف JSON في مجلده يُقرأ تلقائيًا ──
// تُقرأ بـ fs وقت البناء لا بـ import، لأن ملفات الإعراب كبيرة (التفصيل للمصحف كله)، ولا يصل منها شيء إلى المتصفح.
const CONTENT = path.resolve(process.cwd(), 'content');
const readDir = (d: string): Record<string, unknown> => {
  const dir = path.join(CONTENT, d);
  if (!fs.existsSync(dir)) return {};
  return Object.fromEntries(
    fs.readdirSync(dir).filter((f) => f.endsWith('.json')).sort()
      .map((f) => [f, JSON.parse(fs.readFileSync(path.join(dir, f), 'utf8'))]),
  );
};
export const books = JSON.parse(fs.readFileSync(path.join(CONTENT, 'books.json'), 'utf8')) as Record<string, Book>;
const gharibFiles = readDir('gharib');
const lexiconFiles = readDir('lexicon');
const irabFiles = readDir('irab');

/** يوحّد صيغة الجذر: «ثجج» أو «ث ج ج» أو «ث-ج-ج» ← «ث-ج-ج». */
export function normRoot(r: string | null | undefined): string | undefined {
  if (!r) return undefined;
  return [...r.replace(/[\s\-ـ]/g, '')].join('-');
}

export const gharib: GharibEntry[] = Object.values(gharibFiles)
  .flat()
  .map((e: any) => ({ ...e, root: normRoot(e.root) }));

/** مداخل الغريب لكل كلمة: بموضعها، أو بلفظها المجرد في كل مواضعه (للكتب المرتبة على الحروف). */
export const gharibByWord = new Map<string, GharibEntry[]>();
for (const g of gharib) {
  for (const loc of g.locations) {
    const list = gharibByWord.get(loc) ?? [];
    list.push(g);
    gharibByWord.set(loc, list);
  }
}

export const lexicon: LexiconEntry[] = Object.values(lexiconFiles).map((e: any) => ({
  ...e, root: normRoot(e.root)!,
}));
export const lexiconByRoot = new Map(lexicon.map((l) => [l.root, l]));

// نص المادة كاملًا في المعاجم وكتب الاشتقاق: content/mawad/<الجذر>.json (يولّده scripts/lexicon)
// يُقرأ عند بناء صفحة الجذر وحدها، لأن مجموعه كبير.
export type Madda = { loc: string; paras: string[] };
const MAWAD = path.join(CONTENT, 'mawad');
export const mawadRoots = new Set(fs.existsSync(MAWAD) ? fs.readdirSync(MAWAD).filter((f) => f.endsWith('.json')).map((f) => f.slice(0, -5)) : []);
let _mawadByBook: Map<string, string[]> | undefined;
/** الجذور التي لكل كتاب فيها مادة (لصفحة الكتاب). */
export function mawadByBook() {
  if (_mawadByBook) return _mawadByBook;
  _mawadByBook = new Map();
  for (const r of mawadRoots) {
    const d = JSON.parse(fs.readFileSync(path.join(MAWAD, `${r}.json`), 'utf8')) as { books: Record<string, unknown> };
    for (const b of Object.keys(d.books)) _mawadByBook.set(b, [...(_mawadByBook.get(b) ?? []), r]);
  }
  return _mawadByBook;
}
export function mawadFor(root: string): [string, Madda[]][] {
  if (!mawadRoots.has(root)) return [];
  const d = JSON.parse(fs.readFileSync(path.join(MAWAD, `${root}.json`), 'utf8')) as { books: Record<string, Madda[]> };
  // المقاييس أولًا (لأنه كتاب الأصول والاشتقاق)، ثم بوفيات المؤلفين
  return Object.entries(d.books).sort(([a], [b]) =>
    a === 'ibn_faris_maqayis' ? -1 : b === 'ibn_faris_maqayis' ? 1 : (books[a]?.death ?? 9999) - (books[b]?.death ?? 9999));
}

// الإعراب: ملف لكل سورة بصيغة مسار الإعراب (ayat[].words[].i3rab ...)
export type IrabWord = { id: string; i3rab?: { fn: string; text: string }[] };
export type IrabAyah = {
  id: string; words: IrabWord[];
  sentences?: { fn: string; text: string }[];
  readings?: { label: string; preferred?: boolean; text: string; by?: string[] }[];
  sarf?: [string, string][]; balagha?: BalaghaNote[];
  refs?: Record<string, string>;
  quotes?: { work: string; vol?: string; page?: string; text: string; stance?: string; speaker?: string; verified?: string }[];
  tafseel?: { pages: [number, number]; text: string; footnotes?: { n: number; text: string }[] };
};
export type BalaghaNote = {
  type: string; span: [string, string]; note: string;
  quotes?: { work: string; vol?: string; page?: string; text: string; verified?: string }[];
};
export type IrabWork = { title: string; author: string; death?: number; layer: number; rights?: string; visible?: boolean };
export const irabWorks: Record<string, IrabWork> = {};
export const irabFunctions = new Map<string, string>();
export const balaghaTypes = new Map<string, { name: string; ilm: string }>();
export const irabByAyah = new Map<string, IrabAyah>();
export const irabByWord = new Map<string, IrabWord>();
for (const f of Object.values(irabFiles) as any[]) {
  Object.assign(irabWorks, f.works ?? {});
  for (const fn of f.functions ?? []) irabFunctions.set(fn.code, fn.name);
  for (const b of f.balagha_types ?? []) balaghaTypes.set(b.code, { name: b.name, ilm: b.ilm });
  for (const a of f.ayat ?? []) {
    irabByAyah.set(a.id, a);
    for (const w of a.words ?? []) irabByWord.set(w.id, w);
  }
}
// ——— إعراب الكلمة وحدها من «التفصيل» ———
// نص التفصيل للآية مقسوم على عناوين بلفظ القرآن (**لفظ**: إعرابه)، والعنوان كلمة أو عبارة.
// يُطابَق كل عنوان بكلمات الآية بالترتيب (بلا تشكيل، ثم بهيكل الحروف بلا حروف المد لاختلاف الرسم)،
// فتأخذ كل كلمة الفقرات التي عنوانها هي أو عبارة تشملها. وتنبيهات الجمل (※) للآية لا للكلمة.
const IRAB_DI = /[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u0640]/g;
const irabNz = (t: string) => t.replace(IRAB_DI, '').replace(/[أإآٱ]/g, 'ا').replace(/ى/g, 'ي').replace(/ة/g, 'ه')
  .replace(/ؤ/g, 'و').replace(/ئ/g, 'ي').replace(/ء/g, '').replace(/[^\u0621-\u064A]/g, '');
const irabSk = (t: string) => t.replace(/[اوي]/g, '');
export type IrabSeg = { head: string; text: string };
function splitTafseel(text: string, wids: string[]): Map<string, IrabSeg[]> {
  const nt = wids.map((w) => irabNz(Q.words[w]?.t ?? '')), kt = nt.map(irabSk);
  const out = new Map<string, IrabSeg[]>();
  let ptr = 0, head = '', cur: string[] | null = null, buf: string[] = [];
  const flush = () => {
    if (cur) for (const w of cur) { if (!out.has(w)) out.set(w, []); out.get(w)!.push({ head, text: buf.join('\n').trim() }); }
    cur = null; buf = [];
  };
  const match = (tok: string): string[] | null => {
    const t = irabNz(tok), k = irabSk(t);
    if (!t) return null;
    for (const start of [ptr, 0]) for (let j = start; j < wids.length; j++) {
      let a1 = '', a2 = '';
      for (let e = j; e < wids.length; e++) {
        a1 += nt[e]; a2 += kt[e];
        if (a1 === t || a2 === k) { ptr = j; return wids.slice(j, e + 1); }
        if (a2.length > k.length) break;
      }
    }
    if (t.length > 1) for (const start of [ptr, 0]) for (let j = start; j < wids.length; j++) if (nt[j].includes(t)) { ptr = j; return [wids[j]]; }
    return null;
  };
  for (const ln of text.split('\n')) {
    const s = ln.trim();
    if (!s) continue;
    if (s.startsWith('## ')) { flush(); head = s.slice(3); continue; }
    if (s.startsWith('※')) { flush(); continue; }
    const ms = [...s.matchAll(/\*\*([^*]+?)\*\*/g)];
    if (!ms.length || ms[0].index! > 0) { if (cur) buf.push(s); continue; }  // تتمة الفقرة (أوجه مرقّمة ونحوها)
    // يبدأ السطر بعنوان؛ وقد يتبعه عنوان آخر بعد نهاية جملة
    const pieces = ms.filter((m, i) => i === 0 || ['.', '؛'].includes(s.slice(m.index! - 2, m.index!).trim()));
    pieces.forEach((m, i) => {
      const seg = s.slice(m.index!, i + 1 < pieces.length ? pieces[i + 1].index! : s.length);
      // عنوان بلا إعراب بعده (كالآية كلها تُذكر ثم تُفصَّل) لا يُنسب إلى كلماتها
      if (!seg.slice(m[0].length).replace(/\[[0-9٠-٩]+\]|[:：\s]/g, '')) { flush(); return; }
      const ws = match(m[1]);
      if (ws) { flush(); cur = ws; buf = [seg]; }
      else if (cur) buf.push(seg);  // عنوان لم يطابق كلمة (جزء منها كـ«اسم» في «بسم»): تتمة لما قبله
    });
  }
  flush();
  return out;
}
const irabSplitCache = new Map<string, Map<string, IrabSeg[]>>();
/** تقسيم إعراب الآية على كلماتها (للصفحة الثابتة وملف السورة لصفحات الكلمات المعروضة في المتصفح). */
export function tafseelSplit(aid: string): Map<string, IrabSeg[]> | null {
  const t = irabByAyah.get(aid)?.tafseel, wids = Q.ayat[aid]?.words;
  if (!t?.text || !wids) return null;
  if (!irabSplitCache.has(aid)) irabSplitCache.set(aid, splitTafseel(t.text, wids));
  return irabSplitCache.get(aid)!;
}
/** فقرات «التفصيل» التي تخص الكلمة (عنوانها الكلمة أو عبارة فيها)، مع حواشي الآية التي تحيل إليها. */
export function tafseelForWord(id: string): { segs: IrabSeg[]; footnotes: { n: number; text: string }[] } | null {
  const [s, a] = id.split(':'), aid = `${s}:${a}`;
  const t = irabByAyah.get(aid)?.tafseel;
  const wids = Q.ayat[aid]?.words;
  if (!t?.text || !wids) return null;
  if (!irabSplitCache.has(aid)) irabSplitCache.set(aid, splitTafseel(t.text, wids));
  const segs = irabSplitCache.get(aid)!.get(id);
  if (!segs?.length) return null;
  const AR = '٠١٢٣٤٥٦٧٨٩', refs = new Set<number>();
  for (const g of segs) for (const m of g.text.matchAll(/\[([0-9٠-٩]{1,3})\]/g)) refs.add(Number(m[1].replace(/[٠-٩]/g, (d) => String(AR.indexOf(d)))));
  return { segs, footnotes: (t.footnotes ?? []).filter((f) => refs.has(f.n)) };
}

/** النكات البلاغية التي يشمل نطاقها الكلمة. */
/** شواهد الغريب: كل شاهد في نقول كتب الغريب (المعنى والاشتقاق) للمداخل التي تشمل الكلمة،
 * بلا تكرار، ومع كل شاهد الكتب التي استشهدت به. يُجمع آليًا فيظهر كل شاهد يُضاف إلى نقل. */
export function shawahidFor(id: string): { v: string; n?: string; books: string[] }[] {
  const out = new Map<string, { v: string; n?: string; books: string[] }>();
  const key = (v: string) => v.replace(/[\u064B-\u0652\u0670\s.…،,()«»]/g, '');
  for (const g of gharibByWord.get(id) ?? []) {
    for (const q of [...g.nuqul, ...(g.ishtiqaq ?? [])]) {
      for (const sh of q.shahid ?? []) {
        const k = key(sh.v);
        const cur = out.get(k) ?? { v: sh.v, n: sh.n, books: [] };
        if (!cur.n || cur.n === 'غير منسوب') cur.n = sh.n ?? cur.n;
        if (!cur.books.includes(q.book)) cur.books.push(q.book);
        out.set(k, cur);
      }
    }
  }
  return [...out.values()];
}

export function balaghaForWord(id: string): BalaghaNote[] {
  const [s, a, w] = id.split(':').map(Number);
  const list = irabByAyah.get(`${s}:${a}`)?.balagha;
  if (!Array.isArray(list)) return [];
  return list.filter((b) => {
    if (!b?.span) return false;
    const from = Number(b.span[0].split(':')[2]), to = Number(b.span[1].split(':')[2]);
    return w >= from && w <= to;
  });
}
/** المصادر التي قرر صاحب الموقع إخفاءها (visible: false) لا تُعرض. */
export const workVisible = (id: string) => irabWorks[id]?.visible !== false;

// ── صفحات المصحف (مصحف المدينة 1421هـ، 604 صفحات) ──
export type MushafToken = [string, string] | [0, string, number]; // [كلمة، رمز] أو [0، رمز، رقم الآية]
export type MushafLine = { t: 's'; s: number } | { t: 'b' } | { t: 'a'; c: number; k: MushafToken[] };
const MP = JSON.parse(fs.readFileSync(path.resolve(process.cwd(), 'src/data/mushaf-pages.json'), 'utf8')) as {
  edition: string; pages: { p: number; l: MushafLine[] }[];
  surah_start: Record<number, number>; juz_start: Record<number, number>; hizb_start: Record<number, number>;
  word_page: Record<string, number>;
};
export const mushafPages = MP.pages;
export const mushafEdition = MP.edition;
export const surahStart = MP.surah_start;
export const juzStart = MP.juz_start;
export const hizbStart = MP.hizb_start;
export const wordPage = (id: string) => MP.word_page[id];
export const ayahPage = (s: number, a: number) => MP.word_page[`${s}:${a}:1`];
export const juzOfPage = (p: number) => { let j = 1; for (let i = 1; i <= 30; i++) if (juzStart[i] <= p) j = i; return j; };
export const hizbOfPage = (p: number) => { let h = 1; for (let i = 1; i <= 60; i++) if (hizbStart[i] <= p) h = i; return h; };

// ── صفحات الكلمات الثابتة ──
// تُولَّد صفحة ثابتة لكل كلمة في سور المرحلة الأولى (جزء عمّ) ولكل كلمة لها مادة،
// وتُعرض بقية كلمات المصحف في المتصفح من ملف السورة (src/pages/404.astro)، حتى لا يتجاوز الموقع حجم الاستضافة.
export const PHASE_FROM_SURAH = 78;
/** الكلمة التي لا يفسرها إلا كتاب معاصر (مدخل آلي درجته ٠) تُعرض في المتصفح من /data/s/<س>.json، توفيرًا لحجم الموقع. */
export const onlyModernGharib = (id: string) => {
  const list = gharibByWord.get(id);
  return !!list && list.every((g: any) => g.auto && g.degree === 0);
};
export const hasStaticPage = (id: string) =>
  Number(id.split(':')[0]) >= PHASE_FROM_SURAH ||
  (gharibByWord.has(id) && !onlyModernGharib(id)) ||
  !!irabByWord.get(id)?.i3rab?.length;

// ── الجذور ──
export const wordsByRoot = new Map<string, Word[]>();
for (const w of words) {
  if (!w.root) continue;
  const list = wordsByRoot.get(w.root) ?? [];
  list.push(w);
  wordsByRoot.set(w.root, list);
}
export const roots = [...wordsByRoot.keys()].sort((a, b) => a.localeCompare(b, 'ar'));

// ── أدوات ──
const AR_DIGITS = '٠١٢٣٤٥٦٧٨٩';
export const ar = (n: number | string) => String(n).replace(/\d/g, (d) => AR_DIGITS[+d]);

/** العدد مع معدوده: مرة واحدة، مرتان، ٣ مرات، ١١ مرة. */
export function counted(n: number, [one, two, few, many]: [string, string, string, string]) {
  if (n === 1) return one;
  if (n === 2) return two;
  const m = n % 100;
  return `${ar(n)} ${m >= 3 && m <= 10 ? few : many}`;
}
export const TIMES: [string, string, string, string] = ['مرة واحدة', 'مرتين', 'مرات', 'مرة'];
export const FORMS: [string, string, string, string] = ['صيغة واحدة', 'صيغتين', 'صيغ', 'صيغة'];

export const rootDisplay = (r: string) => r.replaceAll('-', ' ');

/** تطبيع للبحث: حذف التشكيل، وتوحيد الهمزات والتاء المربوطة والألف المقصورة. */
export function normalize(s: string): string {
  return s
    .replace(/[ؐ-ًؚ-ٰٟۖ-ۭـ]/g, '')
    .replace(/[أإآٱ]/g, 'ا')
    .replace(/ى/g, 'ي')
    .replace(/ة/g, 'ه')
    .replace(/ؤ/g, 'و')
    .replace(/ئ/g, 'ي')
    .trim();
}

const BASE = import.meta.env.BASE_URL.replace(/\/$/, '');
/** رابط داخلي مع مسار الموقع. */
export const url = {
  home: () => `${BASE}/`,
  surah: (s: number) => `${BASE}/سورة/${s}/`,
  ayah: (s: number, a: number) => `${BASE}/آية/${s}/${a}/`,
  word: (id: string) => `${BASE}/كلمة/${id}/`,
  root: (r: string) => `${BASE}/جذر/${r}/`,
  book: (id: string) => `${BASE}/كتاب/${id}/`,
  tafsir: (slug: string) => `${BASE}/تفسير/${slug}/`,
  page: (p: string) => `${BASE}/${p}/`,
  mushaf: (p: number) => `${BASE}/صفحة/${p}/`,
  asset: (p: string) => `${BASE}/${p}`,
};

export function ayahText(a: Ayah) {
  return a.words.map((id) => wordById.get(id)!.t).join(' ');
}

export function bookLabel(id: string) {
  const b = books[id] ?? (irabWorks[id] ? { title: irabWorks[id].title, author: irabWorks[id].author, death: irabWorks[id].death } : null);
  if (!b) return { title: id, author: '', death: null as number | null | undefined };
  return b;
}

export function deathOf(id: string): number {
  return books[id]?.death ?? irabWorks[id]?.death ?? 9999;
}

// ── كتب التفسير (ما بعد المأثور): الفهرس في content/tafsir، والنصوص تُجلب على جهة العميل آيةً آية (وما له local فمن public/data/tafsir، يبنيه scripts/build_turath_tafsir.py) ──
export interface TafsirBook { slug: string; cat: string; title: string; author: string; death?: number; cover?: number; about?: string; edition?: { text: string; shamela: number; openiti: string; multiVol: boolean; unpaged?: boolean; source?: { name: string; url: string }; parts?: [number, string, string][]; missing?: string }; local?: Record<string, number[]>; status?: string }
export const tafsirMeta = JSON.parse(fs.readFileSync(path.join(CONTENT, 'tafsir/books.json'), 'utf8')) as {
  source: { name: string; repo: string; version: string; license: string; origin: string };
  categories: { id: string; label: string; note: string }[];
  books: TafsirBook[];
};
const tafsirIdx = JSON.parse(fs.readFileSync(path.join(CONTENT, 'tafsir/spans.json'), 'utf8')) as {
  spans: Record<string, Record<string, [number, number][]>>;
  miss: Record<string, Record<string, number[] | 'all'>>;
};
const tafsirSpans = tafsirIdx.spans;
/** أرقام الكتب (بترتيبها في books.json) التي ليس لها كلام على الآية */
export function tafsirMissingFor(s: number, a: number): number[] {
  return tafsirMeta.books.flatMap((b, i) => {
    const m = tafsirIdx.miss[b.slug]?.[String(s)];
    return m === 'all' || m?.includes(a) ? [i] : [];
  });
}
/** مدى المقطع الذي يفسّر الآية في كل كتاب: [من، إلى] */
export function tafsirSpansFor(s: number, a: number): Record<string, [number, number]> {
  const out: Record<string, [number, number]> = {};
  for (const b of tafsirMeta.books) {
    const g = tafsirSpans[b.slug]?.[String(s)]?.find(([f, t]) => f <= a && a <= t);
    out[b.slug] = g ?? [a, a];
  }
  return out;
}

const tafsirPages = JSON.parse(fs.readFileSync(path.join(CONTENT, 'tafsir/pages.json'), 'utf8')).pages as Record<string, Record<string, [number, number, number, number]>>;
/** الجزء والصفحة لمقطع الآية في كل كتاب له طبعة مُطابَقة: [ج، ص، ج إلى، ص إلى] */
export function tafsirPagesFor(s: number, a: number): Record<string, [number, number, number, number]> {
  const sp = tafsirSpansFor(s, a), out: Record<string, [number, number, number, number]> = {};
  for (const b of tafsirMeta.books) {
    const v = tafsirPages[b.slug]?.[`${s}:${sp[b.slug][0]}`];
    if (v) out[b.slug] = v;
  }
  return out;
}

/** ما تحتاجه القراءة المتصلة لكتاب: مدى مقاطعه، والآيات التي لا كلام له عليها، ومواضعها في المطبوع. */
export const tafsirIndex = (slug: string) => ({ spans: tafsirSpans[slug] ?? {}, miss: tafsirIdx.miss[slug] ?? {}, pages: tafsirPages[slug] ?? {} });
/** عدد آيات السورة التي للكتاب كلام عليها. */
export const tafsirCover = (slug: string, s: Surah) => { const m = tafsirIdx.miss[slug]?.[String(s.n)]; return m === 'all' ? 0 : s.ayat - (m?.length ?? 0); };
