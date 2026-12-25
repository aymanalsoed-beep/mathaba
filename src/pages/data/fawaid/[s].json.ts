// فوائد السورة لصفحة «الفوائد»: /data/fawaid/2.json، وفوائد علوم القرآن العامة: /data/fawaid/ulum.json
// المصادر: data/fawaid/{jazairi,uthaymin,ulum.json} (scripts/fawaid/)، وقواعد السعدي (sites/afnan/content/qawaid/qawaid.json).
// { ay: {الآية: نصها}, f: [ {i معرّف، k المصدر، f من، to إلى، n رقمها، h عنوان، t نص، c العزو، u الموضع} ] }
import fs from 'node:fs';
import path from 'node:path';
import { surahs, ayahText, ar, url } from '../../../../packages/mushaf/lib/data';

type F = { i: string; k: string; f?: number; to?: number; n?: number; h?: string; t: string; more?: 1; c: string; u: string };
type Group = { from: number; to: number; items: { n: number; paras: { t: string; p?: string; pg?: number }[] }[] };
const read = (f: string) => { const p = path.resolve(process.cwd(), f); return fs.existsSync(p) ? JSON.parse(fs.readFileSync(p, 'utf8')) : null; };
const home = url.home();
const text = (x: { paras: { t: string }[] }) => x.paras.map((p) => p.t.replace(/\[\[\d+\]\]/g, '')).join('\n');

const rules: any[] = read('sites/afnan/content/qawaid/qawaid.json') ?? [];
const books = read('sites/afnan/content/books.json') ?? {};
const by = (b: any) => `${b.title}، ${b.author} (ت ${ar(b.death)}هـ)`;

function ofSurah(s: number) {
  const out: F[] = [];
  const uth = read(`data/fawaid/uthaymin/${s}.json`), jz = read(`data/fawaid/jazairi/${s}.json`);
  const seen: Record<number, number> = {}; // للآية قسمان أحيانًا، فيستمر العدّ لئلا يتكرر المعرّف
  (uth?.groups as Group[] | undefined)?.forEach((g) => g.items.forEach((x) => out.push({
    i: `u${s}-${g.from}-${(seen[g.from] = (seen[g.from] ?? -1) + 1)}`, k: 'uthaymin', f: g.from, to: g.to, ...(x.n ? { n: x.n } : {}), t: text(x),
    c: `${uth.source.book}، ${uth.source.by} (ت ${ar(uth.source.death)}هـ)، ${ar(x.paras[0].p!)}`, u: `https://app.turath.io/book/${uth.source.turath}?page=${x.paras[0].pg}`,
  })));
  (jz?.groups as Group[] | undefined)?.forEach((g) => g.items.forEach((x, j) => out.push({
    i: `j${s}-${g.from}-${j}`, k: 'jazairi', f: g.from, to: g.to, n: x.n, t: text(x),
    c: `${jz.source.book}، ${jz.source.by} (ت ${ar(jz.source.death)}هـ)، عند الآية ${ar(g.from)}`, u: `${home}فسر/آية/${s}/${g.from}/?t=kutub&k=abu-bakr-jabir-al-jazairi`,
  })));
  // ما ذكره السعدي عن الآية في قاعدة من قواعده
  for (const r of rules) r.paras.forEach((p: any, j: number) => {
    const as = [...new Set((p.refs ?? []).filter((x: string) => x.startsWith(`${s}:`)).map((x: string) => Number(x.split(':')[1])))] as number[];
    if (as.length) out.push({ i: `q${r.n}-${j}-${s}`, k: 'qaida', f: as[0], to: as[0], h: r.title, t: p.t, c: `${by(books['saadi-hisan'])}، ${ar(p.p)}`, u: `${home}أفنان/علم/qaida/#${r.id}` });
  });
  const order = ['uthaymin', 'jazairi', 'qaida'];
  out.sort((a, b) => a.f! - b.f! || a.to! - b.to! || order.indexOf(a.k) - order.indexOf(b.k));
  const ay: Record<number, string> = {};
  for (const x of out) ay[x.f!] ??= ayahText.get(`${s}:${x.f}`) ?? '';
  return { ay, f: out };
}
function ulum() {
  const l: any[] = read('data/fawaid/ulum.json') ?? [];
  return { ay: {}, f: l.filter((x) => books[x.book]).map((x): F => ({
    i: x.id, k: 'ulum', h: x.topic.replace(/^تابع /, '').replace(/^النوع [^:]*:\s*/, ''), t: x.t, ...(x.more ? { more: 1 } : {}),
    c: `${by(books[x.book])}، ج${ar(x.v)} ص${ar(x.p)}`, u: `${home}أفنان/كتاب/${x.book}/#ج${x.v}/ص${x.p}`,
  })) };
}
export function getStaticPaths() { return [...surahs.map((s) => String(s.n)), 'ulum'].map((s) => ({ params: { s } })); }
export function GET({ params }: { params: { s: string } }) {
  return new Response(JSON.stringify(params.s === 'ulum' ? ulum() : ofSurah(Number(params.s))), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
