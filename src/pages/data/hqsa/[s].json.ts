// «موسوعة التفسير البلاغي» لكل مقطع من السورة، مختصرة لـ«حصيلة مثابة»: /data/hqsa/2.json
// لكل مقطع: الآيات، والمعنى الإجمالي كاملًا، والمناسبة كاملة، وعناوين النكت وخلاصاتها (نصوص النكت كاملة في صفحة الآية في فسر).
// { g: [{ f, t, ij: { sum, p: [] }, mn: [], nk: [[عنوان، خلاصة]] }] }
import fs from 'node:fs';
import path from 'node:path';
import { surahs } from '../../../../packages/mushaf/lib/data';

const DIR = path.resolve(process.cwd(), 'data/balagha/hqsa');
const clean = (t: string) => String(t ?? '').replace(/\[\[\d+\]\]/g, '').trim();

export function getStaticPaths() {
  return surahs.map((s) => ({ params: { s: String(s.n) } }));
}
export function GET({ params }: { params: { s: string } }) {
  const f = path.join(DIR, `${params.s}.json`);
  const d = fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : { groups: [] };
  const g = d.groups.map((x: any) => {
    const sec = (k: string) => x.sections.filter((s: any) => s.k === k).flatMap((s: any) => s.items);
    const ij = sec('ijmali')[0];
    return {
      f: x.from, t: x.to,
      ij: ij ? { sum: clean(ij.sum), p: (ij.p || []).map(clean) } : null,
      mn: sec('munasaba').flatMap((i: any) => (i.p || []).map(clean)),
      nk: sec('idah').map((i: any) => [clean(i.h), clean(i.sum)]),
    };
  });
  return new Response(JSON.stringify({ src: d.source ?? null, g }), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
