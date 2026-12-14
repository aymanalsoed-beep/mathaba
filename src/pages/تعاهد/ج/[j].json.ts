// تعاهد: نص آيات الأوجه لعدّاد التكرار، ملف لكل جزء (لا لكل وجه، حفظًا لعدد الملفات): /تعاهد/ج/30.json
// {الوجه: [[سورة، آية، النص]]}
import { mushafPages, juzOfPage } from '../../../../packages/mushaf/lib/data';
import { pageText } from '../../../../packages/taahud/data';

export function getStaticPaths() {
  return Array.from({ length: 30 }, (_, i) => ({ params: { j: String(i + 1) } }));
}
export function GET({ params }: { params: { j: string } }) {
  const j = Number(params.j), out: Record<number, unknown> = {};
  for (const { p } of mushafPages) if (juzOfPage(p) === j) out[p] = pageText(p);
  return new Response(JSON.stringify(out), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
