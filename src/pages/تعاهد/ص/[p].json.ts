// تعاهد: نص آيات كل وجه لعدّاد التكرار، يُجلب عند الحاجة: /تعاهد/ص/42.json
import { mushafPages } from '../../../../packages/mushaf/lib/data';
import { pageText } from '../../../../packages/taahud/data';

export function getStaticPaths() {
  return mushafPages.map((x) => ({ params: { p: String(x.p) } }));
}
export function GET({ params }: { params: { p: string } }) {
  return new Response(JSON.stringify(pageText(Number(params.p))), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
