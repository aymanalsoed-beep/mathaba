// نص «دراسات لأسلوب القرآن الكريم» كاملًا لصفحات القراءة (/فسر/أسلوب/كتاب/<جزء>/).
// المصدر data/uslub/adhima-text.json (يولّده scripts/uslub/extract.py): صفحات الكتاب بنصها، وفهرسه،
// والآيات التي تحقق منها المستخرج في كل صفحة، فلا يُربط من أرقام الآيات إلا ما طابق المصحف.
import fs from 'node:fs';
import path from 'node:path';

const F = path.resolve(process.cwd(), '../../data/uslub/adhima-text.json');
const T: { toc: [string, number, number][]; pages: [number, string, number, string][]; refs: Record<string, Record<string, string>> } | null =
  fs.existsSync(F) ? JSON.parse(fs.readFileSync(F, 'utf8')) : null;

export const PART = 20;                                   // صفحات الكتاب في كل صفحة قراءة
export const bookPages = T?.pages ?? [];
export const partCount = Math.ceil(bookPages.length / PART);
export const partOf = (pid: number) => Math.max(0, Math.floor((bookPages.findIndex((p) => p[0] >= pid)) / PART));
export const partPages = (n: number) => bookPages.slice(n * PART, (n + 1) * PART);
export const bookToc = (T?.toc ?? []).map(([title, level, pid]) => ({ title, level, pid }));
// عناوين الكتاب التي تقع في صفحة القراءة n، أو آخر عنوان قبلها
export function partHeads(n: number) {
  const ps = partPages(n);
  if (!ps.length) return [];
  const [a, b] = [ps[0][0], ps[ps.length - 1][0]];
  return bookToc.filter((h) => h.level <= 4 && h.pid <= b).filter((h, i, all) => h.pid >= a || all.findLastIndex((x) => x.pid < a) === i);
}

// أرقام الآيات في السطر روابط: «[٣: ١٠، ٩٠، ٥: ٢٢]» وما بعد ﴾، وما في سطر قائمة. لا يُربط إلا رقم تحقق منه المستخرج.
const D = '٠١٢٣٤٥٦٧٨٩';
const num = (s: string) => Number(s.replace(/[٠-٩]/g, (d) => String(D.indexOf(d))));
const N = '[٠-٩]{1,3}';
const SEQ = new RegExp(`${N}\\s*:\\s*${N}(?:\\s*[-–]\\s*${N})?(?:\\s*[،,]\\s*(?:${N}\\s*:\\s*)?${N}(?:\\s*[-–]\\s*${N})?)*`, 'g');
const esc = (s: string) => s.replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]!));
export function linkLine(line: string, pid: number, ayahUrl: (s: number, a: number) => string) {
  const ok = T?.refs[String(pid)] ?? {};
  let out = '', last = 0;
  for (const m of line.matchAll(SEQ)) {
    out += esc(line.slice(last, m.index));
    let s: number | null = null;
    out += m[0].split(/([،,])/).map((tok) => {
      const t = /^(\s*)(?:([٠-٩]{1,3})\s*:\s*)?([٠-٩]{1,3})(.*)$/s.exec(tok);
      if (!t) return esc(tok);
      if (t[2]) s = num(t[2]);
      if (s === null) return esc(tok);
      const v = ok[`${s}:${num(t[3])}`];
      if (!v) return esc(tok);
      const [vs, va] = v.split(':').map(Number);
      return `${t[1]}<a href="${ayahUrl(vs, va)}#uslub">${esc(tok.slice(t[1].length))}</a>`;
    }).join('');
    last = m.index! + m[0].length;
  }
  return out + esc(line.slice(last));
}
