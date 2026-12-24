// نص آيات السورة، تقرؤه القراءة المتصلة للتفسير: /data/ayat/2.json = [نص الآية ١، نص الآية ٢، …]
import { surahs, ayat, ayahText } from '../../../lib/data';
export function getStaticPaths() { return surahs.map((s) => ({ params: { n: String(s.n) } })); }
export function GET({ params }: { params: { n: string } }) {
  return new Response(JSON.stringify(ayat.filter((a) => a.s === Number(params.n)).sort((a, b) => a.a - b.a).map(ayahText)), { headers: { 'Content-Type': 'application/json' } });
}
