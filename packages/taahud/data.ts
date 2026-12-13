// تعاهد: بيانات القرآن وقت البناء، من المصحف الواحد (packages/mushaf). كل وجه في مصحف المدينة ينتهي بآخر آية.
import { mushafPages, ayahText } from '../mushaf/lib/data';

type Ayah = { s: number; a: number; from: number; to: number }; // السطر الأول والأخير من سطور الوجه

function pageAyat(p: number): { ayat: Ayah[]; lines: number } {
  const pg = mushafPages[p - 1];
  const ayat: Ayah[] = [];
  let cur: Ayah | null = null;
  pg.l.forEach((ln, i) => {
    if (ln.t !== 'a') return;
    for (const tk of ln.k) {
      if (tk[0] === 0) { if (cur) { cur.to = i; ayat.push(cur); cur = null; } continue; }
      if (!cur) { const [s, a] = (tk[0] as string).split(':').map(Number); cur = { s, a, from: i, to: i }; }
    }
  });
  return { ayat, lines: pg.l.length };
}

// الوحدات بترتيب المصحف: [الصفحة، النصف، سورة أول آية، أولها، سورة آخر آية، آخرها]
// نصف الوجه بوسط الآية: ما وقع وسطه في النصف الأعلى من السطور فهو للنصف الأول. وإن خلا نصف عُدّ الوجه وحدة واحدة (النصف 0).
export function quranUnits(): number[][] {
  const U: number[][] = [];
  for (const { p } of mushafPages) {
    const { ayat, lines } = pageAyat(p);
    const h1 = ayat.filter((x) => (x.from + x.to) / 2 < lines / 2), h2 = ayat.slice(h1.length);
    const unit = (h: number, l: Ayah[]) => U.push([p, h, l[0].s, l[0].a, l[l.length - 1].s, l[l.length - 1].a]);
    if (h1.length && h2.length) { unit(1, h1); unit(2, h2); } else unit(0, ayat);
  }
  return U;
}

// نص آيات الوجه: [[سورة، آية، النص]]
export const pageText = (p: number) => pageAyat(p).ayat.map((x) => [x.s, x.a, ayahText.get(`${x.s}:${x.a}`) ?? '']);
