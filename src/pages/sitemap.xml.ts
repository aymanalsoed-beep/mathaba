// خريطة صفحات مثابة لمحركات البحث (/sitemap.xml، ومذكورة في public/robots.txt):
// الصفحة الرئيسة والصفحات العامة، وأقسام مثابة الأربعة، وصفحات المصحف ٦٠٤، وصفحات الآيات كلها، وتراجم الأعلام.
// صفحات الأقسام الداخلية تُبنى خارج Astro (scripts/sections/build.py)، فتُذكر هنا رئيساتها فقط.
import { surahs } from '../../packages/mushaf/lib/data';
import { SITES } from '../../packages/mushaf/lib/sites';
import { alam } from '../../packages/mushaf/lib/alam';

export function GET({ site }: { site?: URL }) {
  const B = import.meta.env.BASE_URL.replace(/\/?$/, '/');
  const root = (site?.href ?? 'https://mathaba.aaas.sa/').replace(/\/?$/, '/');
  const abs = (p: string) => new URL(encodeURI(p.startsWith('/') ? p : B + p), root).href;
  const urls: string[] = [
    B, ...['عن', 'خصوصية', 'بحث', 'أعلام', 'تعاهد', 'مكتبة', 'فوائد', 'واجهة'].map((x) => `${B}${x}/`),
    ...SITES.map((s) => s.home),
    ...Array.from({ length: 604 }, (_, i) => `${B}صفحة/${i + 1}/`),
    ...surahs.flatMap((s) => Array.from({ length: s.ayat }, (_, i) => `${B}${s.n}/${i + 1}/`)),
    ...alam.map((p) => `${B}أعلام/${p.slug}/`),
  ];
  const body = '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n'
    + [...new Set(urls)].map((u) => `<url><loc>${abs(u)}</loc></url>`).join('\n') + '\n</urlset>\n';
  return new Response(body, { headers: { 'Content-Type': 'application/xml; charset=utf-8' } });
}
