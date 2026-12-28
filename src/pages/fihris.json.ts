// بيانات فهرس المصحف، يجلبها القارئ مرة واحدة: السور والأجزاء وأرباع الأحزاب بصفحاتها.
import { surahs, surahStart, juzStart, quarters, quarterLabel, madani, pageOfAyah, ayahText } from '../../packages/mushaf/lib/data';

const first = (k: string, n = 4) => (ayahText.get(k) ?? '').split(' ').slice(0, n).join(' ');

export function GET() {
  const data = {
    // [رقم، اسم، عدد الآيات، صفحة البداية، مدنية؟]
    // الاسم في surahs.json «ال عمران» بلا مدّ، وبيانات المصحف لا تُعدَّل، فيُصحَّح هنا لما يعرضه الفهرس والبطاقات
    s: surahs.map((x) => [x.n, x.name.replace(/^ال عمران$/, 'آل عمران'), x.ayat, surahStart[x.n], madani.has(x.n) ? 1 : 0]),
    // [الجزء، الصفحة، السورة، الآية، أوله]
    j: Array.from({ length: 30 }, (_, i) => { const k = quarters[i * 8]; const [s, a] = k.split(':').map(Number); return [i + 1, juzStart[i + 1], s, a, first(k)]; }),
    // [الربع، اسمه، الصفحة، السورة، الآية، أوله]
    // لكل سورة: [أول آية، صفحتها] عند كل صفحة جديدة، للانتقال إلى آية بعينها
    ap: surahs.map((x) => { const out: number[][] = []; let last = 0; for (let a = 1; a <= x.ayat; a++) { const pg = pageOfAyah(x.n, a); if (pg !== last) { out.push([a, pg]); last = pg; } } return out; }),
    q: quarters.map((k, i) => { const [s, a] = k.split(':').map(Number); return [i + 1, quarterLabel(i + 1), pageOfAyah(s, a), s, a, first(k)]; }),
  };
  return new Response(JSON.stringify(data), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
