// الخريطة الموضوعية للقرآن: من «موسوعة التفسير الموضوعي للقرآن الكريم» (مركز تفسير، ط2).
// البيانات في src/data/mawdui.json، يبنيها scripts/mawdui/build.py.
import fs from 'node:fs';
import path from 'node:path';
import { url } from './data';

/** [سورة، من، إلى، في المتن 1/عارضة 0، رقم المبحث في secs أو -1] */
export type MwRef = [number, number, number, 0 | 1, number];
export type MwTopic = { id: number; title: string; vol: number; cat: string; related: number[]; secs: [number, string][]; refs: MwRef[] };
/** [رقم الموضوع، وزن المتن، وزن العارضة، مباحثه] */
export type MwHit = [number, number, number, number[]];

const D = JSON.parse(fs.readFileSync(path.join(process.cwd(), 'src/data/mawdui.json'), 'utf8')) as {
  source: { title: string; publisher: string; edition: string; url: string; khizana: number };
  status: string; topics: MwTopic[]; index: Record<string, MwHit[]>;
};
export const mwSource = D.source;
export const mwTopics = D.topics;
export const mwById = new Map(mwTopics.map((t) => [t.id, t]));
export const mwSlug = (t: MwTopic) => t.title.replace(/\s+/g, '-');
export const mwUrl = (t: MwTopic) => `${url.page('موضوع')}${mwSlug(t)}/`;
export const mwSiteUrl = (t: MwTopic) => `${D.source.url}/research/${t.id}`;

/** عنوان المبحث الأعلى الذي يندرج تحته المبحث i */
export const mwTopSec = (t: MwTopic, i: number) => { for (let j = i; j >= 0; j--) if (t.secs[j]?.[0] === 0) return t.secs[j][1]; return ''; };
const LEX = /مفهوم|الاستعمال القرآني|الألفاظ ذات الصلة|الالفاظ ذات الصلة/;
/** قوة صلة الآية بالموضوع: المتن أقوى من العارضة، وما ورد في مباحث المفهوم والألفاظ وحدها أمثلة لغوية فوزنه أخف */
export const mwScore = (h: MwHit) => {
  const t = mwById.get(h[0])!;
  let w = h[1] + 0.3 * h[2];
  if (h[3].length && h[3].every((i) => LEX.test(mwTopSec(t, i)))) w *= 0.4;
  return w;
};
export const mwOfAyah = (s: number, a: number) =>
  (D.index[`${s}:${a}`] ?? []).map((h) => ({ h, w: mwScore(h) })).sort((x, y) => y.w - x.w);

/** موضوعات السورة مرتبة بمجموع أوزان آياتها، مع عدد الآيات */
export const mwOfSurah = (s: number, ayat: number) => {
  const agg = new Map<number, { n: number; w: number }>();
  for (let a = 1; a <= ayat; a++) for (const { h, w } of mwOfAyah(s, a)) {
    if (!h[1]) continue;
    const x = agg.get(h[0]) ?? { n: 0, w: 0 }; x.n++; x.w += w; agg.set(h[0], x);
  }
  return [...agg].sort((x, y) => y[1].w - x[1].w).map(([id, v]) => ({ t: mwById.get(id)!, ...v }));
};

/** خريطة مختصرة لآيات السورة للعرض في المتصفح: آية → [[رقم، عنوان، مبحث، متن؟]…] */
export const mwSurahMap = (s: number, ayat: number, top = 8) => {
  const o: Record<number, [string, string, string, number][]> = {};
  for (let a = 1; a <= ayat; a++) {
    const L = mwOfAyah(s, a);
    if (L.length) o[a] = L.slice(0, top).map(({ h }) => { const t = mwById.get(h[0])!; return [t.title, mwUrl(t), h[3].length ? mwTopSec(t, h[3][0]) : '', h[1] ? 1 : 0]; });
  }
  return o;
};
export const mwCats = () => {
  const by = new Map<string, MwTopic[]>();
  for (const t of mwTopics) by.set(t.cat, [...(by.get(t.cat) ?? []), t]);
  return [...by].sort((a, b) => b[1].length - a[1].length);
};
export const mwAyatCount = (t: MwTopic) => new Set(t.refs.flatMap(([s, a, b]) => Array.from({ length: b - a + 1 }, (_, i) => `${s}:${a + i}`))).size;
