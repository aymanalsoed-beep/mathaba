// نصوص كتب التفسير على جهة العميل: جلب نص الآية من النسخة المثبتة أو من ملفات الموقع، وعرضه بحواشيه، وعزوه.
// يستعملها قسم «كتب التفسير» في صفحة الآية (Kutub.astro) والقراءة المتصلة (pages/تفسير/[slug].astro).
export type Pages = [number, number, number, number]; // [ج، ص، ج إلى، ص إلى]
export type Edition = { text: string; shamela: number; multiVol: boolean; unpaged?: boolean; source?: { name: string; url: string }; parts?: [number, string, string][]; missing?: string }; // unpaged: ترقيم النسخة آلي، فلا يُذكر للنص جزء ولا صفحة. parts: أجزاء حُققت مفرّقة [الجزء، ما فيه، محققه]. missing: ما لم يوجد من الكتاب
/** نسخة الكتاب التي أُخذ منها النص ورابطها: «تراث»، إلا ما ذُكر مصدره في بطاقته */
export const copyOf = (e: Edition) => e.source ?? { name: 'نسختها في تراث', url: `https://app.turath.io/book/${e.shamela}` };
export type Local = Record<string, number[]> | [number, number][]; // ملفات النص في public/data/tafsir (انظر fetchText)
export type TBook = { slug: string; cat: string; title: string; author: string; death?: number; cover?: number; about?: string; edition?: Edition; local?: Local; from?: 'qul' };
/** كتاب بُني نصه هنا من نسخة طبعته، لا من نسخ QUL (ومنها ما هو مستضاف أيضًا، from: 'qul') */
export const ours = (b: { local?: unknown; from?: string }) => !!b.local && b.from !== 'qul';

export const AR = (n: number | string) => String(n).replace(/\d/g, (d) => '٠١٢٣٤٥٦٧٨٩'[+d]);
export const esc = (t: string) => t.replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]!);
const HARAKAT = /[ً-ْٰ]/g;
/** حاشية في النص بين [[ ]] */
export const noNotes = (t: string) => t.replace(/\[\[[\s\S]+?\]\]/g, '').trim();

type Row = [number, number, string] | [number, number, number, string];
const files = new Map<string, Promise<Row[]>>();
/** نص الآية من ملفات الموقع، وهي على صورتين بحسب local:
 *  {سورة: …} ملفات لكل سورة، فيها [من، إلى، النص] (يبنيها scripts/build_turath_tafsir.py)،
 *  [[سورة، آية]، …] أوائل حزم p0 وp1 … تجمع السور القصيرة، فيها [سورة، من، إلى، النص] (يبنيها scripts/build_qul_tafsir.py) */
export async function fetchText(home: string, slug: string, s: number, a: number, local?: Local): Promise<string> {
  if (!local) return '';
  const packed = Array.isArray(local);
  let name: string;
  if (packed) {
    const k = local.filter(([x, y]) => x < s || (x === s && y <= a)).length - 1;
    if (k < 0) return '';
    name = `p${k}`;
  } else {
    const first = (local[s] ?? []).filter((x) => x <= a).pop();
    name = `${s}${first ? `-${first}` : ''}`;
  }
  const u = `${home}data/tafsir/${slug}/${name}.json`;
  if (!files.has(u)) {
    const job = fetch(u).then((r) => { if (!r.ok) throw new Error('تعذر جلب النص'); return r.json(); });
    job.catch(() => files.delete(u)); // يُعاد الجلب في المحاولة التالية
    files.set(u, job);
  }
  const row = (await files.get(u)!).find((r) => (packed ? r[0] === s && r[1] <= a && a <= (r[2] as number) : r[0] <= a && a <= r[1]));
  return (row?.[row.length - 1] as string) ?? '';
}

/** أبواب ابن النقيب في كل طائفة من الآيات، كلٌّ منها في سطر وحده: تُطوى، ويُفتح منها التفسير */
const BABS = new Set(['أسباب النزول', 'القراءات', 'الإعراب', 'التفسير والتأويل', 'الناسخ والمنسوخ', 'الأحكام', 'الحقائق']);
const MAIN = 'التفسير والتأويل';
function chapters(paras: string[]): string {
  let h = '', open = false;
  for (const p of paras) {
    const t = p.trim();
    if (BABS.has(t)) { h += `${open ? '</details>' : ''}<details class="ku-bab"${t === MAIN ? ' open' : ''}><summary>${t}</summary>`; open = true; }
    else h += `<p>${p}</p>`;
  }
  return h + (open ? '</details>' : '');
}

export function renderText(text: string, tashkil: boolean): string {
  const notes: string[] = [];
  let t = text.replace(/\[\[([\s\S]+?)\]\]/g, (_, n) => { notes.push(n.trim()); return `\u0001${notes.length}\u0002`; });
  if (!tashkil) t = t.replace(/(﴿[^﴾]*﴾)|[ً-ْٰ]/g, (m, q) => q ?? '');
  let h = esc(t)
    .replace(/﴿([^﴾]*)﴾/g, '<span class="ku-q">﴿$1﴾</span>')
    .replace(/\u0001(\d+)\u0002/g, (_, n) => `<sup class="ku-fn">(${AR(+n)})</sup>`)
    .replace(/(^|\n)\s*(صفحة [٠-٩]+)\s*(?=\n|$)/g, '$1<span class="ku-pg">$2</span>');
  const paras = h.split(/\n+/).filter((x) => x.trim());
  h = paras.some((p) => p.trim() === MAIN) ? chapters(paras) : paras.map((p) => `<p>${p}</p>`).join('');
  if (notes.length) h += `<div class="ku-notes">${notes.map((n, i) => `<p>(${AR(i + 1)}) ${esc(tashkil ? n : n.replace(HARAKAT, ''))}</p>`).join('')}</div>`;
  return h;
}

export function pageLoc(pg?: Pages, ed?: Edition): string {
  if (!pg || !ed) return '';
  const [v, p, v2, p2] = pg;
  const a = `${ed.multiVol ? `ج${AR(v)}/` : ''}ص${AR(p)}`;
  const z = v2 !== v ? `ج${AR(v2)}/ص${AR(p2)}` : p2 !== p ? AR(p2) : '';
  return a + (z ? `–${z}` : '');
}

/** محقق الجزء الذي فيه الموضع، لكتاب حُققت أجزاؤه مفرّقة */
export function editorOf(pg?: Pages, ed?: Edition): string {
  if (!pg || !ed?.parts) return '';
  const names = [...new Set(ed.parts.filter(([n]) => n >= pg[0] && n <= pg[2]).map((p) => p[2]))];
  return names.length ? `تحقيق ${names.join('، و')}` : '';
}
/** العزو: الجزء والصفحة، ومعهما محقق الجزء إن حُققت أجزاء الكتاب مفرّقة */
export const placeOf = (pg?: Pages, ed?: Edition) => [pageLoc(pg, ed), editorOf(pg, ed)].filter(Boolean).join('، ');

/** تفضيلات القراءة المشتركة (fasr-kutub): الكتاب والتشكيل وحجم الخط */
export const prefs = {
  get: (): { book?: string; tashkil?: boolean; size?: number } => { try { return JSON.parse(localStorage.getItem('fasr-kutub') || '{}') ?? {}; } catch { return {}; } },
  set: (p: { book?: string; tashkil?: boolean; size?: number }) => { try { localStorage.setItem('fasr-kutub', JSON.stringify({ ...prefs.get(), ...p })); } catch {} },
};
/** «كتبي»: ما ثبّته القارئ من كتب التفسير (fasr-kutub-fav)، يظهر أولًا في قوائم الكتب */
export const mine = {
  get: (): string[] => { try { const l = JSON.parse(localStorage.getItem('fasr-kutub-fav') || '[]'); return Array.isArray(l) ? l : []; } catch { return []; } },
  toggle(slug: string): boolean {
    const l = mine.get(), on = !l.includes(slug);
    try { localStorage.setItem('fasr-kutub-fav', JSON.stringify(on ? [...l, slug] : l.filter((x) => x !== slug))); } catch {}
    return on;
  },
};
