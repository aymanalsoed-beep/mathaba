// «مفرداتي»: كلمات يضيفها القارئ من تبويب «المعنى» في لوحة الكلمة، ويراجعها بالتكرار المتباعد.
// الجدولة على طريقة SM-2 المبسطة: لكل بطاقة فاصل (iv بالأيام) وسهولة (ease)، وتُعرض حين يحل موعدها.
// التخزين في المتصفح (mathaba-vocab) ويُزامن مع الحساب (lib/sync.ts).
//   {«س:آ:ك»: {t الكلمة، m المعنى، src الكتاب، at وقت الإضافة، due YYYY-MM-DD، iv، ease، reps، lapses}}
const KEY = 'mathaba-vocab';
const ymd = (t = new Date()) => `${t.getFullYear()}-${String(t.getMonth() + 1).padStart(2, '0')}-${String(t.getDate()).padStart(2, '0')}`;
const plus = (days) => { const t = new Date(); t.setDate(t.getDate() + days); return ymd(t); };
export const all = () => { try { return JSON.parse(localStorage.getItem(KEY)) || {}; } catch { return {}; } };
const save = (v) => { localStorage.setItem(KEY, JSON.stringify(v)); dispatchEvent(new CustomEvent('mathaba:vocab')); };
export const has = (k) => !!all()[k];
export function add(k, t, m, src) {
  const v = all();
  if (!v[k]) v[k] = { t, m, src: src || '', at: Date.now(), due: ymd(), iv: 0, ease: 2.5, reps: 0, lapses: 0 };
  save(v);
}
export function remove(k) { const v = all(); delete v[k]; save(v); }
export const due = (today = ymd()) => Object.entries(all()).filter(([, c]) => c.due <= today).map(([k, c]) => ({ k, ...c }));
// التقدير: 0 أعِدها، 1 صعبة، 2 حسنة، 3 سهلة
export function grade(k, g) {
  const v = all(), c = v[k]; if (!c) return;
  if (g === 0) { c.lapses++; c.reps = 0; c.iv = 0; c.ease = Math.max(1.3, c.ease - 0.2); c.due = ymd(); }
  else {
    c.reps++;
    c.ease = Math.max(1.3, c.ease + [0, -0.15, 0, 0.15][g]);
    c.iv = c.reps === 1 ? [0, 1, 1, 4][g] : c.reps === 2 ? [0, 3, 6, 8][g] : Math.round(c.iv * (g === 1 ? 1.2 : g === 3 ? c.ease * 1.3 : c.ease));
    c.due = plus(Math.max(1, c.iv));
  }
  save(v);
}
// الفاصل التالي لكل تقدير، لعرضه على الأزرار
export function preview(c) {
  if (c.reps === 0) return [0, 1, 1, 4];
  if (c.reps === 1) return [0, 3, 6, 8];
  return [0, Math.round(c.iv * 1.2), Math.round(c.iv * c.ease), Math.round(c.iv * c.ease * 1.3)];
}
