// شريطا يُمن أعلى الصفحة وأسفلها، من القوالب المشتركة مع الأقسام (packages/mushaf/brand/، وتنسيقهما public/brand/yumn.css)
import top from '../brand/top.html?raw';
import foot from '../brand/foot.html?raw';
import sections from '../brand/sections.html?raw';

const fill = (t: string, base: string, current?: string) => {
  let s = sections.trim();
  if (current) s = s.replace(`data-s="${current}"`, `data-s="${current}" aria-current="page"`);
  return t.trim().replace('{SECTIONS}', s).replaceAll('{B}', base);
};

export const yumnTop = (base: string, current?: string) =>
  fill(top, base, current);
// في مثابة يحلّ زرُّ الحساب الكامل (الجرس والدخول، Account.astro) محلَّ رابط «حسابي» البسيط الذي في الأقسام،
// فيُقسم الشريط عنده نصفين يوضع الزر بينهما، ويبقى ترتيب الأدوات واحدًا: البحث، الجرس والحساب، الإعدادات، الليلي.
export const yumnTopParts = (base: string, current?: string) => {
  const [a, rest] = yumnTop(base, current).split('<!--acct-->');
  return [a, rest.split('<!--/acct-->')[1]];
};
export const yumnFoot = (base: string, current?: string) => fill(foot, base, current);
