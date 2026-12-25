// «الفوائد»: ما استنبطه الشيخ ابن عثيمين من الآية تحت عنوان «من فوائد الآية» في تفسيره المطبوع،
// و«هداية الآيات» من «أيسر التفاسير» لأبي بكر الجزائري (بنصها في النسخة الرقمية، فلا صفحة لها).
// المصدر في مثابة: data/fawaid/{uthaymin,jazairi}/<سورة>.json (يولّدهما scripts/fawaid/).
import fs from 'node:fs';
import path from 'node:path';

export type FaidaPara = { t: string; p?: string; pg?: number };
/** to: آخر رقم إن جمع المؤلف أكثر من فائدة («الفائدتان الأولى والثانية»). */
export type Faida = { n: number; to?: number; paras: FaidaPara[] };
export type FawaidGroup = { from: number; to: number; items: Faida[] };
type FawaidFile = { source: { book: string; by: string; death: number; edition?: string; turath?: number }; status: string; surah: number; groups: FawaidGroup[] };

const DIR = path.resolve(process.cwd(), '../../data/fawaid');
/** مصادر الفوائد بترتيب عرضها: [المجلد، الاسم]. */
const SOURCES = [['uthaymin', 'ابن عثيمين'], ['jazairi', 'الجزائري']] as const;
const cache = new Map<string, FawaidFile | null>();
/** أقسام الفوائد التي تشمل الآية (قد يكون للآية قسمان، أو يشملها قسم مع جارتها). */
export function fawaidFor(s: number, a: number): { key: string; name: string; groups: FawaidGroup[]; source: FawaidFile['source'] }[] {
  return SOURCES.flatMap(([key, name]) => {
    const f = path.join(DIR, key, `${s}.json`);
    if (!cache.has(f)) cache.set(f, fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : null);
    const d = cache.get(f), groups = d?.groups.filter((g) => a >= g.from && a <= g.to) ?? [];
    return d && groups.length ? [{ key, name, groups, source: d.source }] : [];
  });
}

const LONG = 420, CUT = 240;
/** أول الفائدة الطويلة، مقطوعًا عند نهاية كلمة وخارج الآية المنقولة؛ وnull للقصيرة. */
export function faidaLead(f: Faida): string | null {
  const t = f.paras[0].t;
  if (f.paras.length === 1 && t.length <= LONG) return null;
  if (t.length <= LONG) return t;
  let cut = t.lastIndexOf(' ', CUT);
  if (t.lastIndexOf('﴿', cut) > t.lastIndexOf('﴾', cut)) cut = t.indexOf('﴾', cut) + 1 || cut;
  return `${t.slice(0, cut).replace(/[،؛:\s]+$/, '')} …`;
}
export const faidaLink = (book: number, pg: number) => `https://app.turath.io/book/${book}?page=${pg}`;
