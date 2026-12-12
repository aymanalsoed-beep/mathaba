import fs from 'node:fs';
import path from 'node:path';
import { books, ar, url } from './data';

// المكتبة: نصوص كتب المصادر كاملة (content/library/<key>/)، ينزّلها scripts/fetch_books.py.
// لكل كتاب صفحة واحدة (/كتاب/<key>/) فيها فهرسه وقارئه؛ والصفحة برابط ثابت بترقيم الطبعة: /كتاب/<key>/#ج<الجزء>/ص<الصفحة>
// يقرأ القارئ نص الصفحة من /data/lib/<key>/<الجزء>-<القطعة>.json (كل قطعة CHUNK صفحة)، فلا يُبنى ملف لكل صفحة.
// والروابط القديمة /كتاب/<key>/ج<الجزء>/ص<الصفحة>/ تحوّلها صفحة 404 إلى الرابط الجديد.

export type LibPage = { p: string; t: string };
export type LibVolume = { v: string; n: number; first: string; last: string };
export type LibToc = { t: string; l: number; v: string; p: string };
export type LibMeta = { key: string; lib: number; name: string; info: string; volumes: LibVolume[]; toc: LibToc[]; pages: number; source: string; fetched: string };

const DIR = path.join(process.cwd(), 'content', 'library');
export const library: LibMeta[] = fs.existsSync(DIR)
  ? fs.readdirSync(DIR).filter((k) => fs.existsSync(path.join(DIR, k, 'meta.json')))
      .map((k) => JSON.parse(fs.readFileSync(path.join(DIR, k, 'meta.json'), 'utf8')) as LibMeta)
      .filter((m) => books[m.key])
      .sort((a, b) => (books[a.key].death ?? 9999) - (books[b.key].death ?? 9999))
  : [];
export const libByKey = new Map(library.map((m) => [m.key, m]));

const volCache = new Map<string, LibPage[]>();
export function volume(key: string, v: string): LibPage[] {
  const id = `${key}/${v}`;
  if (!volCache.has(id)) volCache.set(id, JSON.parse(fs.readFileSync(path.join(DIR, key, `${v}.json`), 'utf8')));
  return volCache.get(id)!;
}
/** هل الصفحة موجودة في نص الكتاب المُدخل؟ */
const pageSets = new Map<string, Set<string>>();
export function hasPage(key: string, v: string, p: string): boolean {
  const m = libByKey.get(key);
  if (!m || !m.volumes.some((x) => x.v === v)) return false;
  const id = `${key}/${v}`;
  if (!pageSets.has(id)) pageSets.set(id, new Set(volume(key, v).map((x) => x.p)));
  return pageSets.get(id)!.has(p);
}

const BASE = url.home();
export const libUrl = {
  index: () => `${BASE}كتاب/`,
  book: (key: string) => `${BASE}كتاب/${key}/`,
  page: (key: string, v: string, p: string) => `${BASE}كتاب/${key}/#ج${v}/ص${p}`,
  data: (key: string, f: string) => `${BASE}data/lib/${key}/${f}.json`,
};

/** عدد الصفحات في كل ملف من ملفات القارئ. */
export const CHUNK = 50;
/** ملفات القارئ لكتاب: ملف لكل CHUNK صفحة من كل جزء، اسمه <الجزء>-<رقم القطعة>. */
export function chunks(m: LibMeta) {
  return m.volumes.flatMap(({ v }) => {
    const all = volume(m.key, v), out: { f: string; pages: LibPage[] }[] = [];
    for (let i = 0; i * CHUNK < all.length; i++) out.push({ f: `${v}-${i}`, pages: all.slice(i * CHUNK, (i + 1) * CHUNK) });
    return out;
  });
}

/** الأرقام المشرقية إلى غربية: «ج٢/ص١٠٦» = «ج2/ص106». */
const western = (s: string) => s.replace(/[٠-٩]/g, (d) => String('٠١٢٣٤٥٦٧٨٩'.indexOf(d)));

/**
 * يحوّل موضع النقل (loc) إلى رابط صفحته في القارئ، إن كان الكتاب مُدخلًا والصفحة موجودة.
 * الصيغ: «ج2/ص106»، «ج30/ص407-408»، «ج8-ب/ص7»، «ص45» (كتاب ذو جزء واحد).
 * يضاف إليه أول كلمات النقل (?q=) فيظلّلها القارئ في الصفحة.
 */
export function locHref(key: string, loc?: string, quote?: string): string | undefined {
  const m = libByKey.get(key);
  if (!m || !loc) return;
  const x = western(loc).match(/^(?:ج\s*([^/]+?)\s*\/\s*)?ص\s*(\d+)/);
  if (!x) return;
  const v = x[1] ?? (m.volumes.length === 1 ? m.volumes[0].v : undefined);
  if (!v || !hasPage(key, v, x[2])) return;
  const h = libUrl.page(key, v, x[2]);
  const words = quote?.replace(/[«»…"]/g, ' ').trim().split(/\s+/).slice(0, 5).join(' ');
  return words ? h.replace('#', `?q=${encodeURIComponent(words)}#`) : h;
}

export const volName = (m: LibMeta, v: string) => m.volumes.length === 1 ? '' : `ج${ar(v)}`;
export const locName = (m: LibMeta, v: string, p: string) => `${m.volumes.length === 1 ? '' : `ج${ar(v)}/`}ص${ar(p)}`;
