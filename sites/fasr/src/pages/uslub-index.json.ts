// فهرس البحث في الأساليب: كل باب وعنوان فرعي بمواضعه، يقرؤه /أسلوب/بحث/ في المتصفح.
// { s: [أسماء السور], g: [[رقم الباب، عنوان الباب، العنوان الفرعي، "س:آ س:آ …"]] }
import { uslubChapters, uslubByChapter, uslubHeadOnly } from '../lib/uslub';
import { surahs } from '../lib/data';
export function GET() {
  const g: [number, string, string, string][] = [];
  for (const c of uslubChapters) {
    const by = new Map<string, Set<string>>();
    for (const e of uslubByChapter.get(c.i) ?? []) {
      const h = [uslubHeadOnly(e), e.l].filter(Boolean).join(' › ');
      if (!by.has(h)) by.set(h, new Set());
      by.get(h)!.add(e.r);
    }
    for (const [h, rs] of by) g.push([c.i, c.title, h, [...rs].join(' ')]);
  }
  return new Response(JSON.stringify({ s: surahs.map((x) => x.name), g }), { headers: { 'Content-Type': 'application/json' } });
}
