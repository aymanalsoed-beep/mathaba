// فهرس أعلام: كل من له صفحة أو ترجمة في /أعلام/ في قائمة واحدة (/data/alam-fihris.json)، يبحث فيها ويصفّيها src/pages/أعلام/index.astro.
// مادته: سجل الأعلام (alam.ts)، والتراجم المسبوكة لرجال «غاية النهاية» (tarajim.ts)، وسائر أسماء «غاية النهاية».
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
  /** باب القائمة: رقم القرن، ثم LA_WAFAT لمن لم تُعرف وفاته، ثم QURANI لمن ورد في القرآن */
  q: number;
  /** حروف فئاته: ص صحابي، ت تابعي، م مفسر أو صاحب كتاب */
  f: string;
};

/** سنة الوفاة كما صرّحت بها الترجمة، أو لفظ التقريب الذي فيها (قبل، بعد، في حدود، بضع). */
export const wafat = (t: Pick<Tarjama, 'death' | 'died'>) => {
  const taqrib = t.died?.split('، وقيل')[0].match(/(?:في حدود|قبل|قبيل|بعد) سنة [٠-٩]+هـ|سنة (?:بضع|نيف) [^،]+/);
  // رقم death للترتيب وحده، فلا يظهر إلا إن صرّحت الترجمة بالسنة نفسها
  return taqrib ? `ت ${taqrib[0]}` : t.death && t.died?.includes(`${ar(t.death)}هـ`) ? `ت ${ar(t.death)}هـ` : '';
};

const QURUN = ['الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس', 'السادس', 'السابع', 'الثامن', 'التاسع', 'العاشر', 'الحادي عشر', 'الثاني عشر', 'الثالث عشر', 'الرابع عشر', 'الخامس عشر'];
export const LA_WAFAT = 90, QURANI = 91;
/** عناوين أبواب القائمة على ترتيبها */
export const ABWAB: Record<number, string> = { ...Object.fromEntries(QURUN.map((q, i) => [i + 1, `القرن ${q}`])), [LA_WAFAT]: 'من لم تُعرف سنة وفاته', [QURANI]: 'أعلام القرآن' };
const qarn = (d?: number) => (d ? Math.ceil(d / 100) : LA_WAFAT);

const fiat = (roles: string[], tabaqa?: string | null) =>
  (tabaqa === 'sahabi' || roles.some((r) => /^صحابية?(?= |$)/.test(r)) ? 'ص' : '')
  + (tabaqa === 'tabii' || roles.some((r) => /^تابعية?(?= |$)/.test(r)) ? 'ت' : '')
  + (roles.some((r) => /^(?:مؤلف|مفسر)(?= |$)/.test(r)) ? 'م' : '');
// «تابعي» لا تُكرر مع «تابعي مخضرم»
const join = (l: string[]) => [...new Set(l.filter((x) => x && !l.some((y) => y.startsWith(`${x} `))))].join(' · ');

const sijill: Sat[] = alam.map((p) => {
  const gh = entryOf(p.id), t = p.tarjama ?? (gh && masbuka.get(gh.i));
  const roles = t?.roles ?? roleNames(p), d = p.death ?? t?.death ?? undefined;
  return {
    name: p.name, u: `أعلام/${p.slug}/`, alt: [...new Set([...p.all, t?.full_name ?? ''])].filter((n) => n && n !== p.name), d, t: !!t,
    line: join([p.death ? `ت ${ar(p.death)}هـ` : t ? wafat(t) : '', tabaqaName(p.tabaqa), ...roles]),
    ...(inQuran(p) ? { q: QURANI, f: '' } : { q: qarn(d), f: fiat([...roles, ...roleNames(p)], p.tabaqa) }),
  };
});
const ghaya: Sat[] = items.filter((x) => x.k === 't' && !personsOf.has(x.i)).map((x) => {
  const t = masbuka.get(x.i);
  if (!t) return { name: x.h!, u: lahSafha(x) ? safha(x) : href(x), alt: [], d: x.d, t: false, line: join([x.d ? `ت ${ar(x.d)}هـ` : '', 'غاية النهاية']), q: qarn(x.d), f: '' };
  const d = t.death ?? undefined;
  return { name: t.name, u: safha(x), alt: [x.h ?? '', t.full_name].filter((n) => n && n !== t.name), d, t: true, line: join([wafat(t), ...t.roles]), q: qarn(d), f: fiat(t.roles) };
});

export const fihris: Sat[] = [...sijill, ...ghaya].sort((a, b) => a.q - b.q || (a.d ?? 0) - (b.d ?? 0));
export const mawsiaCount = fihris.filter((x) => x.t).length;
