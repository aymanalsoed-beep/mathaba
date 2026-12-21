// «موسوعة التفسير البلاغي» (مجمع القرآن الكريم بالشارقة): مقاطعها وأبوابها لكل آية.
// المصدر في مثابة: data/balagha/hqsa/<سورة>.json (يولّده scripts/balagha/hqsa_extract.py).
import fs from 'node:fs';
import path from 'node:path';

export type HqsaItem = { h?: string; sum?: string; p: string[] };
export type HqsaSection = { k: 'munasaba' | 'mufradat' | 'ijmali' | 'idah' | 'furuq' | 'tarif'; t: string; items: HqsaItem[] };
export type HqsaGroup = { from: number; to: number; sections: HqsaSection[]; notes: string[] };
type HqsaFile = { source: { book: string; by: string; link: string; khizana: number }; status: string; surah: number; groups: HqsaGroup[] };

const DIR = path.resolve(process.cwd(), '../../data/balagha/hqsa');
const cache = new Map<number, HqsaFile | null>();
function file(s: number): HqsaFile | null {
  if (!cache.has(s)) {
    const f = path.join(DIR, `${s}.json`);
    cache.set(s, fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : null);
  }
  return cache.get(s)!;
}
/** المقطع الذي يشمل الآية. */
export function hqsaFor(s: number, a: number): { group: HqsaGroup; source: HqsaFile['source'] } | null {
  const f = file(s);
  const g = f?.groups.find((x) => a >= x.from && a <= x.to);
  return f && g ? { group: g, source: f.source } : null;
}
export const hqsaOrder: [HqsaSection['k'], string][] = [
  ['ijmali', 'المعنى الإجمالي'], ['idah', 'الإيضاح اللغوي والبلاغي'], ['mufradat', 'شرح المفردات'],
  ['furuq', 'الفروق المعجمية'], ['munasaba', 'المناسبة'], ['tarif', 'التعريف العام بالسورة'],
];
const esc = (t: string) => t.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
/** نص الموسوعة إلى HTML: ﴿…﴾ بخط المصحف، و[[n]] رقم حاشية. */
export const hqsaHtml = (t: string) => esc(t)
  .replace(/﴿[^﴾]*﴾/g, (m) => `<span class="hq-ayah">${m}</span>`)
  .replace(/\[\[(\d+)\]\]/g, (_, n) => `<sup class="hq-fn">${Number(n).toLocaleString('ar-EG')}</sup>`)
  .replace(/\n/g, '<br>');
/** أرقام الحواشي الواردة في نصوص. */
export const hqsaNotesIn = (texts: string[]) =>
  [...new Set(texts.flatMap((t) => [...t.matchAll(/\[\[(\d+)\]\]/g)].map((m) => Number(m[1]))))].sort((a, b) => a - b);

// النكت المربوطة بكلمة (data/balagha/links/<سورة>.json، يولّده scripts/balagha/link_words.py)
const LINKS = path.resolve(process.cwd(), '../../data/balagha/links');
const linkCache = new Map<number, Record<string, number[][]>>();
export type HqsaWordNote = { item: HqsaItem; from: number; to: number; anchor: string; notes: string[] };
export function hqsaForWord(id: string): HqsaWordNote[] {
  const s = Number(id.split(':')[0]);
  if (!linkCache.has(s)) {
    const f = path.join(LINKS, `${s}.json`);
    linkCache.set(s, fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')).w : {});
  }
  const f = file(s);
  return (linkCache.get(s)![id] ?? []).flatMap(([gi, si, ii]) => {
    const g = f?.groups[gi], item = g?.sections[si]?.items[ii];
    return g && item ? [{ item, from: g.from, to: g.to, anchor: `hq-${si}-${ii}`, notes: g.notes }] : [];
  });
}

// موضع السورة في مجلدات المطبوع، من جدول الموسوعة (data/balagha/volumes.tsv): الجزء ونطاق صفحات الآية
const VOLS = path.resolve(process.cwd(), '../../data/balagha/volumes.tsv');
let vols: number[][] | null = null;
export function hqsaVolume(s: number, a: number): { vol: number; from: number; to: number; a1: number; a2: number } | null {
  vols ??= fs.existsSync(VOLS) ? fs.readFileSync(VOLS, 'utf8').split('\n').filter((l) => l && !l.startsWith('#')).map((l) => l.split('\t').map(Number)) : [];
  const r = vols.find((x) => x[0] === s && x[4] <= a && a <= x[5]);
  return r ? { vol: r[1], from: r[2], to: r[3], a1: r[4], a2: r[5] } : null;
}
