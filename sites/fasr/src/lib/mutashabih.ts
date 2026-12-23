// المتشابه اللفظي وتوجيهه: المادة التي في تعاهد نفسها (packages/mushaf/lib/mutashabih.ts)، معروضةً في صفحة الآية وفي «المتشابه اللفظي».
import path from 'node:path';
import { buildMutashabih, type MutRule, type MutTawjih } from '../../../../packages/mushaf/lib/mutashabih';
import { ayat, surahs, ayahText } from './data';

export { MUT_NOTE } from '../../../../packages/mushaf/lib/mutashabih';
export const mut = buildMutashabih({
  root: path.resolve(process.cwd(), '../..'), surahs,
  ayahText: new Map(ayat.map((a) => [a.id, ayahText(a)])),
});
export const HQSA = 'hqsa_balagha';
export const isHqsa = (t: MutTawjih) => t.ev[0]?.b === HQSA;

/** ما للآية من قواعد المتشابه وتوجيهه. */
export function mutFor(s: number, a: number): { rules: MutRule[]; tawjih: MutTawjih[] } {
  const items = mut.a[`${s}:${a}`] ?? [];
  return { rules: items.filter(([k]) => !k).map(([, i]) => mut.k[i]), tawjih: items.filter(([k]) => k).map(([, i]) => mut.t[i]) };
}
/** صفوف صفحة السورة: كل آية بما لها. نكت الموسوعة البلاغية تعمّ مقطعًا، فتُذكر عند أول آياته وحدها. */
export const mutRows = (s: number) => ayat.filter((x) => x.s === s && mut.a[x.id])
  .map((x) => { const m = mutFor(x.s, x.a); return { x, rules: m.rules, tawjih: m.tawjih.filter((t) => !isHqsa(t) || (t.an[0][0] === x.s && t.an[0][1] === x.a)) }; })
  .filter((r) => r.rules.length || r.tawjih.length);
