// العلم في كتب علوم القرآن: تجميع العلوم، ومواضع كل علم في الكتب الجامعة، وكتبه المفردة، و«فوائد» المؤلفين فيه.
import fs from 'node:fs';
import path from 'node:path';
import { books, KINDS, kindEntries, entryBooks, type Kind } from './data';
import { libByKey, libUrl, locName } from './library';

/** مجموعات العلوم في صفحة «العلوم». كل علم في مجموعة واحدة (يُتحقق منه أدناه). */
export const GROUPS: { name: string; note: string; kinds: Kind[] }[] = [
  { name: 'النزول', note: 'متى نزلت الآية وأين ولماذا', kinds: ['sabab', 'makan', 'nuzul'] },
  { name: 'السور والآيات', note: 'أسماء السور وفضائلها ومقاصدها وترابطها', kinds: ['asma', 'fadl', 'maqsad', 'maqati', 'munasaba', 'fatiha'] },
  { name: 'الدلالة والأحكام', note: 'ما يُبنى عليه فهم المعنى والحكم', kinds: ['naskh', 'hukm', 'usul', 'wajh', 'qaida'] },
  { name: 'البيان والإعجاز', note: 'أساليب القرآن ووجوه إعجازه', kinds: ['ijaz', 'mathal', 'qasam', 'mutashabih'] },
  { name: 'رفع الإشكال', note: 'ما أُبهم أو أُشكل، وتفسير الآية بالآية', kinds: ['mushkil', 'mubham', 'link'] },
];
const grouped = GROUPS.flatMap((g) => g.kinds);
for (const k of Object.keys(KINDS) as Kind[]) if (grouped.filter((x) => x === k).length !== 1) throw new Error(`العلم «${k}» ليس في مجموعة واحدة (src/lib/ulum.ts)`);

/** مواضع العلم في الكتب الجامعة: [الكتاب، جزء مميز من عنوان الباب في فهرسه]. الصفحة تؤخذ من الفهرس نفسه. */
const LOCI: Partial<Record<Kind, [string, string][]>> = {
  sabab: [['burhan', 'معرفة أسباب النزول'], ['itqan', 'معرفة سبب النزول'], ['ziyada', 'علم أسباب النزول'], ['fawz', 'الفصل الثالث في أسباب النزول'], ['manahil', 'في أسباب النزول'], ['uthaymin-usul', 'نزول القرآن ابتدائي وسببي']],
  makan: [['funun', 'باب بيان السور المكية من المدنية'], ['burhan', 'معرفة المكي والمدني'], ['itqan', 'في معرفة المكي والمدني'], ['ziyada', 'علم المكي والمدني'], ['ziyada', 'علم الآيات المكية في السور المدنية'], ['manahil', 'في المكي والمدني من القرآن الكريم'], ['uthaymin-usul', 'المكي والمدني']],
  nuzul: [['burhan', 'معرفة أول مانزل'], ['itqan', 'في معرفة الحضري والسفري'], ['itqan', 'معرفة النهاري والليلي'], ['itqan', 'الصيفي والشتائي'], ['itqan', 'الفراشي والنومي'], ['itqan', 'الأرضي والسمائي'], ['itqan', 'معرفة أول ما نزل'], ['itqan', 'معرفة آخر ما نزل'], ['itqan', 'ما تكرر نزوله'], ['itqan', 'ما تأخر حكمه عن نزوله'], ['ziyada', 'علم أول ما نزل'], ['ziyada', 'علم آخر ما نزل من القرآن'], ['ziyada', 'علم الحضري والسفري'], ['ziyada', 'علم ما تكرر نزوله'], ['manahil', 'في أول ما نزل وآخر ما نزل']],
  asma: [['itqan', 'في معرفة أسمائه وأسماء سوره'], ['ziyada', 'علم أسماء سور القرآن']],
  fadl: [['funun', 'ذكر نبذة من فضائل القرآن'], ['burhan', 'معرفة فضائله'], ['burhan', 'هل في القرآن شيء أفضل من شيء'], ['itqan', 'في فضائل القرآن'], ['itqan', 'في أفضل القرآن وفاضله'], ['ziyada', 'علم فضائل القرآن مجملا'], ['ziyada', 'علم فضائل السور مفصلا']],
  maqsad: [['manahil', 'مقاصد القرآن الكريم']],
  munasaba: [['burhan', 'معرفة المناسبات بين الآيات'], ['itqan', 'في مناسبة الآيات والسور'], ['ziyada', 'علم مناسبات الآيات والسور'], ['manahil', 'في ترتيب آيات القرآن وسوره']],
  fatiha: [['burhan', 'في أسرار الفواتح والسور'], ['burhan', 'في خواتم السور'], ['itqan', 'في فواتح السور'], ['itqan', 'في خواتم السور'], ['ziyada', 'علم معرفة الأحرف المقطعات'], ['ziyada', 'علم فواتح السور'], ['ziyada', 'علم خواتم السور'], ['fawz', 'تنوع استهلال السور'], ['fawz', 'أسلوب خواتم السور']],
  naskh: [['burhan', 'معرفة ناسخه من منسوخه'], ['itqan', 'في ناسخه ومنسوخه'], ['ziyada', 'علم ناسخه ومنسوخه'], ['fawz', 'في مبحث الناسخ والمنسوخ'], ['manahil', 'المبحث الرابع عشر: في النسخ']],
  hukm: [['burhan', 'النوع الثاني والثلاثون: معرفة أحكامه'], ['itqan', 'في العلوم المستنبطة من القرآن'], ['ziyada', 'علم آيات الأحكام']],
  usul: [['itqan', 'في مقدمه ومؤخره'], ['itqan', 'في عامه وخاصه'], ['itqan', 'في مجمله ومبينه'], ['itqan', 'في مطلقه ومقيده'], ['itqan', 'في منطوقه ومفهومه'], ['ziyada', 'علم خاصه وعامه'], ['ziyada', 'علم مفسره ومجمله'], ['ziyada', 'علم منطوقه ومفهومه'], ['ziyada', 'علم مطلقه ومقيده'], ['ziyada', 'علم مقدمه ومؤخره']],
  wajh: [['burhan', 'في جمع الوجوه والنظائر'], ['itqan', 'في معرفة الوجوه والنظائر'], ['ziyada', 'معرفة وجوهه ونظائره']],
  qaida: [['burhan', 'معرفة تفسيره وتأويله'], ['itqan', 'في قواعد مهمة يحتاج المفسر'], ['itqan', 'في معرفة شروط المفسر وآدابه'], ['ziyada', 'علم معرفة شروط المفسر وآدابه'], ['ziyada', 'علم في قواعد مهمة'], ['manahil', 'في التفسير والمفسرين']],
  ijaz: [['burhan', 'معرفة إعجازه'], ['itqan', 'في إعجاز القرآن'], ['ziyada', 'إعجاز القرآن'], ['fawz', 'في وجوه الإعجاز'], ['manahil', 'في إعجاز القرآن']],
  mathal: [['burhan', 'معرفة الأمثال الكائنة فيه'], ['itqan', 'في أمثال القرآن'], ['ziyada', 'علم أمثال القرآن']],
  qasam: [['itqan', 'في أقسام القرآن'], ['ziyada', 'علم أقسام القرآن'], ['uthaymin-usul', 'القسم']],
  mutashabih: [['funun', 'أبواب المتشابه'], ['burhan', 'النوع الخامس: علم المتشابه'], ['itqan', 'في الآيات المشتبهات'], ['ziyada', 'علم الآيات المتشاكلات']],
  mushkil: [['burhan', 'معرفة موهم المختلف'], ['itqan', 'في مشكله وموهم الاختلاف'], ['ziyada', 'علم ما أوهم التناقض'], ['uthaymin-usul', 'موهم التعارض في القرآن']],
  mubham: [['burhan', 'علم المبهمات'], ['itqan', 'النوع السبعون: في المبهمات'], ['ziyada', 'علم مبهمات القران']],
  link: [['ibntaymiyya-muqaddima', 'تفسير القرآن بالقرآن'], ['fawz', 'تفسير القرآن بالقرآن'], ['tayyar-fusul', 'أولا: تفسير القرآن بالقرآن'], ['harbi-tarjih', 'تفسير القرآن بالقرآن']],
};
/** الكتب المفردة في العلم، بأنواعها في books.json. */
const BOOK_KINDS: Partial<Record<Kind, string[]>> = {
  sabab: ['أسباب النزول'], naskh: ['ناسخ ومنسوخ'], munasaba: ['مناسبات'], maqsad: ['مقاصد'], mutashabih: ['متشابه'], mushkil: ['مشكل'],
  hukm: ['أحكام القرآن (حنفي)', 'أحكام القرآن (مالكي)', 'أحكام القرآن (شافعي)', 'أحكام القرآن'], ijaz: ['إعجاز القرآن'],
  mubham: ['مبهمات'], qasam: ['أقسام القرآن'], mathal: ['أمثال القرآن'], qaida: ['أصول التفسير', 'مناهج المفسرين'],
};

export type Locus = { book: string; heads: { t: string; loc: string; href: string }[] };
const died = (a: string, b: string) => (books[a].death ?? 9999) - (books[b].death ?? 9999);
/** «النوع التاسع: معرفة سبب النزول» = «معرفة سبب النزول»، ولا يبقى من العنوان إلا موضوعه. */
const bare = (t: string) => t.replace(/^(?:النوع|المبحث|الفصل)\s[^:]*:\s*/, '').replace(/^النوع .*?(?=علم |معرفة |إعجاز )/, '').replace(/^الفصل \S+ (?=في )/, '').replace(/^\S\s*-\s*/, '').replace(/[:"]/g, '').trim();

function toc(book: string, part: string) {
  const m = libByKey.get(book);
  if (!m) throw new Error(`«${book}» ليس في المكتبة (src/lib/ulum.ts)`);
  const h = m.toc.find((x) => x.t === part) ?? m.toc.find((x) => x.t.includes(part));
  if (!h) throw new Error(`لا عنوان فيه «${part}» في فهرس «${book}» (src/lib/ulum.ts)`);
  return { m, h };
}
/** مواضع العلم في الكتب الجامعة، مرتبة على الوفيات. */
export function lociOf(k: Kind): Locus[] {
  const out = new Map<string, Locus>();
  for (const [book, part] of LOCI[k] ?? []) {
    const { m, h } = toc(book, part);
    if (!out.has(book)) out.set(book, { book, heads: [] });
    out.get(book)!.heads.push({ t: bare(h.t), loc: locName(m, h.v, h.p), href: libUrl.page(book, h.v, h.p) });
  }
  return [...out.values()].sort((a, b) => died(a.book, b.book));
}
/** كتب العلم المفردة، ثم ما نقلت عنه مداخله من غيرها. */
export function booksOf(k: Kind): { own: string[]; cited: [string, number][] } {
  const own = Object.keys(books).filter((b) => BOOK_KINDS[k]?.includes(books[b].kind ?? '')).sort(died);
  const n = new Map<string, number>();
  for (const e of kindEntries(k)) for (const b of entryBooks(e)) if (books[b] && !own.includes(b)) n.set(b, (n.get(b) ?? 0) + 1);
  return { own, cited: [...n].sort((a, b) => b[1] - a[1]) };
}

/** فوائد المؤلفين في العلم: ما عنونوه بـ«فائدة» أو «تنبيه» داخل أبوابه (data/fawaid/ulum.json، يولّده scripts/fawaid/ulum.py). */
export type UlumFaida = { id: string; book: string; type: string; topic: string; t: string; more?: boolean; v: string; p: string };
const FAWAID = JSON.parse(fs.readFileSync(path.resolve(process.cwd(), '../../data/fawaid/ulum.json'), 'utf8')) as UlumFaida[];
export function fawaidOf(k: Kind): UlumFaida[] {
  const at = new Set((LOCI[k] ?? []).map(([b, part]) => `${b}|${toc(b, part).h.t}`));
  return FAWAID.filter((f) => at.has(`${f.book}|${f.topic}`));
}
