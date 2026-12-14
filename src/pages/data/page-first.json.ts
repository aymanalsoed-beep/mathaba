// أول كلمة في كل صفحة من مصحف المدينة (سورة:آية:كلمة)، بترتيب الصفحات.
// به تعرف أقسامٌ لا تحمل كلماتُ مصحفها معرّفَها كاملًا (أفنان) رقمَ الكلمة في آيتها.
import { mushafPages } from '../../../packages/mushaf/lib/data';

export function GET() {
  const out = mushafPages.map((pg) => {
    for (const L of pg.l) if (L.t === 'a') for (const t of L.k) if (t[0]) return String(t[0]);
    return '';
  });
  return new Response(JSON.stringify(out), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
