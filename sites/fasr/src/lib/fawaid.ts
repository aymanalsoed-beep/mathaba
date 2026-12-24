// «الفوائد»: ما استنبطه الشيخ ابن عثيمين من الآية تحت عنوان «من فوائد الآية» في تفسيره المطبوع.
// المصدر في مثابة: data/fawaid/uthaymin/<سورة>.json (يولّده scripts/fawaid/uthaymin.py).
import fs from 'node:fs';
import path from 'node:path';

export type FaidaPara = { t: string; p: string; pg: number };
export type Faida = { n: number; paras: FaidaPara[] };
export type FawaidGroup = { from: number; to: number; items: Faida[] };
type FawaidFile = { source: { book: string; by: string; death: number; edition: string; turath: number }; status: string; surah: number; groups: FawaidGroup[] };

const DIR = path.resolve(process.cwd(), '../../data/fawaid/uthaymin');
const cache = new Map<number, FawaidFile | null>();
/** أقسام الفوائد التي تشمل الآية (قد يكون للآية قسمان، أو يشملها قسم مع جارتها). */
export function fawaidFor(s: number, a: number): { groups: FawaidGroup[]; source: FawaidFile['source'] } | null {
  if (!cache.has(s)) {
    const f = path.join(DIR, `${s}.json`);
    cache.set(s, fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : null);
  }
  const f = cache.get(s);
  const groups = f?.groups.filter((g) => a >= g.from && a <= g.to) ?? [];
  return f && groups.length ? { groups, source: f.source } : null;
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
