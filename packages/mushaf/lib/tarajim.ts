// تراجم أعلام القرآن: data/tarajim/<معرّف العلم>.json، والمعرّف من سجل الأعلام data/core/persons.json.
// كل فقرة معها مواضعها في كتب التراجم، والرابط إلى صفحتها في الشاملة.
export type Cite = [src: string, loc: string, page: number];
export type Source = { title: string; edition?: string; author: string; death: number; shamela: number; where: string; link_note?: string };
export type Tarjama = {
  id: string; slug: string; name: string; full_name: string; born?: string; died?: string; death?: number | null;
  // أعلام القرآن: quran لمن ورد في القرآن (نبي أو مبهم أو غيرهما)، وmakan للمواضع. ayat: مواضع ذكره «سورة:آية».
  kind?: 'quran' | 'makan'; ayat?: string[];
  roles: string[]; status: 'draft' | 'review' | 'published';
  // الأصل: مفتاح الكتاب الذي تُبنى عليه الترجمة (غاية النهاية للقراء). فقرة أول مواضعها من الأصل تُعرض نصًّا أصليًّا،
  // وغيرها يُعرض «زيادة» من كتب التراجم الأخرى.
  base?: string;
  sources: Record<string, Source>;
  sections: { h: string; p: { t: string; c: Cite[] }[] }[];
  // مواضع الخلاف بين المترجمين: لكل مسألة (الكنية، الولاء، سنة الوفاة…) أقوالها، ومع كل قول من قاله.
  khilaf?: { h: string; rows: { q: string; n?: string; c: Cite[] }[] }[];
};
export const fromBase = (t: Tarjama, x: { c: Cite[] }) => !!t.base && x.c[0]?.[0] === t.base;
/** المصادر: الأصل أولًا، ثم البقية بترتيب وفاة مؤلفيها. */
export const orderedSources = (t: Tarjama) =>
  Object.entries(t.sources).sort(([a, x], [b, y]) => (a === t.base ? -1 : b === t.base ? 1 : x.death - y.death));

const files = import.meta.glob<Tarjama>('../../../data/tarajim/*.json', { eager: true, import: 'default' });
export const tarajim: Tarjama[] = Object.values(files).sort((a, b) => (a.death ?? -1) - (b.death ?? -1));

// تراجم مسبوكة لرجال من «غاية النهاية» ليسوا في سجل الأعلام: data/tarajim/ghaya/<رقم الترجمة>.json
const ghayaFiles = import.meta.glob<Tarjama>('../../../data/tarajim/ghaya/*.json', { eager: true, import: 'default' });
export const masbuka = new Map(Object.entries(ghayaFiles).map(([f, t]) => [f.match(/([^/]+)\.json$/)![1], t]));

export const shamela = (s: Source, page: number) => `https://shamela.ws/book/${s.shamela}/${page}`;
// «ج14/ص267» ← «١٤/٢٦٧»
export const loc = (l: string) => l.replace(/ج(\d+)\/ص(\d+)/, '$1/$2').replace(/ص(\d+)/, 'ص$1').replace(/\d/g, (d) => '٠١٢٣٤٥٦٧٨٩'[+d]);
/** فقرات الزيادة في قسم: مجموعة بالكتاب (بأول مواضعها)، مرتبة بوفاة مؤلفيها. */
export function additions(t: Tarjama, ps: { t: string; c: Cite[] }[]) {
  const m = new Map<string, { t: string; c: Cite[] }[]>();
  for (const x of ps) if (!fromBase(t, x)) { const k = x.c[0][0]; m.set(k, [...(m.get(k) ?? []), x]); }
  return [...m.entries()].sort(([a], [b]) => t.sources[a].death - t.sources[b].death);
}
/** «لابن الجزري»، «للذهبي» */
export const li = (name: string) => (name.startsWith('ال') ? `لل${name.slice(2)}` : `ل${name}`);
