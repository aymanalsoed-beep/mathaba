// تعاهد: المتشابه اللفظي لمصحف تعاهد في ملف واحد (يُجلب حين يشغّل القارئ عرض المتشابهات): /تعاهد/متشابه.json
// - k: قواعد «الكليات في المتشابهات اللفظية» (data/mutashabih/kulliyyat.json)، ولكل موضع مقطع من آيته حول كلمات التشابه.
// - t: التوجيه من كتب المتشابه في أفنان (sites/afnan/content/mutashabih)، بنقوله الموثقة،
//   ثم نكت «توجيه المتشابه اللفظي» من «موسوعة التفسير البلاغي» (data/balagha/hqsa): على آيات مقطعها وعلى ما تذكره من آيات.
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
  // «موسوعة التفسير البلاغي»: كل نكتة في «الإيضاح» عنوانها فيه «المتشابه»، ونصها كاملًا بلا أرقام الحواشي
  const HQ = path.resolve(process.cwd(), 'data/balagha/hqsa');
  const plain = (x: string) => x.replace(/[\u064B-\u065F\u0670\u0640]/g, '').replace(/[أإآٱ]/g, 'ا');
  const byName = Object.fromEntries(surahs.map((s) => [plain(s.name), s.n]));
  const HQB = 'hqsa_balagha';
  for (const s of surahs) {
    const f = path.join(HQ, `${s.n}.json`);
    if (!fs.existsSync(f)) continue;
    for (const g of JSON.parse(fs.readFileSync(f, 'utf8')).groups) {
      for (const sec of g.sections) {
        if (sec.k !== 'idah') continue;
        for (const it of sec.items) {
          if (!/متشابه/.test(plain(it.h ?? ''))) continue;
          const body = it.p.join('\n').replace(/\[\[\d+\]\]/g, '');
          const an = new Map<string, [number, number]>();
          for (let a = g.from; a <= g.to; a++) an.set(`${s.n}:${a}`, [s.n, a]);
          // ما يذكره من آيات: «[البقرة: 48]» أو «[البقرة: 48 - 49]» (السورة باسمها، أو الآية وحدها في السورة نفسها)
          for (const m of body.matchAll(/\[([^\]:\d]+):\s*(\d+)(?:\s*-\s*(\d+))?\]/g)) {
            const n = byName[plain(m[1].trim()).replace(/^سورة\s+/, '')];
            if (!n) continue;
            for (let a = +m[2]; a <= +(m[3] || m[2]) && a - +m[2] < 10; a++) an.set(`${n}:${a}`, [n, a]);
          }
          const i = t.length;
          for (const k of an.keys()) add(k, [1, i]);
          used.add(HQB);
          t.push({ t: (it.h ?? '').replace(/\[\[\d+\]\]/g, ''), s: it.sum, an: [...an.values()], ev: [{ b: HQB, l: '', x: body }] });
        }
      }
    }
  }
  books[HQB] = { title: 'موسوعة التفسير البلاغي', author: 'مجمع القرآن الكريم بالشارقة' };
  const out = {
    src: { ...K.source },
    books: Object.fromEntries([...used].map((b) => [b, { t: books[b]?.title ?? b, a: books[b]?.author ?? '', d: books[b]?.death }])),
    names: NAMES, k, t, a: idx,
  };
  return new Response(JSON.stringify(out), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
