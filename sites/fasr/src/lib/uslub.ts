// «الأسلوب»: ما في «دراسات لأسلوب القرآن الكريم» لعضيمة عن الآية والكلمة.
// المصدر في مثابة: data/uslub/adhima.json (يولّده scripts/uslub/extract.py، ويطابق كل إحالة بالمصحف).
import fs from 'node:fs';
import path from 'node:path';

export type UslubEntry = {
  c: number; h: number; r: string; p: number; k: 'item' | 'list' | 'cite';
  w?: string[]; l?: string; q?: string; n?: string[]; fix?: string;
};
type Src = { book: string; author: string; death: number; link: string };
const F = path.resolve(process.cwd(), '../../data/uslub/adhima.json');
const D: { source: Src; chapters: { title: string; sec: string; pid: number }[]; heads: string[];
  pages: Record<string, [string, number]>; entries: UslubEntry[] } | null =
  fs.existsSync(F) ? JSON.parse(fs.readFileSync(F, 'utf8')) : null;

export const uslubSource = D?.source ?? null;
export const uslubByAyah = new Map<string, UslubEntry[]>();
for (const e of D?.entries ?? []) {
  if (!uslubByAyah.has(e.r)) uslubByAyah.set(e.r, []);
  uslubByAyah.get(e.r)!.push(e);
}
export const uslubChapter = (e: UslubEntry) => D!.chapters[e.c];
export const uslubHead = (e: UslubEntry) => [D!.heads[e.h], e.l].filter(Boolean).join(' › ');
export const uslubPage = (e: UslubEntry) => ({ href: `${D!.source.link}${e.p}`, vol: D!.pages[e.p]?.[0], page: D!.pages[e.p]?.[1] });
// مجموعة على أبواب الكتاب، بترتيبها فيه
export function uslubGroups(list: UslubEntry[]) {
  const by = new Map<number, UslubEntry[]>();
  for (const e of list) {
    if (!by.has(e.c)) by.set(e.c, []);
    by.get(e.c)!.push(e);
  }
  return [...by].sort((a, b) => a[0] - b[0]).map(([c, es]) => ({ c, chapter: D!.chapters[c], entries: es }));
}

// صفحات الأبواب: /فسر/أسلوب/ و/فسر/أسلوب/<رقم الباب>/
export const uslubChapters = (D?.chapters ?? []).map((c, i) => ({ ...c, i }));
export const uslubByChapter = new Map<number, UslubEntry[]>();
for (const e of D?.entries ?? []) {
  if (!uslubByChapter.has(e.c)) uslubByChapter.set(e.c, []);
  uslubByChapter.get(e.c)!.push(e);
}
export const uslubHeadOnly = (e: UslubEntry) => D!.heads[e.h];
export const uslubBookPage = (pid: number) => ({ href: `${D!.source.link}${pid}`, vol: D!.pages[pid]?.[0], page: D!.pages[pid]?.[1] });
