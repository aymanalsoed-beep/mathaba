// أسماء المترجمين في «غاية النهاية» للبحث: [المعرّف، صفحة العرض، الاسم، الوفاة]. تُطلب من /أعلام/غاية-النهاية/.
import { items, pageOf } from '../../../../packages/mushaf/lib/ghaya';
export const GET = () => new Response(JSON.stringify(items.filter((x) => x.k === 't').map((x) => [x.i, pageOf(x), x.h, x.d ?? 0])), { headers: { 'content-type': 'application/json' } });
