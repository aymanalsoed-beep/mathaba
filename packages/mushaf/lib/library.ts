// مكتبة مثابة: الكتب والأبحاث والرسائل مقسّمة على العلوم. كل علم ملف واحد: data/library/<العلم>.json.
// ملفات PDF لا تدخل المستودع: تُحفظ في التخزين السحابي باسم <العلم>/<رقم الرسالة>.pdf، ورابطه FILES_BASE.
export type LibFile = { msg: number; size: number; label?: string };
export type LibItem = {
  id: string; title: string; author: string | null;
  author_check?: string; // اسم يحتاج إلى تحقق، لا يُعرض
  kind: keyof typeof KINDS; topic: string;
  publish: boolean; // true: يُنشر ملفه، false: بطاقة تعريف بلا ملف
  status: 'draft' | 'review' | 'published';
  files: LibFile[];
};
export type LibSection = { id: string; name: string; topics: { id: string; name: string }[]; source: string; items: LibItem[] };

export const KINDS = {
  kitab: 'كتاب', turath: 'كتاب تراثي', bahth: 'بحث', risala: 'رسالة جامعية', nazm: 'منظومة', makhtut: 'مخطوط', talimi: 'مادة تعليمية',
};

// مخزن mathaba-library في Cloudflare R2. وعلم جديد لا يُضاف إلى data/library قبل رفع ملفاته.
export const FILES_BASE = 'https://library.aaas.sa';

const ORDER = ['rasm'];
const files = import.meta.glob<LibSection>('../../../data/library/*.json', { eager: true, import: 'default' });
export const library: LibSection[] = Object.values(files).sort((a, b) => ORDER.indexOf(a.id) - ORDER.indexOf(b.id));

export const fileUrl = (s: LibSection, i: LibItem, f: LibFile) => (FILES_BASE && i.publish ? `${FILES_BASE}/${s.id}/${f.msg}.pdf` : null);
