// مقتطف قصير من إعراب كل آية في فسر (sites/fasr/content/irab)، لتبويب «الإعراب» في لوحة المصحف: /data/irab/27.json
// الكتاب محفوظ الحقوق، فلا يُنقل نصه كاملًا: أول ما يقع على الكلمات بحدّ أقصى، مع اسم الكتاب وصفحته ورابط الآية في فسر.
// { book: {title, author}, a: { "1": [النص المختصر، "ص271–272"] } }
import fs from 'node:fs';
import path from 'node:path';
import { surahs } from '../../../../packages/mushaf/lib/data';

const DIR = path.resolve(process.cwd(), 'sites/fasr/content/irab');
const MAX = 260;
const clip = (t: string) => {
  t = t.replace(/\*\*/g, '').replace(/\[\^?\d+\]/g, '').replace(/\s+/g, ' ').trim();
  if (t.length <= MAX) return t;
  const cut = t.slice(0, MAX), i = Math.max(cut.lastIndexOf('،'), cut.lastIndexOf('.'), cut.lastIndexOf(' '));
  return cut.slice(0, i > MAX * 0.6 ? i : MAX) + '…';
};

export function getStaticPaths() {
  return surahs.map((s) => ({ params: { s: String(s.n) } }));
}
export function GET({ params }: { params: { s: string } }) {
  const f = path.join(DIR, `${params.s}.json`);
  const out: { book: { title: string; author: string } | null; a: Record<string, [string, string]> } = { book: null, a: {} };
  if (fs.existsSync(f)) {
    const d = JSON.parse(fs.readFileSync(f, 'utf8'));
    const w = d.works?.tafseel;
    if (w?.visible !== false) {
      out.book = w ? { title: w.title, author: w.author } : null;
      for (const ay of d.ayat || []) {
        const t = ay.tafseel;
        if (!t?.text) continue;
        const pg = (t.pages || []).map((n: number) => String(n));
        out.a[ay.id.split(':')[1]] = [clip(t.text), pg.length ? `ص${pg[0]}${pg.length > 1 ? `–${pg[pg.length - 1]}` : ''}` : ''];
      }
    }
  }
  return new Response(JSON.stringify(out), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
