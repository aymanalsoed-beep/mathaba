// زيادات كتب التراجم لصفحة من صفحات «غاية النهاية»: {معرّف الترجمة: [عرض الزيادة]}. تُطلب عند فتح الزيادات في الصفحة.
import { byPage, ziyadatOf, show } from '../../../../../packages/mushaf/lib/ziyadat';
import { items } from '../../../../../packages/mushaf/lib/ghaya';
const death = new Map(items.map((x) => [x.i, x.d]));
export const getStaticPaths = () => [...byPage.keys()].map((p) => ({ params: { p: String(p) } }));
export const GET = ({ params }: { params: { p: string } }) =>
  new Response(JSON.stringify(Object.fromEntries(Object.keys(byPage.get(+params.p)!).map((i) => [i, ziyadatOf(i).map((z) => show(z, death.get(i)))]))),
    { headers: { 'content-type': 'application/json' } });
