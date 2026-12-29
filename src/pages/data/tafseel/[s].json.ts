// إعراب كل آية كاملًا من «التفصيل في إعراب آيات التنزيل» (sites/fasr/content/irab)، لـ«حصيلة مثابة» ولوحة الكلمة وقراءة الكتاب في فسر: /data/tafseel/2.json
// (المقتطف القصير لتبويب الإعراب في /data/irab/). { book: {title, author}, a: { "1": [النص، "ص271–272"، [[رقم الحاشية، نصها]، …]] } }
import fs from 'node:fs';
import path from 'node:path';
import { surahs } from '../../../../packages/mushaf/lib/data';

const DIR = path.resolve(process.cwd(), 'sites/fasr/content/irab');

export function getStaticPaths() {
  return surahs.map((s) => ({ params: { s: String(s.n) } }));
}
export function GET({ params }: { params: { s: string } }) {
  const f = path.join(DIR, `${params.s}.json`);
  const out: { book: { title: string; author: string } | null; a: Record<string, [string, string, [number, string][]?]> } = { book: null, a: {} };
  if (fs.existsSync(f)) {
    const d = JSON.parse(fs.readFileSync(f, 'utf8'));
    const w = d.works?.tafseel;
    if (w?.visible !== false) {
      out.book = w ? { title: w.title, author: w.author } : null;
      for (const ay of d.ayat || []) {
        const t = ay.tafseel;
        if (!t?.text) continue;
        const pg = t.pages?.length ? `ص${t.pages[0]}${t.pages[1] && t.pages[1] !== t.pages[0] ? `–${t.pages[1]}` : ''}` : '';
        out.a[ay.id.split(':')[1]] = [t.text.replace(/\[\^?\d+\]/g, '').trim(), pg, ...(t.footnotes?.length ? [t.footnotes.map((x: { n: number; text: string }) => [x.n, x.text])] : [])] as [string, string, [number, string][]?];
      }
    }
  }
  return new Response(JSON.stringify(out), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
