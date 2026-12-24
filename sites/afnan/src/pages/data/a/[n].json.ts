// مداخل علوم القرآن لكل آية في السورة: ملف لكل سورة (/data/a/2.json)، تقرؤه لوحة الآية في مثابة.
// المفتاح رقم الآية، والمداخل مرتبة على ترتيب العلوم: العنوان والخلاصة ورابط المدخل، والأقوال والنقول
// بنصوصها وعزوها (ev) لتعرضها «حصيلة مثابة» كاملة.
import { qaidaAt, surahs, entriesByAyah, surahEntries, ayatOf, KINDS, shownStatus, url, books } from '../../../lib/data';
export function getStaticPaths() {
  return surahs.map((s) => ({ params: { n: String(s.n) } }));
}
// قاعدة التفسير تُعرض في لوحة الآية بكلام السعدي عن الآية نفسها
const evOf = (e: any, id?: string) => {
  const at = e.kind === 'qaida' && id ? qaidaAt(e, id) : [];
  return at.length ? at.map((x) => ({ book: e.evidence[0].book, loc: x.p, text: x.t })) : e.evidence;
};
const brief = (e: any, id?: string) => ({
  id: e.id, kind: e.kind, k: KINDS[e.kind as keyof typeof KINDS]?.name ?? e.kind,
  title: e.title, summary: e.summary, status: e.status,
  shown: shownStatus(e), // reviewed أو naql (النقل موثّق) أو draft
  url: url.entry(e),
  aqwal: e.aqwal?.map((q: any) => ({ t: q.text, by: q.by, r: q.rajih || undefined })),
  body: e.body,
  ev: evOf(e, id)?.map((v: any) => ({ t: v.text, b: books[v.book]?.title ?? v.book, au: books[v.book]?.author, d: books[v.book]?.death, l: v.loc, sp: v.speaker, n: v.note })),
});
export function GET({ params }: { params: { n: string } }) {
  const n = Number(params.n);
  const ayat: Record<number, unknown[]> = {};
  for (const a of ayatOf(n)) {
    const l = entriesByAyah.get(a.id);
    if (l?.length) ayat[a.a] = l.map((e) => brief(e, a.id));
  }
  const surah = (surahEntries.get(n) ?? []).map((e) => brief(e));
  return new Response(JSON.stringify({ n, surah, ayat }), { headers: { 'Content-Type': 'application/json' } });
}
