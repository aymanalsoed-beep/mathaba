// إعراب كل كلمة وحدها من «التفصيل» لسورة، تقرؤه صفحة الكلمة المعروضة في المتصفح (404.astro) للكلمات التي لا صفحة ثابتة لها.
// { a: { "<آية>": { t: [فقرات بلا تكرار], w: { "<رقم الكلمة>": [أرقام فقراتها] } } } }
import { surahs, ayat, tafseelSplit, workVisible } from '../../../lib/data';
export function getStaticPaths() {
  return surahs.map((s) => ({ params: { n: String(s.n) } }));
}
export function GET({ params }: { params: { n: string } }) {
  const n = Number(params.n);
  const out: Record<string, { t: string[]; w: Record<string, number[]> }> = {};
  if (workVisible('tafseel')) for (const a of ayat.filter((x) => x.s === n)) {
    const sp = tafseelSplit(a.id);
    if (!sp) continue;
    const t: string[] = [], w: Record<string, number[]> = {};
    for (const [id, segs] of sp) {
      w[id.split(':')[2]] = segs.map((g) => {
        const x = (g.head ? `## ${g.head}\n` : '') + g.text;
        let i = t.indexOf(x); if (i < 0) { i = t.length; t.push(x); }
        return i;
      });
    }
    out[a.a] = { t, w };
  }
  return new Response(JSON.stringify({ a: out }), { headers: { 'Content-Type': 'application/json' } });
}
