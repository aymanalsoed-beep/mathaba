// تراجم أعلام القرآن: data/tarajim/<معرّف العلم>.json، والمعرّف من سجل الأعلام data/core/persons.json.
// كل فقرة معها مواضعها في كتب التراجم، والرابط إلى صفحتها في الشاملة.
export type Cite = [src: string, loc: string, page: number];
export type Source = { title: string; edition?: string; author: string; death: number; shamela: number; where: string; link_note?: string };
export type Tarjama = {
  id: string; slug: string; name: string; full_name: string; born: string; died: string; death: number;
  roles: string[]; status: 'draft' | 'review' | 'published';
  sources: Record<string, Source>;
  sections: { h: string; p: { t: string; c: Cite[] }[] }[];
};

const files = import.meta.glob<Tarjama>('../../../data/tarajim/*.json', { eager: true, import: 'default' });
export const tarajim: Tarjama[] = Object.values(files).sort((a, b) => a.death - b.death);

export const shamela = (s: Source, page: number) => `https://shamela.ws/book/${s.shamela}/${page}`;
// «ج14/ص267» ← «١٤/٢٦٧»
export const loc = (l: string) => l.replace(/ج(\d+)\/ص(\d+)/, '$1/$2').replace(/ص(\d+)/, 'ص$1').replace(/\d/g, (d) => '٠١٢٣٤٥٦٧٨٩'[+d]);
