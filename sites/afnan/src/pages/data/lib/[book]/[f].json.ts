// نص كتب المكتبة لقارئ الكتاب (src/pages/كتاب/[book]/index.astro):
//   /data/lib/<key>/index.json  ترتيب صفحات كل جزء: { CHUNK, vols: { "<الجزء>": ["5","6",…] } }
//   /data/lib/<key>/<الجزء>-<القطعة>.json  نص CHUNK صفحة: [{ p, t }, …]
// ملف لكل CHUNK صفحة بدل صفحة HTML لكل صفحة، ليبقى الموقع تحت حد عدد الملفات في Cloudflare.
import { library, chunks, volume, CHUNK } from '../../../../lib/library';

export function getStaticPaths() {
  return library.flatMap((m) => [
    { params: { book: m.key, f: 'index' }, props: { body: { CHUNK, vols: Object.fromEntries(m.volumes.map(({ v }) => [v, volume(m.key, v).map((x) => x.p)])) } } },
    ...chunks(m).map((c) => ({ params: { book: m.key, f: c.f }, props: { body: c.pages } })),
  ]);
}
export function GET({ props }: { props: { body: unknown } }) {
  return new Response(JSON.stringify(props.body), { headers: { 'Content-Type': 'application/json' } });
}
