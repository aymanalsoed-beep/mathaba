// تبويب «الأسلوب» في لوحة الكلمة: ما في آيات الصفحة من «دراسات لأسلوب القرآن الكريم» لعضيمة: /data/uslub/302.json
// المصدر data/uslub/adhima.json (يولّده scripts/uslub/extract.py من صفحات الكتاب في تراث، ويطابق كل إحالة بالمصحف).
// ملف لكل صفحة مصحف، لأن مادة السورة الطويلة كبيرة.
// { src, c: {رقم الباب: {title, sec, pid, tool}}, h: {رقم: عنوان فرعي}, pg: {page_id: [جزء، صفحة]}, e: [ {c,h,r,p,k,w,l,q,n,fix} ] }
import fs from 'node:fs';
import path from 'node:path';
import { mushafPages, wordPage } from '../../../../packages/mushaf/lib/data';

type E = { c: number; h: number; r: string; p: number; w?: string[] };
const F = path.resolve(process.cwd(), 'data/uslub/adhima.json');
const D = fs.existsSync(F) ? JSON.parse(fs.readFileSync(F, 'utf8')) : null;
// الآية في كل صفحة تقع فيها كلمة منها
const byPage = new Map<number, E[]>();
if (D) {
  const memo = new Map<string, Set<number>>();
  const pagesOf = (r: string) => {
    const out = new Set<number>();
    for (let w = 1; ; w++) { const p = wordPage[`${r}:${w}`]; if (!p) break; out.add(p); }
    return out;
  };
  for (const e of D.entries as E[]) {
    if (!memo.has(e.r)) memo.set(e.r, pagesOf(e.r));
    for (const p of memo.get(e.r)!) {
      if (!byPage.has(p)) byPage.set(p, []);
      byPage.get(p)!.push(e);
    }
  }
}

export function getStaticPaths() {
  return mushafPages.map((x) => ({ params: { p: String(x.p) } }));
}
export function GET({ params }: { params: { p: string } }) {
  const es = byPage.get(+params.p) ?? [];
  const pick = (arr: unknown[], ids: number[]) => Object.fromEntries([...new Set(ids)].map((i) => [i, arr[i]]));
  const out = D ? {
    src: { ...D.source, status: D.status },
    c: pick(D.chapters, es.map((e) => e.c)),
    h: pick(D.heads, es.map((e) => e.h)),
    pg: Object.fromEntries([...new Set(es.map((e) => e.p))].map((i) => [i, D.pages[i]])),
    e: es,
  } : { e: [] };
  return new Response(JSON.stringify(out), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
