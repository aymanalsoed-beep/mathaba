// سجل الأعلام في مثابة: كل علم في data/core/persons.json له صفحة في /أعلام/، وترجمته الموسعة إن كتبت (data/tarajim).
// والأسماء المختصرة المشهورة (data/alam/aliases.json) تضاف إلى أسمائه، ليُربط كل اسم يظهر في مثابة وأقسامها بصفحته (public/alam.js).
import persons from '../../../data/core/persons.json';
import aliases from '../../../data/alam/aliases.json';
import booksFile from '../../../data/core/books.json';
import { tarajim, type Tarjama } from './tarajim';

type P = { id: string; name: string; full_name?: string; death?: number | null; tabaqa?: string | null; roles?: string[]; names: string[]; books?: string[]; sites?: Record<string, { name?: string; athar?: number }> };
export type Alam = P & { slug: string; all: string[]; tarjama?: Tarjama; bookTitles: string[] };

const TABAQA: Record<string, string> = { sahabi: 'صحابي', tabii: 'تابعي', atba: 'من أتباع التابعين' };
const ROLE: Record<string, string> = { qari: 'قارئ', rawi: 'راوٍ', muallif: 'مؤلف', quran: 'ورد في القرآن', makan: 'موضع ورد في القرآن' };
/** أعلام القرآن أنفسهم (أشخاص ومواضع)، لا علماؤه. */
export const inQuran = (p: { roles?: string[] }) => !!p.roles?.some((r) => r === 'quran' || r === 'makan');
export const tabaqaName = (p: P & { tarjama?: Tarjama }) => (!p.tabaqa ? '' : p.tabaqa === 'sahabi' && p.tarjama?.roles.some((r) => /^صحابية(?= |$)/.test(r)) ? 'صحابية' : TABAQA[p.tabaqa] ?? '');
export const roleNames = (p: P) => (p.roles ?? []).map((r) => ROLE[r]).filter(Boolean);

const al = aliases as unknown as Record<string, string[]>;
const books = new Map((booksFile as any).books.map((b: any) => [b.id, b.title]));
const byId = new Map(tarajim.map((t) => [t.id, t]));
const notPerson = /^(مؤسسة|مركز|مجمع|لجنة)/;
const list = ((persons as any).persons as P[]).filter((p) => !notPerson.test(p.name));
const dupName = new Map<string, number>();
for (const p of list) dupName.set(p.name, (dupName.get(p.name) ?? 0) + 1);

export const alam: Alam[] = list.map((p) => {
  const t = byId.get(p.id);
  const base = p.name.trim().replace(/\s+/g, '-');
  const slug = t?.slug ?? (dupName.get(p.name)! > 1 && p.death ? `${base}-${p.death}` : base);
  const all = [...new Set([...p.names, p.name, p.full_name ?? '', ...(al[p.id] ?? [])].map((n) => n.trim()).filter(Boolean))];
  return { ...p, slug, all, tarjama: t, bookTitles: (p.books ?? []).map((b) => books.get(b) as string).filter(Boolean) };
}).sort((a, b) => (a.death ?? 9999) - (b.death ?? 9999));

// للربط التلقائي: كل اسم ← أعلامه [الرابط النسبي، النوع]. النوع q للقارئ والراوي، وa للمؤلف، و- لغيرهما.
// الاسم الذي يحمله علمان (ابن كثير القارئ والمفسر) يختار الرابط بينهما حسب القسم (alam.js).
export function nameIndex() {
  const m: Record<string, [string, string][]> = {};
  for (const p of alam) {
    // أعلام القرآن لا تُربط تلقائيًّا: أسماؤهم أسماء سور أيضًا (نوح، هود، لقمان…) وتكثر في الواجهة.
    if (inQuran(p)) continue;
    const k = p.roles?.some((r) => r === 'qari' || r === 'rawi') ? 'q' : p.roles?.includes('muallif') ? 'a' : '-';
    for (const n of p.all) (m[n] ??= []).push([p.slug, k]);
  }
  return m;
}
