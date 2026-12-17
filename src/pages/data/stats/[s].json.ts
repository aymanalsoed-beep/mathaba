// إحصاءات السورة وكلماتها، تقرؤها لوحة المصحف (تبويبا «إحصاءات» في الكلمة وفي علوم السورة): /data/stats/27.json
// تُحسب كلها وقت البناء من نص المصحف وكلماته في فسر (sites/fasr/src/data/quran.json) ومن أعداد الآي في مرقوم
// (sites/marqum/web/data). لا مصدر خارجيًّا ولا حكم مجتهَد فيه؛ منهج العدّ مكتوب في STATS_METHOD أدناه.
// { n, sum: {...}, count: {...}, w: { "27:1:1": [تكرار الصيغة، سورها، آياتها، ترتيب الموضع، تكرار الجذر، سوره، آياته، ترتيب الجذر] } }
import fs from 'node:fs';
import path from 'node:path';

const ROOT = process.cwd();
type W = { t: string; plain?: string; root?: string };
const Q = JSON.parse(fs.readFileSync(path.join(ROOT, 'sites/fasr/src/data/quran.json'), 'utf8')) as {
  surahs: { n: number; name: string; type?: string; ayat: number }[];
  ayat: Record<string, { s: number; a: number; words: string[] }>;
  words: Record<string, W>;
};

// صيغة الكلمة للعدّ: بحروفها وحركاتها كما في المصحف، دون علامات الوقف والرموز المضافة
const form = (t: string) => t.replace(/[\u06D6-\u06DC\u06DD\u06DE\u06E9\u06EA-\u06ED]/g, '').trim();
// حروف الكلمة للعدّ: من رسمها الإملائي في فسر (plain)، وتُردّ صور الهمزة والألف إلى حروفها
const LETTERS = 'ابتثجحخدذرزسشصضطظعغفقكلمنهوي';
const letters = (p: string) => p.replace(/[أإآٱ]/g, 'ا').replace(/ى/g, 'ي').replace(/ة/g, 'ه').replace(/ؤ/g, 'و').replace(/ئ/g, 'ي').replace(/[^ابتثجحخدذرزسشصضطظعغفقكلمنهوي]/g, '');
const HARAKAT: [string, RegExp][] = [
  ['الفتحة', /\u064E/g], ['الضمة', /\u064F/g], ['الكسرة', /\u0650/g], ['السكون', /[\u0652\u06E1]/g], ['الشدة', /\u0651/g],
  ['تنوين الفتح', /[\u064B\u08F0]/g], ['تنوين الضم', /[\u064C\u08F1]/g], ['تنوين الكسر', /[\u064D\u08F2]/g],
];
// السور المفتتحة بحروف مقطعة (تسع وعشرون سورة)
const MUQATTAAT = new Set([2, 3, 7, 10, 11, 12, 13, 14, 15, 19, 20, 26, 27, 28, 29, 30, 31, 32, 36, 38, 40, 41, 42, 43, 44, 45, 46, 50, 68]);

// ---------- فهارس المصحف كله (تُبنى مرة واحدة) ----------
const keys = Object.keys(Q.words);
type Agg = { n: number; s: Set<number>; a: Set<string>; list: string[] };
const byForm = new Map<string, Agg>(), byRoot = new Map<string, Agg>();
const add = (m: Map<string, Agg>, k: string, key: string) => {
  let g = m.get(k); if (!g) m.set(k, (g = { n: 0, s: new Set(), a: new Set(), list: [] }));
  const [s, a] = key.split(':'); g.n++; g.s.add(+s); g.a.add(`${s}:${a}`); g.list.push(key);
};
for (const k of keys) {
  const w = Q.words[k];
  add(byForm, form(w.t), k);
  if (w.root) add(byRoot, w.root, k);
}
const rootRank = new Map([...byRoot].sort((x, y) => y[1].n - x[1].n).map(([r], i) => [r, i + 1]));

// ---------- عدّ الآي في مرقوم: أعداد السورة في المصاحف الستة، ومواضع الخلاف في رؤوس الآي ----------
const MQ = path.join(ROOT, 'sites/marqum/web/data');
const meta = fs.existsSync(path.join(MQ, 'meta.json')) ? JSON.parse(fs.readFileSync(path.join(MQ, 'meta.json'), 'utf8')) : null;
type Diff = { k: string; t: string; yes: string[]; no: string[] };
const diffs = new Map<number, Diff[]>();
if (meta && fs.existsSync(path.join(MQ, 'v2'))) {
  const sys = meta.count_systems as { id: number; name: string }[];
  const KI = sys.findIndex((c) => c.id === 6);
  const n: Record<string, number> = {};
  for (let p = 1; p <= 604; p++) {
    const f = path.join(MQ, 'v2', `${p}.json`);
    if (!fs.existsSync(f)) continue;
    for (const L of JSON.parse(fs.readFileSync(f, 'utf8')).l) for (const w of L.k || []) {
      if (!w.s || !w.h || !w.a || w.a[KI] == null) continue;
      const a = `${w.s}:${w.a[KI]}`; n[a] = (n[a] || 0) + 1;
      const e = w.e || {};
      const yes = sys.filter((c) => e[c.id] != null).map((c) => c.name);
      if (yes.length && yes.length < sys.length) {
        const list = diffs.get(w.s) ?? []; diffs.set(w.s, list);
        list.push({ k: `${a}:${n[a]}`, t: w.h, yes, no: sys.filter((c) => e[c.id] == null).map((c) => c.name) });
      }
    }
  }
}

export function getStaticPaths() {
  return Q.surahs.map((s) => ({ params: { s: String(s.n) } }));
}

export function GET({ params }: { params: { s: string } }) {
  const n = Number(params.s);
  const S = Q.surahs.find((x) => x.n === n)!;
  const ayat = Object.values(Q.ayat).filter((x) => x.s === n).sort((x, y) => x.a - y.a);
  const w: Record<string, number[]> = {};
  let nWords = 0, nLetters = 0, nHarakat = 0, longest = '', longestLen = 0;
  const formN = new Map<string, number>(), letterN = new Map<string, number>(), harakaN = new Map<string, number>();
  const letterAyat = new Map<string, number>(), harakaAyat = new Map<string, number>();
  const ayahTexts = new Map<string, number>();
  for (const ay of ayat) {
    const seenL = new Set<string>(), seenH = new Set<string>();
    ayahTexts.set(ay.words.map((k) => form(Q.words[k].t)).join(' '), (ayahTexts.get(ay.words.map((k) => form(Q.words[k].t)).join(' ')) || 0) + 1);
    for (const k of ay.words) {
      const x = Q.words[k], f = form(x.t), F = byForm.get(f)!, R = x.root ? byRoot.get(x.root) : undefined;
      w[k] = [F.n, F.s.size, F.a.size, F.list.indexOf(k) + 1, ...(R ? [R.n, R.s.size, R.a.size, rootRank.get(x.root!)!] : [])];
      nWords++; formN.set(f, (formN.get(f) || 0) + 1);
      const ls = letters(x.plain || '');
      nLetters += ls.length;
      if (ls.length > longestLen) { longestLen = ls.length; longest = x.t; }
      for (const c of ls) { letterN.set(c, (letterN.get(c) || 0) + 1); seenL.add(c); }
      for (const [name, re] of HARAKAT) { const m = x.t.match(re)?.length || 0; if (m) { nHarakat += m; harakaN.set(name, (harakaN.get(name) || 0) + m); seenH.add(name); } }
    }
    seenL.forEach((c) => letterAyat.set(c, (letterAyat.get(c) || 0) + 1));
    seenH.forEach((h) => harakaAyat.set(h, (harakaAyat.get(h) || 0) + 1));
  }
  const top = (m: Map<string, number>) => [...m].sort((x, y) => y[1] - x[1])[0];
  const repeated = [...ayahTexts].filter(([, c]) => c > 1).length;
  const sum = {
    name: S.name, type: S.type ?? '', ayat: ayat.length, unique: ayahTexts.size, repeated,
    muqattaat: MUQATTAAT.has(n),
    words: nWords, longest, top: top(formN),
    letters: nLetters, topLetter: top(letterN),
    missing: [...LETTERS].filter((c) => !letterN.has(c)),
    everyAyah: [...LETTERS].filter((c) => letterAyat.get(c) === ayat.length),
    harakat: nHarakat, harakaN: Object.fromEntries(harakaN),
    harakaMissing: HARAKAT.map(([h]) => h).filter((h) => !harakaN.has(h)),
    harakaEvery: HARAKAT.map(([h]) => h).filter((h) => harakaAyat.get(h) === ayat.length),
  };
  const ms = meta?.surahs?.find((x: any) => x.n === n);
  const count = ms ? {
    systems: (meta.count_systems as { id: number; name: string }[]).map((c) => [c.name, ms.ayat[c.id]]),
    diffs: diffs.get(n) ?? [],
  } : null;
  return new Response(JSON.stringify({ n, sum, count, w }), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
