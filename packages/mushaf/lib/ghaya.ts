// «غاية النهاية» لابن الجزري كاملًا: data/ghaya/ghaya.json (يولّده scripts/alam/build_ghaya.py)،
// وربط أعلام مثابة بتراجمهم فيه: data/ghaya/links.json. يُعرض في /أعلام/غاية-النهاية/ على صفحات، في كل صفحة مئة رقم.
import book from '../../../data/ghaya/ghaya.json';
import linksFile from '../../../data/ghaya/links.json';
import tashihFile from '../../../data/ghaya/tashih.json';
import marifaFile from '../../../data/ghaya/marifa.json';

export type Entry = {
  i: string; k: 't' | 'x' | 'l'; n?: number; b: number; v: number; p: number; s: number;
  h?: string; d?: number; t: string; f?: Record<string, string>; q?: string; e?: string;
  /** النص بعلامات ما صُحح فيه، وقائمته [الجديد، لفظ الخانجي، الكلمة قبله] */
  m?: string; c?: [string, string, string][];
};
export const babs: string[] = (book as any).babs;
export const items: Entry[] = (book as any).items;
// ما صُحّح على صور طبعة دار اللؤلؤة (يولّده scripts/alam/ghaya_tashih.py): [الموضع، الطول، الجديد، لفظ الخانجي]
type Tashih = { n: number; c: [number, number, string, string][]; h?: string; d?: number };
const [M1, M2] = ['\uE000', '\uE001'];
for (const x of items) {
  const z = (tashihFile as unknown as Record<string, Tashih>)[x.i];
  if (!z) continue;
  if (z.n !== x.t.length) throw new Error(`تغيّر نص الترجمة ${x.i} في ghaya.json: أعد تشغيل scripts/alam/ghaya_tashih.py`);
  let t = '', m = '', at = 0;
  x.c = z.c.map(([a, l, yes, no]) => {
    const w = yes.replace(/\[\^\d+\]/g, '').trim(), s = x.t.slice(at, a);
    t += s + yes; m += s + (w ? yes.replace(w, M1 + w + M2) : yes); at = a + l;
    return [w, no, (t.slice(0, t.length - yes.length).replace(/\[\^\d+\]|"[^"\n]{1,14}"/g, '').trim().split(/\s+/).pop() ?? '')];
  });
  const rest = x.t.slice(at);
  // ما حُذف يترك فراغين متتاليين
  x.t = (t + rest).replace(/ {2,}/g, ' '); x.m = m + rest;
  if (z.h) x.h = z.h;
  if (z.d !== undefined) x.d = z.d || undefined;
}
export const BOOK = 12040;
export const DIR = 'أعلام/غاية-النهاية/';

const byI = new Map(items.map((x) => [x.i, x]));
const links = linksFile as Record<string, string>;
export const entryOf = (pid: string): Entry | undefined => byI.get(links[pid]);
/** رقم الترجمة ← معرّفات أعلام مثابة */
export const personsOf = new Map<string, string[]>();
for (const [pid, i] of Object.entries(links)) if (byI.has(i)) personsOf.set(i, [...(personsOf.get(i) ?? []), pid]);

/** ترجمة من «معرفة القراء الكبار» للذهبي: data/ghaya/marifa.json (يولّده scripts/alam/build_marifa.py)، وg ترجمة صاحبها في الغاية */
export type Marifa = { i: string; b: number; n: number; p: number; s: number; t: string; g?: string };
export const MARIFA = 8349;
export const marifa: Marifa[] = (marifaFile as any).items;
export const tabaqat: string[] = (marifaFile as any).tabaqat;
const marifaByG = new Map<string, Marifa[]>();
for (const m of marifa) if (m.g) marifaByG.set(m.g, [...(marifaByG.get(m.g) ?? []), m]);
export const marifaOf = (x: Entry): Marifa[] => marifaByG.get(x.i) ?? [];

const PER = 100;
export const pageOf = (x: Entry) => Math.floor((Math.max(1, parseInt(x.i, 10) || 1) - 1) / PER) + 1;
export const pages: Entry[][] = [];
for (const x of items) (pages[pageOf(x) - 1] ??= []).push(x);
export const href = (x: Entry) => `${DIR}${pageOf(x)}/#t${x.i}`;
export const tarajimCount = items.filter((x) => x.k === 't').length;

/** رموز ابن الجزري لكتب القراءات، من مقدمته */
export const SIGLA: [string, string][] = [
  ['ن', 'النشر لابن الجزري'], ['ت', 'التيسير للداني'], ['ج', 'جامع البيان للداني'], ['ك', 'الكامل للهذلي'], ['مب', 'المبهج لسبط الخياط'],
  ['س', 'المستنير لابن سوار'], ['ف', 'الكفاية الكبرى للقلانسي'], ['غا', 'الغاية لأبي العلاء'], ['ع', 'الجماعة، أي هذه الكتب كلها'],
];
const esc = (s: string) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const TOK = '(?:مب|غا|ن|ت|ج|ك|س|ف|ع|ص)';
const RUMUZ = new RegExp(`"(${TOK}(?: ${TOK})*)"`, 'g');
const digits = (s: string) => s.replace(/\d/g, (d) => '٠١٢٣٤٥٦٧٨٩'[+d]);
/** نص الترجمة: الفقرات والأبيات، والرموز مميزة، وأرقام الحواشي روابط إلى حواشي المحقق تحتها. */
export function html(x: Entry): string {
  return (x.m ?? x.t).split('\n').map((l) => {
    const h = esc(l).replace(RUMUZ, '<b class="rm">$1</b> ')
      .replace(/\[\^(\d+)\]/g, (_, n) => `<sup><a href="#f${x.i}-${n}">${digits(n)}</a></sup>`).replaceAll(M1, '<span class="ts">').replaceAll(M2, '</span>').replace(/  +/g, ' ');
    return / \.\.\. /.test(l) && l.length < 160 ? `<p class="bt">${h.replace(' ... ', ' <span>۞</span> ')}</p>` : `<p>${h}</p>`;
  }).join('');
}
