import fs from 'node:fs';
import path from 'node:path';

// طبقة البيانات: تقرأ نص المصحف (src/data/quran.json) والمحتوى العلمي (content/)
// وتبني الفهارس وقت البناء. حين تنتقل البيانات إلى قاعدة «مثابة» (مخطط afnan)
// تُستبدل هذه الدوال باستعلامات، وتبقى الصفحات كما هي.

export type Surah = { n: number; name: string; type: string; ayat: number; bismillah?: string | null };
export type Ayah = { id: string; s: number; a: number; t: string; h?: number };
export type Book = { title: string; lib?: number; author: string; death?: number; kind?: string; alt?: string; tahqiq?: string; note?: string; cite?: string };
export type Anchor = { s: number; a?: number; to?: number; role?: string; note?: string };
export type Evidence = { book: string; loc?: string; text?: string; speaker?: string; note?: string; verified?: boolean; role?: 'daraja' };
// درجة الحديث في الفضائل: خلاصة أحكام المحدثين المنقولة في النقول ذات role:'daraja'
export type Daraja = { level: 'sahih' | 'hasan' | 'mukhtalaf' | 'daif' | 'daif_jiddan' | 'mawdu' | 'mawquf' | 'mursal' | 'nohukm'; label: string };
export type Qawl = { text: string; by?: string; rajih?: boolean };
export type Entry = {
  id: string; kind: Kind; title: string; summary?: string; body?: string; status: 'draft' | 'reviewed';
  anchors: Anchor[]; aqwal?: Qawl[]; evidence?: Evidence[];
  [extra: string]: unknown;
};
export type SurahInfo = { names?: string[]; maqasid?: string[] };

// العلوم: ترتيبها هنا هو ترتيب ظهورها في صفحة الآية. الرموز نفسها في مخطط القاعدة (afnan.entry_kind).
export const KINDS = {
  sabab: { name: 'أسباب النزول', color: '#C2793A' },
  makan: { name: 'المكي والمدني', color: '#3A7CA5' },
  naskh: { name: 'الناسخ والمنسوخ', color: '#B5485D' },
  munasaba: { name: 'المناسبات', color: '#4F8A3C' },
  mutashabih: { name: 'المتشابه اللفظي', color: '#7A5CB0' },
  mushkil: { name: 'مشكل القرآن', color: '#A0762A' },
  hukm: { name: 'آيات الأحكام', color: '#5B6B7A' },
  ijaz: { name: 'الإعجاز', color: '#2F6F8F' },
  mubham: { name: 'مبهمات القرآن', color: '#9A5B8C' },
  mathal: { name: 'أمثال القرآن', color: '#5B7F3A' },
  qasam: { name: 'أقسام القرآن', color: '#8C6A2F' },
  fatiha: { name: 'فواتح السور وخواتيمها', color: '#3E6E8C' },
  nuzul: { name: 'أحوال النزول', color: '#7A4E8C' },
  usul: { name: 'مباحث الأصول في القرآن', color: '#4E6B5C' },
  wajh: { name: 'الوجوه والنظائر', color: '#8C4E5B' },
  qaida: { name: 'قواعد التفسير', color: '#4A6A8A' },
  fadl: { name: 'الفضائل', color: '#2F8F83' },
  asma: { name: 'أسماء السور', color: '#3F7F6B' },
  maqati: { name: 'مقاطع السورة', color: '#5B7F3F' },
  maqsad: { name: 'المقاصد', color: '#6B8E23' },
  link: { name: 'روابط بين الآيات', color: '#8A5A44' },
} as const;
export type Kind = keyof typeof KINDS;

export const ROLES: Record<string, string> = {
  nasikh: 'الناسخة', mansukh: 'المنسوخة', from: 'طرف', to: 'طرف', member: 'موضع', dalil: 'دليل', main: 'الموضع', mushkil: 'موضع الإشكال', muarid: 'يوهم معارضتها',
  mujmal: 'المجمل', mubayyin: 'المبيِّن', mufassir: 'تفسّرها',
};

// أغصان «روابط بين الآيات»: نوع الصلة بين الآيتين. مداخل link بحقلها link_kind، وموهم التعارض من مشكل القرآن،
// والمتشابه اللفظي، وما سواها باسم علمه.
export const BRANCHES: Record<string, { name: string; color: string }> = {
  tafsir: { name: 'تفسير آية بآية', color: '#8A5A44' },
  bayan: { name: 'المجمل والمبيَّن', color: '#B0703A' },
  taarud: { name: 'موهم التعارض', color: '#A0762A' },
  qissa: { name: 'القصة الواحدة', color: '#6B5B95' },
};
export function branchOf(e: Entry): { key: string; name: string; color: string } {
  if (e.kind === 'link') {
    const k = typeof e.link_kind === 'string' && BRANCHES[e.link_kind] ? e.link_kind : 'tafsir';
    return { key: k, ...BRANCHES[k] };
  }
  if (e.kind === 'mushkil' && e.mushkil_kind === 'mawhum_taarud') return { key: 'taarud', ...BRANCHES.taarud };
  return { key: e.kind, ...KINDS[e.kind] };
}

const ROOT = process.cwd();
const Q = JSON.parse(fs.readFileSync(path.join(ROOT, 'src/data/quran.json'), 'utf8')) as {
  surahs: Surah[]; ayat: Record<string, { t: string; h?: number }>;
};
export const surahs = Q.surahs;
export const surahByNum = new Map(surahs.map((s) => [s.n, s]));
export const ayat: Ayah[] = Object.entries(Q.ayat).map(([id, a]) => {
  const [s, n] = id.split(':').map(Number);
  return { id, s, a: n, ...a };
});
export const ayahById = new Map(ayat.map((a) => [a.id, a]));
export const ayatOf = (s: number) => ayat.filter((a) => a.s === s);

const CONTENT = path.join(ROOT, 'content');
const readJson = (p: string) => JSON.parse(fs.readFileSync(path.join(CONTENT, p), 'utf8'));
export const books = readJson('books.json') as Record<string, Book>;
export const surahInfo = readJson('surahs/index.json') as Record<string, SurahInfo>;
export const entries: Entry[] = fs.readdirSync(path.join(CONTENT, 'entries'))
  .filter((f) => f.endsWith('.json')).sort()
  .flatMap((f) => readJson(`entries/${f}`) as Entry[])
  // مقاصد السور: ملف لكل سورة (content/maqasid/NNN.json) فيه مدخل واحد بنقول مصادره
  .concat(fs.readdirSync(path.join(CONTENT, 'maqasid')).filter((f) => f.endsWith('.json')).sort()
    .map((f) => readJson(`maqasid/${f}`) as Entry))
  // تناسب السور: ملف لكل سورة (content/munasabat/NNN.json) فيه مناسبتها لما قبلها بنقول مصادرها
  .concat(fs.readdirSync(path.join(CONTENT, 'munasabat')).filter((f) => f.endsWith('.json')).sort()
    .map((f) => readJson(`munasabat/${f}`) as Entry))
  // أسباب النزول: ملف لكل سورة (content/asbab/NNN.json) فيه مصفوفة أسبابها، كل سبب بنقوله ودرجته
  .concat(fs.readdirSync(path.join(CONTENT, 'asbab')).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => readJson(`asbab/${f}`) as Entry[]))
  // المتشابه اللفظي: ملف لكل سورة (content/mutashabih/NNN.json) فيه مسائلها مرتبة على المصدر
  .concat(fs.readdirSync(path.join(CONTENT, 'mutashabih')).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => readJson(`mutashabih/${f}`) as Entry[]))
  // المكي والمدني: ملف لكل سورة (content/makan/NNN.json) فيه حكم السورة وترتيب نزولها، ثم الآيات المستثناة منها
  .concat(fs.readdirSync(path.join(CONTENT, 'makan')).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => readJson(`makan/${f}`) as Entry[]))
  // الناسخ والمنسوخ: ملف لكل سورة (content/naskh/NNN.json) فيه الآيات التي ادُّعي عليها النسخ، بالأقوال ونقول مصادرها
  .concat(fs.readdirSync(path.join(CONTENT, 'naskh')).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => readJson(`naskh/${f}`) as Entry[]))
  // الفضائل: ملف لكل سورة (content/fadail/NNN.json) فيه مصفوفة مداخل بدرجة كل حديث وأحكام المحدثين عليه
  .concat(fs.readdirSync(path.join(CONTENT, 'fadail')).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => readJson(`fadail/${f}`) as Entry[]))
  // مشكل القرآن وموهم التعارض: ملف لكل سورة (content/mushkil/NNN.json) فيه مسائلها، وكل مسألة تربط الآية بالآيات التي يوهم ظاهرها معارضتها
  .concat(fs.readdirSync(path.join(CONTENT, 'mushkil')).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => readJson(`mushkil/${f}`) as Entry[]))
  // آيات الأحكام: ملف لكل سورة (content/ahkam/NNN.json) فيه كل آية عدّها ابن العربي في الأحكام، والمسائل المفصلة بأقوال المذاهب ونقولها
  .concat(fs.readdirSync(path.join(CONTENT, 'ahkam')).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => readJson(`ahkam/${f}`) as Entry[]))
  // مناسبة الآية لما قبلها: ملف لكل سورة (content/tanasub/NNN.json) يولّده scripts/tanasub/build.py من «نظم الدرر» للبقاعي
  .concat(fs.readdirSync(path.join(CONTENT, 'tanasub')).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => readJson(`tanasub/${f}`) as Entry[]))
  // وجوه الإعجاز: ملف لكل سورة (content/ijaz/NNN.json) يولّده scripts/ijaz/build.py من نقول كتب الإعجاز (الرماني، الخطابي، الجرجاني)
  .concat(fs.readdirSync(path.join(CONTENT, 'ijaz')).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => readJson(`ijaz/${f}`) as Entry[]))
  // روابط بين الآيات: ملف لكل سورة (content/links/NNN.json) يولّده scripts/links/build.py من «أضواء البيان» للشنقيطي
  .concat(fs.existsSync(path.join(CONTENT, 'links')) ? fs.readdirSync(path.join(CONTENT, 'links')).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => readJson(`links/${f}`) as Entry[]) : [])
  // مبهمات القرآن: ملف لكل سورة (content/mubhamat/NNN.json) يولّده scripts/mubhamat/build.py من «مفحمات الأقران» للسيوطي
  .concat(fs.readdirSync(path.join(CONTENT, 'mubhamat')).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => readJson(`mubhamat/${f}`) as Entry[]))
  // أمثال القرآن: content/amthal/amthal.json يولّده scripts/amthal/build.py من «الأمثال في القرآن» لابن القيم
  .concat(readJson('amthal/amthal.json') as Entry[])
  // أقسام القرآن: content/aqsam/aqsam.json يولّده scripts/aqsam/build.py من «التبيان في أقسام القرآن» لابن القيم
  .concat(readJson('aqsam/aqsam.json') as Entry[])
  // فواتح السور وخواتيمها والحروف المقطعة: content/fawatih/fawatih.json من «الإتقان» (scripts/fawatih/build.py)
  .concat(readJson('fawatih/fawatih.json') as Entry[])
  // أحوال النزول (السفري والليلي وأول ما نزل وآخره…): content/nuzul/nuzul.json من «الإتقان» (scripts/nuzul/build.py)
  .concat(readJson('nuzul/nuzul.json') as Entry[])
  // مباحث الأصول (العام والخاص، المطلق والمقيد، المنطوق والمفهوم، المقدم والمؤخر): content/usul/usul.json من «الإتقان»
  .concat(readJson('usul/usul.json') as Entry[])
  // الوجوه والنظائر: content/wujuh/wujuh.json من «الإتقان» النوع ٣٩ (scripts/wujuh/build.py)
  .concat(readJson('wujuh/wujuh.json') as Entry[])
  // قواعد التفسير: content/qawaid/qawaid.json من «القواعد الحسان» للسعدي (scripts/qawaid/build.py)
  .concat((readJson('qawaid/qawaid.json') as Entry[]).map((e) => { // القاعدة من فقرة واحدة تُعرض بنصها كاملًا، لا بأولها
    const ps = e.paras as { t: string }[];
    return ps.length === 1 ? { ...e, evidence: [{ ...e.evidence![0], text: ps[0].t }] } : e;
  }))
  // أسماء السور: ملف لكل سورة (content/asma/NNN.json) فيه أسماؤها ومن سمّاها بها، بنقول مصادرها
  .concat(fs.readdirSync(path.join(CONTENT, 'asma')).filter((f) => f.endsWith('.json')).sort()
    .map((f) => readJson(`asma/${f}`) as Entry))
  // مقاطع السور: ملف لكل سورة (content/maqati/NNN.json) فيه مقاطعها الموضوعية بعناوينها ومداها من التفسير المنير
  .concat(fs.readdirSync(path.join(CONTENT, 'maqati')).filter((f) => f.endsWith('.json')).sort()
    .map((f) => readJson(`maqati/${f}`) as Entry))
  // التفسير الموضوعي لسور القرآن (جامعة الشارقة): ملف لكل سورة (content/sharjah/NNN.json) فيه محورها ومناسباتها ومقاطعها، مداخل بعلومها (maqsad، munasaba، maqati)
  .concat(fs.existsSync(path.join(CONTENT, 'sharjah')) ? fs.readdirSync(path.join(CONTENT, 'sharjah')).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => readJson(`sharjah/${f}`) as Entry[]) : []);
export const entryById = new Map(entries.map((e) => [e.id, e]));

// حالة المدخل كما تظهر للقارئ: «موثّق» بعد مراجعة المدخل كله (status: reviewed)،
// و«النقل موثّق» لمسودة كل نقولها روجعت على نص مصدرها (أو مقاطع روجعت عناوينها على الكتاب)،
// و«مسودة» لما سوى ذلك. الحالة الوسطى محسوبة وقت البناء ولا تُكتب في البيانات.
export type Shown = 'reviewed' | 'naql' | 'draft';
export const STATUS: Record<Shown, { name: string; hint: string }> = {
  reviewed: { name: 'موثّق', hint: 'روجع المدخل كله: خلاصته ونقوله ومواضعه' },
  naql: { name: 'النقل موثّق', hint: 'نقوله مطابقة لنص مصادرها، والخلاصة والمواضع لم تُراجع بعد' },
  draft: { name: 'مسودة', hint: 'فيه نقل لم يُطابق على مصدره بعد، أو لا نقل فيه' },
};
export function shownStatus(e: Entry): Shown {
  if (e.status === 'reviewed') return 'reviewed';
  const ev = e.evidence ?? [];
  if (ev.length ? ev.every((v) => v.verified) : Array.isArray(e.sections) && !!e.book) return 'naql';
  return 'draft';
}
/** كتب المدخل: كتب نقوله، وكتاب المقاطع. */
export const entryBooks = (e: Entry) => [...new Set([...(e.evidence ?? []).map((v) => v.book), ...(e.book ? [e.book as string] : [])])];
/** سورة المدخل في ترتيب صفحات العلم: سورة أول موضع له. */
export const entrySurah = (e: Entry) => e.anchors[0]?.s ?? 0;
/** العلم الكثير المداخل يُقسم صفحاتٍ على السور (/علم/<نوع>/<سورة>/)، والقليل في صفحة واحدة. */
export const SPLIT = 40;
export const kindEntries = (k: string) => entries.filter((e) => e.kind === k);
export const isSplit = (k: string) => k !== 'qaida' && kindEntries(k).length > SPLIT; // القواعد مرتبة على كتابها لا على السور

// قواعد التفسير: فقراتها (paras) وأبوابها في صفحة العلم. الأبواب من وضع مثابة، لا من الكتاب.
export type QaidaPara = { t: string; p: string; refs?: string[] };
export const QAIDA_BABS: Record<string, string> = {
  dalalat: 'دلالات الألفاظ والسياق', tariqa: 'طريقة القرآن في البيان والتقرير', asma: 'الأسماء الحسنى وختم الآيات', hidayat: 'هدايات وسنن',
};
/** كلام السعدي عن الآية نفسها في القاعدة. الفقرة التي تسرد آيات كثيرة بلا كلام على كل آية لا تُعرض، ويكفي أول القاعدة. */
export const qaidaAt = (e: Entry, id: string): QaidaPara[] =>
  ((e.paras as QaidaPara[] | undefined) ?? []).filter((x) => x.refs?.includes(id) && x.refs.length <= 8);

/** كل الآيات التي يغطيها الموضع. موضع بلا آية = السورة كلها. */
export function anchorAyat(x: Anchor): string[] {
  const s = surahByNum.get(x.s);
  if (!s) return [];
  const from = x.a ?? 1, to = x.to ?? x.a ?? s.ayat;
  return Array.from({ length: to - from + 1 }, (_, i) => `${x.s}:${from + i}`);
}
export const isSurahAnchor = (x: Anchor) => x.a == null;

// الفهارس: مداخل كل آية، ومداخل كل سورة (على مستوى السورة كلها)
export const entriesByAyah = new Map<string, Entry[]>();
export const surahEntries = new Map<number, Entry[]>();
for (const e of entries) {
  for (const x of e.anchors) {
    if (isSurahAnchor(x)) {
      const l = surahEntries.get(x.s) ?? [];
      if (!l.includes(e)) l.push(e);
      surahEntries.set(x.s, l);
      continue;
    }
    for (const id of anchorAyat(x)) {
      const l = entriesByAyah.get(id) ?? [];
      if (!l.includes(e)) l.push(e);
      entriesByAyah.set(id, l);
    }
  }
}
const order = Object.keys(KINDS);
const byKind = (a: Entry, b: Entry) => order.indexOf(a.kind) - order.indexOf(b.kind);
for (const l of entriesByAyah.values()) l.sort(byKind);
for (const l of surahEntries.values()) l.sort(byKind);

/** عدد المداخل في كل سورة (على آياتها أو عليها كلها). */
export function surahCount(n: number): number {
  const set = new Set(surahEntries.get(n) ?? []);
  for (const a of ayatOf(n)) for (const e of entriesByAyah.get(a.id) ?? []) set.add(e);
  return set.size;
}

export type Link = { to: string; kind: Kind; entry: Entry; role?: string; note?: string };
/** روابط الآية: كل مدخل له أكثر من موضع يصل الآية بالمواضع الأخرى. */
export function linksOf(id: string): Link[] {
  const out: Link[] = [];
  for (const e of entriesByAyah.get(id) ?? []) {
    if (e.kind === 'qaida') continue; // آيات القاعدة أمثلة لها، وليست صلةً بين آية وآية
    const mine = e.anchors.find((x) => !isSurahAnchor(x) && anchorAyat(x).includes(id));
    // الآية المفسِّرة أو المبيِّنة تتصل بالآية التي فسّرتها وحدها، لا بأخواتها المستشهد بها معها
    const leaf = mine?.role === 'mufassir' || mine?.role === 'mubayyin';
    for (const x of e.anchors) {
      if (x === mine || isSurahAnchor(x)) continue;
      if (leaf && (x.role === 'mufassir' || x.role === 'mubayyin')) continue;
      const to = `${x.s}:${x.a}${x.to ? '-' + x.to : ''}`;
      if (to === id || out.some((l) => l.to === to && l.entry === e)) continue;
      out.push({ to, kind: e.kind, entry: e, role: x.role, note: x.note });
    }
  }
  return out;
}

const BASE = (import.meta.env.BASE_URL ?? '/').replace(/\/?$/, '/');
export const url = {
  home: () => BASE,
  surah: (n: number) => `${BASE}سورة/${n}/`,
  ayah: (s: number, a: number) => `${BASE}سورة/${s}/#a${a}`,
  mushaf: (p: number) => `${BASE}مصحف/${p}/`,
  kind: (k: string) => `${BASE}علم/${k}/`,
  kindSurah: (k: string, s: number) => `${BASE}علم/${k}/${s}/`,
  /** رابط المدخل في صفحة علمه */
  entry: (e: { id: string; kind: string; anchors: Anchor[] }) => `${BASE}علم/${e.kind}/${isSplit(e.kind) ? `${e.anchors[0]?.s ?? 0}/` : ''}#${e.id}`,
  page: (p: string) => `${BASE}${p}/`,
  asset: (p: string) => `${BASE}${p}`,
};
export const ar = (n: number | string) => String(n).replace(/\d/g, (d) => '٠١٢٣٤٥٦٧٨٩'[+d]);
export const refName = (id: string) => {
  const [s, a] = id.split(':');
  return `${surahByNum.get(+s)?.name ?? s} ${ar(a.replace('-', '–'))}`;
};
export const ayahText = (id: string) => ayahById.get(id.split('-')[0])?.t ?? '';
export const bookLabel = (b: string) => books[b]?.title ?? b;

// ── المصحف بالصفحات (مصحف المدينة 1421هـ، 604 صفحات، QPC V2) ──
// المصدر نفسه الذي في «فسر» (src/data/mushaf-pages.json): كل سطر رموز في خط صفحته، وكل رمز كلمة أو علامة آية.
export type MushafToken = [string, string] | [0, string, number]; // [كلمة، رمز] أو [0، رمز، رقم الآية]
export type MushafLine = { t: 's'; s: number } | { t: 'b' } | { t: 'a'; c: number; k: MushafToken[] };
const MP = JSON.parse(fs.readFileSync(path.join(ROOT, 'src/data/mushaf-pages.json'), 'utf8')) as {
  edition: string; pages: { p: number; l: MushafLine[] }[];
  surah_start: Record<number, number>; juz_start: Record<number, number>; hizb_start: Record<number, number>;
  word_page: Record<string, number>;
};
export const mushafPages = MP.pages;
export const mushafEdition = MP.edition;
export const surahStart = MP.surah_start;
export const juzStart = MP.juz_start;
export const ayahPage = (s: number, a: number) => MP.word_page[`${s}:${a}:1`];
export const juzOfPage = (p: number) => { let j = 1; for (let i = 1; i <= 30; i++) if (juzStart[i] <= p) j = i; return j; };
export const hizbOfPage = (p: number) => { let h = 1; for (let i = 1; i <= 60; i++) if (MP.hizb_start[i] <= p) h = i; return h; };
/** أول آية في كل صفحة [سورة، آية]، ليجد المتصفح صفحة أي آية دون ملف كبير. */
// (أول آية تبدأ فيها؛ فإن لم تبدأ فيها آية فقيمة الصفحة التي قبلها)
export const pageFirstAyah: [number, number][] = [];
for (const pg of MP.pages) {
  let v: [number, number] | undefined;
  for (const L of pg.l) if (!v && L.t === 'a') for (const t of L.k) if (t[0] && String(t[0]).endsWith(':1')) { const [s, a] = String(t[0]).split(':').map(Number); v = [s, a]; break; }
  pageFirstAyah.push(v ?? pageFirstAyah[pageFirstAyah.length - 1] ?? [1, 1]);
}
/** السور التي تبدأ أو تمر في الصفحة، بترتيبها. */
export const surahsOfPage = (p: number) => {
  const out: number[] = [];
  for (const L of mushafPages[p - 1].l) {
    const s = L.t === 's' ? L.s : L.t === 'a' ? Number(String(L.k.find((t) => t[0])?.[0] ?? '0').split(':')[0]) : 0;
    if (s && !out.includes(s)) out.push(s);
  }
  return out;
};
