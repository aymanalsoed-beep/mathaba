import fs from 'node:fs';
import path from 'node:path';

export type Surah = { n: number; name: string; ayat: number };
export type MushafToken = [string, string] | [0, string, number]; // [كلمة، رمز] أو [0، رمز، رقم الآية]
export type MushafLine = { t: 's'; s: number } | { t: 'b' } | { t: 'a'; c: number; k: MushafToken[] };

// المصحف الواحد لمثابة وأقسامها: بيانات الصفحات والسور هنا، ونص الكلمات من النواة (data/core/words.tsv).
const DIR = path.resolve(process.cwd(), 'packages/mushaf/data');
const read = (f: string) => JSON.parse(fs.readFileSync(path.join(DIR, f), 'utf8'));

export const surahs: Surah[] = read('surahs.json');
export const surahByNum = new Map(surahs.map((s) => [s.n, s]));

// صفحات مصحف المدينة (طبعة 1421هـ، 604 صفحات)، من بيانات QUL في مستودع مرقوم.
const MP = read('mushaf-pages.json') as {
  edition: string; pages: { p: number; l: MushafLine[] }[];
  surah_start: Record<number, number>; juz_start: Record<number, number>; hizb_start: Record<number, number>;
  word_page: Record<string, number>;
};
export const mushafPages = MP.pages;
export const mushafEdition = MP.edition;
export const surahStart = MP.surah_start;
export const juzStart = MP.juz_start;
export const hizbStart = MP.hizb_start;
export const wordPage = MP.word_page;
export const pageOfAyah = (s: number, a: number) => wordPage[`${s}:${a}:1`];

// نص كل آية بمصحف حفص من النواة: المعرّف المشترك سورة:آية:كلمة
export const ayahText = new Map<string, string>();
for (const line of fs.readFileSync(path.resolve(process.cwd(), 'data/core/words.tsv'), 'utf8').split('\n').slice(1)) {
  if (!line) continue;
  const [key, , , text] = line.split('\t');
  const a = key.slice(0, key.lastIndexOf(':'));
  ayahText.set(a, ayahText.has(a) ? `${ayahText.get(a)} ${text}` : text);
}
// أوائل أرباع الأحزاب الـ240 (سورة:آية)، مستخرجة من مرقوم بـ scripts/core/quarters.py
export const quarters: string[] = read('quarters.json');
export const quarterOfAyah = new Map(quarters.map((k, i) => [k, i + 1]));
// اسم الربع كما في هامش المصحف: «الحزب ٣» أو «¼ الحزب ٣»، ومع أول الجزء رقمه
export const quarterLabel = (q: number) => {
  const h = Math.floor((q - 1) / 4) + 1, r = (q - 1) % 4;
  return (r ? ['', '¼', '½', '¾'][r] + ' ' : '') + `الحزب ${ar(h)}`;
};
// مواضع السجود الخمسة عشر في مصحف المدينة
export const sajdas = ['7:206', '13:15', '16:50', '17:109', '19:58', '22:18', '22:77', '25:60', '27:26', '32:15', '38:24', '41:38', '53:62', '84:21', '96:19'];
// السور المدنية كما في عناوين مصحف المدينة، وما سواها مكي
export const madani = new Set([2, 3, 4, 5, 8, 9, 13, 22, 24, 33, 47, 48, 49, 55, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 76, 98, 99, 110]);
export const juzOfPage = (p: number) => { let j = 1; for (let i = 1; i <= 30; i++) if (juzStart[i] <= p) j = i; return j; };
export const hizbOfPage = (p: number) => { let h = 1; for (let i = 1; i <= 60; i++) if (hizbStart[i] <= p) h = i; return h; };

const AR = '٠١٢٣٤٥٦٧٨٩';
export const ar = (n: number | string) => String(n).replace(/\d/g, (d) => AR[+d]);

const BASE = import.meta.env.BASE_URL.replace(/\/$/, '');
export const url = {
  home: () => `${BASE}/`,
  mushaf: (p: number) => `${BASE}/صفحة/${p}/`,
  // صفحة الآية الدائمة، وفيها ألواح الأقسام الأربعة: /2/255/ (والقسم بعد #: /2/255/#فسر)
  ayah: (s: number, a: number) => `${BASE}/${s}/${a}/`,
  // الآية في المصحف: /صفحة/42/#2:255
  inMushaf: (s: number, a: number) => `${BASE}/صفحة/${pageOfAyah(s, a)}/#${s}:${a}`,
  asset: (p: string) => `${BASE}/${p}`,
  page: (name: string) => `${BASE}/${name}/`,
};
