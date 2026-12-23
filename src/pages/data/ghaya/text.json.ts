// نصوص التراجم في «غاية النهاية» على ترتيب names.json، ومعها ترجمة الذهبي في «معرفة القراء الكبار»، ولا تُطلب إلا عند البحث في النص.
import { items, marifaOf } from '../../../../packages/mushaf/lib/ghaya';
const plain = (s: string) => s.replace(/\[\^\d+\]|"[^"\n]{1,14}" ?|[\u064B-\u0652\u0640]/g, '').replace(/\s+/g, ' ');
export const GET = () => new Response(JSON.stringify(items.filter((x) => x.k === 't').map((x) => [x.t, ...marifaOf(x).map((m) => `[الذهبي] ${m.t}`)].map(plain).join(' '))), { headers: { 'content-type': 'application/json' } });
