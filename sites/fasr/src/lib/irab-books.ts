// كتب الإعراب التي يُقرأ نصها متصلًا في صفحتها (components/IrabReader.astro): مواضع أجزائها في /data/، والطبعة المنقول عنها.
import fs from 'node:fs';
import path from 'node:path';
import { books, irabWorks, workVisible, type Book } from './data';

type Part = { dir: string; f: string; t: string }; // مجلد البيانات، والحقل، وعنوانه
type Read = { parts: Part[]; from?: string }; // from: مجلد الكتاب في content، وفيه بيان طبعته ومصدره
export const IRAB_READ: Record<string, Read> = {
  safi_jadwal: { from: 'jadwal', parts: [{ dir: 'jadwal-irab', f: 'irab', t: 'الإعراب' }, { dir: 'jadwal', f: 'sarf', t: 'الصرف' }, { dir: 'jadwal', f: 'bayan', t: 'البلاغة' }, { dir: 'jadwal', f: 'fawaid', t: 'الفوائد' }] },
  darwish_irab: { from: 'darwish', parts: [{ dir: 'kutub/darwish-irab', f: 'irab', t: 'الإعراب' }, { dir: 'kutub/darwish-sarf', f: 'lugha', t: 'اللغة' }, { dir: 'kutub/darwish-bayan', f: 'bayan', t: 'البلاغة' }, { dir: 'kutub/darwish-bayan', f: 'fawaid', t: 'الفوائد' }] },
  daas_irab: { from: 'daas', parts: [{ dir: 'kutub/daas-irab', f: 'irab', t: '' }] },
  ...(irabWorks.tafseel && workVisible('tafseel') ? { tafseel: { parts: [{ dir: 'tafseel', f: '', t: '' }] } } : {}),
};
/** كتب فسر كلها، ومعها «التفصيل» الذي بياناته في content/irab لا في books.json */
export const allBooks: Record<string, Book> = {
  ...books,
  ...(IRAB_READ.tafseel ? { tafseel: { title: irabWorks.tafseel.title, author: irabWorks.tafseel.author, death: null, kind: 'irab', arrangement: 'surah' } } : {}),
};
export function irabMeta(id: string): { edition?: string; source?: string } {
  const d = IRAB_READ[id]?.from;
  return d ? JSON.parse(fs.readFileSync(path.resolve(process.cwd(), 'content', d, '1.json'), 'utf8')).book : {};
}
