import fs from 'node:fs';
import path from 'node:path';

export type Surah = { n: number; name: string; ayat: number };
export type MushafToken = [string, string] | [0, string, number]; // [كلمة، رمز] أو [0، رمز، رقم الآية]
export type MushafLine = { t: 's'; s: number } | { t: 'b' } | { t: 'a'; c: number; k: MushafToken[] };

const read = (f: string) => JSON.parse(fs.readFileSync(path.resolve(process.cwd(), 'src/data', f), 'utf8'));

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
export const juzOfPage = (p: number) => { let j = 1; for (let i = 1; i <= 30; i++) if (juzStart[i] <= p) j = i; return j; };
export const hizbOfPage = (p: number) => { let h = 1; for (let i = 1; i <= 60; i++) if (hizbStart[i] <= p) h = i; return h; };

const AR = '٠١٢٣٤٥٦٧٨٩';
export const ar = (n: number | string) => String(n).replace(/\d/g, (d) => AR[+d]);

const BASE = import.meta.env.BASE_URL.replace(/\/$/, '');
export const url = {
  home: () => `${BASE}/`,
  mushaf: (p: number) => `${BASE}/صفحة/${p}/`,
  asset: (p: string) => `${BASE}/${p}`,
  page: (name: string) => `${BASE}/${name}/`,
};
