// نكت «موسوعة التفسير البلاغي» مربوطة بكلماتها، لتلميحات المصحف وبطاقة الكلمة: /data/balagha/2.json
// المصدر: data/balagha/hqsa/<سورة>.json، والربط data/balagha/links/<سورة>.json (scripts/balagha/link_words.py).
// { n: [[عنوان، خلاصة، الآية الأولى من المقطع، رقم الباب، رقم النكتة]], w: { "س:آ:ك": [رقم في n] } }
import fs from 'node:fs';
import path from 'node:path';
import { surahs } from '../../../../packages/mushaf/lib/data';

const DIR = path.resolve(process.cwd(), 'data/balagha');
const read = (f: string) => (fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : null);

export function getStaticPaths() {
  return surahs.map((s) => ({ params: { s: String(s.n) } }));
}
export function GET({ params }: { params: { s: string } }) {
  const hq = read(path.join(DIR, 'hqsa', `${params.s}.json`));
  const ln = read(path.join(DIR, 'links', `${params.s}.json`));
  const n: [string, string, number, number, number][] = [];
  const at = new Map<string, number>();
  const w: Record<string, number[]> = {};
  for (const [k, refs] of Object.entries<number[][]>(ln?.w ?? {})) {
    w[k] = refs.map(([gi, si, ii]) => {
      const id = `${gi}-${si}-${ii}`;
      if (!at.has(id)) {
        const g = hq.groups[gi], it = g.sections[si].items[ii];
        at.set(id, n.push([it.h ?? '', it.sum ?? '', g.from, si, ii]) - 1);
      }
      return at.get(id)!;
    });
  }
  return new Response(JSON.stringify({ n, w }), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
