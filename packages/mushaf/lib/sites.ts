// المواقع الأربعة وروابطها. هذا الملف هو المكان الوحيد الذي تُكتب فيه النطاقات،
// فإذا انتقل موقع إلى نطاق يمن (aaas.sa) يُغيَّر سطره هنا فقط.
export const YAMAN = { name: 'يمن', url: 'https://aaas.sa/' };

// الأقسام المنقولة إلى مثابة تُبنى تحت مسارها فيها (scripts/sections/build.py)، فروابطها داخلية.
const B = import.meta.env.BASE_URL.replace(/\/?$/, '/');

export type Site = {
  id: 'marqum' | 'fasr' | 'maknaz' | 'afnan';
  name: string;
  about: string;
  color: string;
  home: string;
  ayah: string; // قالب رابط الآية: {s} السورة، {a} الآية، {p} صفحة مصحف المدينة
};

export const SITES: Site[] = [
  {
    id: 'marqum', name: 'مرقوم', color: '#8B5A2B',
    about: 'الرسم والضبط والعدّ والمصاحف والوقف والابتداء',
    home: 'https://marqum.aaas.sa/',
    ayah: 'https://marqum.aaas.sa/#v2/{p}/1',
  },
  {
    id: 'fasr', name: 'فسر', color: '#1E40AF',
    about: 'لغة القرآن وتفسيره: الغريب والجذور والإعراب والبلاغة',
    home: `${B}فسر/`,
    ayah: `${B}فسر/آية/{s}/{a}/`,
  },
  {
    id: 'maknaz', name: 'مكنز', color: '#047857',
    about: 'القراءات والتجويد والأداء والمصاحف المسجلة',
    home: 'https://aymanalsoed-beep.github.io/maknaz/',
    ayah: 'https://aymanalsoed-beep.github.io/maknaz/#a/{s}/{a}',
  },
  {
    id: 'afnan', name: 'أفنان', color: '#1F4D3A',
    about: 'علوم القرآن: أسباب النزول والمكي والمدني والناسخ والمنسوخ والمناسبات',
    home: `${B}أفنان/`,
    ayah: `${B}أفنان/سورة/{s}/#a{a}`,
  },
];
