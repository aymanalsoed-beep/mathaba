// نصوص كتب التفسير على جهة العميل: جلب نص الآية من النسخة المثبتة أو من ملفات الموقع، وعرضه بحواشيه، وعزوه.
// يستعملها قسم «كتب التفسير» في صفحة الآية (Kutub.astro) والقراءة المتصلة (pages/تفسير/[slug].astro).
export type Pages = [number, number, number, number]; // [ج، ص، ج إلى، ص إلى]
export type Edition = { text: string; shamela: number; multiVol: boolean; unpaged?: boolean; source?: { name: string; url: string } }; // unpaged: ترقيم النسخة آلي، فلا يُذكر للنص جزء ولا صفحة
/** نسخة الكتاب التي أُخذ منها النص ورابطها: «تراث»، إلا ما ذُكر مصدره في بطاقته */
export const copyOf = (e: Edition) => e.source ?? { name: 'نسختها في تراث', url: `https://app.turath.io/book/${e.shamela}` };
export type Local = Record<string, number[]>; // كتاب مستضاف في public/data/tafsir: {سورة: [أول آية في كل ملف بعد الأول]}
export type TBook = { slug: string; cat: string; title: string; author: string; death?: number; cover?: number; about?: string; edition?: Edition; local?: Local; from?: 'qul' };
/** كتاب بُني نصه هنا من نسخة طبعته، لا من نسخ QUL (ومنها ما هو مستضاف أيضًا، from: 'qul') */
export const ours = (b: { local?: unknown; from?: string }) => !!b.local && b.from !== 'qul';

export const AR = (n: number | string) => String(n).replace(/\d/g, (d) => '٠١٢٣٤٥٦٧٨٩'[+d]);
export const esc = (t: string) => t.replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]!);
const HARAKAT = /[ً-ْٰ]/g;
/** حاشية في النص بين [[ ]] */
export const noNotes = (t: string) => t.replace(/\[\[[\s\S]+?\]\]/g, '').trim();

const cache = new Map<string, Promise<string>>();
const files = new Map<string, Promise<[number, number, string][]>>();
/** نص الآية من ملف السورة المستضاف: مقاطع [من، إلى، النص] (يبنيه scripts/build_turath_tafsir.py) */
async function localText(home: string, local: Local, slug: string, s: number, a: number): Promise<string> {
  const first = (local[s] ?? []).filter((x) => x <= a).pop();
  const u = `${home}data/tafsir/${slug}/${s}${first ? `-${first}` : ''}.json`;
  if (!files.has(u)) {
    const job = fetch(u).then((r) => { if (!r.ok) throw new Error('تعذر جلب النص'); return r.json(); });
    job.catch(() => files.delete(u));
    files.set(u, job);
  }
  return (await files.get(u)!).find(([f, t]) => f <= a && a <= t)?.[2] ?? '';
}
export function fetchText(src: { version: string; home: string }, slug: string, s: number, a: number, local?: Local): Promise<string> {
  if (local) return localText(src.home, local, slug, s, a);
  const p = `tafsir/${slug}/${s}/${a}.json`;
  if (!cache.has(p)) {
    const urls = [`https://cdn.jsdelivr.net/gh/spa5k/tafsir_api@${src.version}/${p}`, `https://raw.githubusercontent.com/spa5k/tafsir_api/${src.version}/${p}`];
    const job = (async () => {
      for (const u of urls) {
        try { const r = await fetch(u); if (r.ok) return ((await r.json()).text ?? '') as string; if (r.status === 404) return ''; } catch {}
      }
      throw new Error('تعذر جلب النص');
    })();
    job.catch(() => cache.delete(p)); // يُعاد الجلب في المحاولة التالية
    cache.set(p, job);
  }
  return cache.get(p)!;
}

export function renderText(text: string, tashkil: boolean): string {
  const notes: string[] = [];
  let t = text.replace(/\[\[([\s\S]+?)\]\]/g, (_, n) => { notes.push(n.trim()); return `\u0001${notes.length}\u0002`; });
  if (!tashkil) t = t.replace(/(﴿[^﴾]*﴾)|[ً-ْٰ]/g, (m, q) => q ?? '');
  let h = esc(t)
    .replace(/﴿([^﴾]*)﴾/g, '<span class="ku-q">﴿$1﴾</span>')
    .replace(/\u0001(\d+)\u0002/g, (_, n) => `<sup class="ku-fn">(${AR(+n)})</sup>`)
    .replace(/(^|\n)\s*(صفحة [٠-٩]+)\s*(?=\n|$)/g, '$1<span class="ku-pg">$2</span>');
  h = h.split(/\n+/).filter((x) => x.trim()).map((p) => `<p>${p}</p>`).join('');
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
