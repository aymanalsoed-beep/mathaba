// تعاهد: المتشابه اللفظي لمصحف تعاهد في ملف واحد (يُجلب حين يشغّل القارئ عرض المتشابهات): /تعاهد/متشابه.json
// - k: قواعد «الكليات في المتشابهات اللفظية» (data/mutashabih/kulliyyat.json)، ولكل موضع مقطع من آيته حول كلمات التشابه.
// - t: التوجيه من كتب المتشابه في أفنان (sites/afnan/content/mutashabih)، بنقوله الموثقة.
// - a: فهرس الآيات {سورة:آية: [[0 للكليات أو 1 للتوجيه، رقم]]}.
import fs from 'node:fs';
import path from 'node:path';
import { ayahText, surahs } from '../../../packages/mushaf/lib/data';

const read = (p: string) => JSON.parse(fs.readFileSync(path.resolve(process.cwd(), p), 'utf8'));
const NAMES = Object.fromEntries(surahs.map((s) => [s.n, s.name]));

// مقطع الآية: كلمات التشابه وثلاث كلمات حولها، أو أول الآية إن لم تُحسب كلماته
function snip(s: number, a: number, focus: number[]) {
  const w = (ayahText.get(`${s}:${a}`) ?? '').split(' ');
  if (!focus.length) return { x: w.slice(0, 12).join(' ') + (w.length > 12 ? ' …' : ''), f: [] as number[] };
  const lo = Math.max(1, Math.min(...focus) - 3), hi = Math.min(w.length, Math.max(...focus) + 3);
  return {
    x: (lo > 1 ? '… ' : '') + w.slice(lo - 1, hi).join(' ') + (hi < w.length ? ' …' : ''),
    f: focus.map((n) => n - lo + (lo > 1 ? 1 : 0)), // مواضع كلمات التشابه في المقطع (من 0، بعد «…» إن وُجدت)
  };
}

export function GET() {
  const K = read('data/mutashabih/kulliyyat.json');
  const idx: Record<string, [number, number][]> = {};
  const add = (k: string, v: [number, number]) => (idx[k] ||= []).push(v);
  const k = K.rules.map((r: any, i: number) => {
    for (const x of r.anchors) add(`${x.s}:${x.a}`, [0, i]);
    return {
      n: r.n, t: r.text, many: r.many || undefined, notes: r.notes.length ? r.notes : undefined,
      an: r.anchors.map((x: any) => ({ s: x.s, a: x.a, m: x.role === 'main' ? 1 : undefined, w: x.focus, ...snip(x.s, x.a, x.focus) })),
    };
  });
  const dir = path.resolve(process.cwd(), 'sites/afnan/content/mutashabih');
  const books = read('sites/afnan/content/books.json');
  const used = new Set<string>();
  const t = fs.readdirSync(dir).filter((f) => f.endsWith('.json')).sort()
    .flatMap((f) => JSON.parse(fs.readFileSync(path.join(dir, f), 'utf8')))
    .map((e: any, i: number) => {
      for (const x of e.anchors) add(`${x.s}:${x.a}`, [1, i]);
      const ev = e.evidence.filter((v: any) => v.verified).map((v: any) => { used.add(v.book); return { b: v.book, l: v.loc, x: v.text }; });
      return { t: e.title, s: e.summary, an: e.anchors.map((x: any) => [x.s, x.a]), ev };
    });
  const out = {
    src: { ...K.source },
    books: Object.fromEntries([...used].map((b) => [b, { t: books[b]?.title ?? b, a: books[b]?.author ?? '', d: books[b]?.death }])),
    names: NAMES, k, t, a: idx,
  };
  return new Response(JSON.stringify(out), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
