// رأس صفحة المصحف في مثابة وأقسامها: السورة ونزولها وعدد آياتها، والجزء والربع وموضع الصفحة من جزئها.
// لا يقرأ ملفات من مجلد التشغيل (بخلاف data.ts)، فتستعمله الأقسام من مجلداتها.
import surahs from '../data/surahs.json';
import quarters from '../data/quarters.json';

const AR = '٠١٢٣٤٥٦٧٨٩';
export const ar = (n: number | string) => String(n).replace(/\d/g, (d) => AR[+d]);
// اسم الربع كما في هامش المصحف: «الحزب ٣» أو «¼ الحزب ٣»، ومع أول الجزء رقمه
export const quarterLabel = (q: number) => {
  const h = Math.floor((q - 1) / 4) + 1, r = (q - 1) % 4;
  return (r ? ['', '¼', '½', '¾'][r] + ' ' : '') + `الحزب ${ar(h)}`;
};
// السور المدنية كما في عناوين مصحف المدينة، وما سواها مكي
export const madani = new Set([2, 3, 4, 5, 8, 9, 13, 22, 24, 33, 47, 48, 49, 55, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 76, 98, 99, 110]);

export function pageHead(p: number, s: number, juzStart: Record<number, number>, pageOfAyah: (s: number, a: number) => number) {
  const S = surahs[s - 1];
  let j = 1;
  for (let i = 1; i <= 30; i++) if (juzStart[i] <= p) j = i;
  let q = 1;
  for (let i = 0; i < quarters.length; i++) { const [qs, qa] = quarters[i].split(':').map(Number); if (pageOfAyah(qs, qa) <= p) q = i + 1; else break; }
  return { name: S.name, juz: j, surah: `${ar(s)} · ${madani.has(s) ? 'مدنية' : 'مكية'} · ${ar(S.ayat)} آية`, quarter: quarterLabel(q), pos: `ص ${ar(p - juzStart[j] + 1)} من ${ar((juzStart[j + 1] ?? 605) - juzStart[j])}` };
}
