// فهرس أعلام: كل من له صفحة أو ترجمة في /أعلام/ في قائمة واحدة، للبحث (/data/alam-fihris.json) ولصفحات التصفح (/أعلام/تصفح/).
// مادته: سجل الأعلام (alam.ts)، والتراجم المسبوكة لرجال «غاية النهاية» (tarajim.ts)، وسائر أسماء «غاية النهاية» للبحث وحده.
import { alam, inQuran, roleNames, tabaqaName } from './alam';
import { items, personsOf, entryOf, href } from './ghaya';
import { lahSafha, safha } from './tartib';
import { masbuka, type Tarjama } from './tarajim';
import { ar } from './data';

export type Sat = {
  name: string; u: string; line: string; alt: string[];
  /** للترتيب وحده: قد يكون تقريبًا لمن لم تُضبط سنة وفاته */
  d?: number;
  /** له ترجمة موسعة مسبوكة */
  t: boolean;
  g: Set<string>;
};

/** سنة الوفاة كما صرّحت بها الترجمة، أو لفظ التقريب الذي فيها (قبل، بعد، في حدود، بضع). */
export const wafat = (t: Pick<Tarjama, 'death' | 'died'>) => {
  const taqrib = t.died?.split('، وقيل')[0].match(/(?:في حدود|قبل|قبيل|بعد) سنة [٠-٩]+هـ|سنة (?:بضع|نيف) [^،]+/);
  // رقم death للترتيب وحده، فلا يظهر إلا إن صرّحت الترجمة بالسنة نفسها
  return taqrib ? `ت ${taqrib[0]}` : t.death && t.died?.includes(`${ar(t.death)}هـ`) ? `ت ${ar(t.death)}هـ` : '';
};

const QURUN = ['الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس', 'السادس', 'السابع', 'الثامن', 'التاسع', 'العاشر', 'الحادي عشر', 'الثاني عشر', 'الثالث عشر', 'الرابع عشر', 'الخامس عشر'];
const qarn = (d?: number) => (d ? `القرن-${QURUN[Math.ceil(d / 100) - 1].replace(' ', '-')}` : 'لم-تعرف-وفاته');

const groupsOf = (roles: string[], d?: number, tabaqa?: string | null) => {
  const g = new Set<string>([qarn(d)]);
  if (tabaqa === 'sahabi' || roles.some((r) => /^صحابية?(?= |$)/.test(r))) g.add('الصحابة');
  if (tabaqa === 'tabii' || roles.some((r) => /^تابعية?(?= |$)/.test(r))) g.add('التابعون');
  if (roles.some((r) => /^(?:مؤلف|مفسر)(?= |$)/.test(r))) g.add('المفسرون-وأصحاب-الكتب');
  return g;
};
// «تابعي» لا تُكرر مع «تابعي مخضرم»
const join = (l: string[]) => [...new Set(l.filter((x) => x && !l.some((y) => y.startsWith(`${x} `))))].join(' · ');

const sijill: Sat[] = alam.map((p) => {
  const gh = entryOf(p.id), t = p.tarjama ?? (gh && masbuka.get(gh.i));
  const roles = t?.roles ?? roleNames(p), d = p.death ?? t?.death ?? undefined;
  return {
    name: p.name, u: `أعلام/${p.slug}/`, alt: [...new Set([...p.all, t?.full_name ?? ''])].filter((n) => n && n !== p.name), d, t: !!t,
    line: join([p.death ? `ت ${ar(p.death)}هـ` : t ? wafat(t) : '', tabaqaName(p.tabaqa), ...roles]),
    g: inQuran(p) ? new Set(['أعلام-القرآن']) : groupsOf([...roles, ...roleNames(p)], d, p.tabaqa),
  };
});
const ghaya: Sat[] = items.filter((x) => x.k === 't' && !personsOf.has(x.i)).map((x) => {
  const t = masbuka.get(x.i);
  if (!t) return { name: x.h!, u: lahSafha(x) ? safha(x) : href(x), alt: [], d: x.d, t: false, line: join([x.d ? `ت ${ar(x.d)}هـ` : '', 'غاية النهاية']), g: new Set<string>() };
  const d = t.death ?? undefined;
  return { name: t.name, u: safha(x), alt: [x.h ?? '', t.full_name].filter((n) => n && n !== t.name), d, t: true, line: join([wafat(t), ...t.roles]), g: groupsOf(t.roles, d) };
});

export const fihris: Sat[] = [...sijill, ...ghaya].sort((a, b) => (a.d || 9999) - (b.d || 9999));
export const mawsiaCount = fihris.filter((x) => x.t).length;

/** صفحات التصفح: الفئات ثم القرون. key جزء الرابط. */
export const groups = ['الصحابة', 'التابعون', 'المفسرون-وأصحاب-الكتب', ...QURUN.map((q) => `القرن-${q.replace(' ', '-')}`), 'لم-تعرف-وفاته']
  .map((key) => ({ key, title: key === 'لم-تعرف-وفاته' ? 'من لم تُعرف سنة وفاته' : key.replace(/-/g, ' '), qarn: key.startsWith('القرن') || key === 'لم-تعرف-وفاته', list: fihris.filter((x) => x.g.has(key)) }))
  .filter((g) => g.list.length);
export const TASAFFUH = 'أعلام/تصفح/';
