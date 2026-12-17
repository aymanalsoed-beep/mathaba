// «خططي»: خطط الختمة والورد في مصحف مثابة (غير خطط الحفظ في تعاهد).
// كل خطة نطاق من صفحات المصحف يُقسم أورادًا يومية: إما بعدد أيام، وإما بعدد صفحات كل يوم.
// تُحفظ في المتصفح (mathaba-plans) وتُزامن مع الحساب (lib/sync.ts يزامن كل مفاتيح mathaba-).
// الخطة: {id، name، kind: tilawa|tadabbur، from، to، mode: days|ppd، n (أيام أو صفحات)، start: YYYY-MM-DD،
//          done: {رقم الورد: تاريخ إتمامه}، time: «HH:MM» أو ''، khatmat: عدد الختمات التامة، group: {n، i} في الختمة الجماعية}
export const KEY = 'mathaba-plans';
export const KINDS = { tilawa: 'ختمة تلاوة', tadabbur: 'ختمة تدبر' };
const AR = '٠١٢٣٤٥٦٧٨٩';
export const ar = (n) => String(n).replace(/\d/g, (d) => AR[+d]);
// العدد مع معدوده: cnt(3، ['يوم'، 'يومان'، 'أيام'، 'يومًا']) = «٣ أيام»
export const cnt = (n, [one, two, few, many]) => (n === 1 ? `${one} واحد` : n === 2 ? two : `${ar(n)} ${n % 100 >= 3 && n % 100 <= 10 ? few : many}`);
export const ymd = (t = new Date()) => `${t.getFullYear()}-${String(t.getMonth() + 1).padStart(2, '0')}-${String(t.getDate()).padStart(2, '0')}`;
const dayNo = (s) => { const [y, m, d] = s.split('-').map(Number); return Math.round(Date.UTC(y, m - 1, d) / 864e5); };

export const all = () => { try { return JSON.parse(localStorage.getItem(KEY)) || []; } catch { return []; } };
export const saveAll = (list) => { localStorage.setItem(KEY, JSON.stringify(list)); dispatchEvent(new CustomEvent('mathaba:plans')); };
export const update = (id, f) => { const list = all(); const p = list.find((x) => x.id === id); if (p) { f(p); saveAll(list); } return p; };

// أوراد الخطة: [من صفحة، إلى صفحة]
export function portions(p) {
  const total = p.to - p.from + 1, out = [];
  if (p.mode === 'ppd') {
    for (let a = p.from; a <= p.to; a += p.n) out.push([a, Math.min(p.to, a + p.n - 1)]);
  } else {
    const n = Math.max(1, Math.min(p.n, total));
    for (let k = 0; k < n; k++) out.push([p.from + Math.floor((k * total) / n), p.from + Math.floor(((k + 1) * total) / n) - 1]);
  }
  return out;
}

// حال الخطة اليوم: الورد الحالي (أول ورد لم يتم)، وما ينبغي إتمامه إلى اليوم، والتأخر، والسلسلة
export function status(p, today = ymd()) {
  const list = portions(p), done = p.done || {};
  const count = list.filter((_, k) => done[k]).length;
  const day = dayNo(today) - dayNo(p.start); // ٠ = يوم البداية
  const due = day < 0 ? 0 : Math.min(list.length, day + 1);
  const cur = list.findIndex((_, k) => !done[k]);
  const days = new Set(Object.values(done));
  let streak = 0;
  for (let d = dayNo(today) - (days.has(today) ? 0 : 1); ; d--) {
    const t = new Date(d * 864e5), s = `${t.getUTCFullYear()}-${String(t.getUTCMonth() + 1).padStart(2, '0')}-${String(t.getUTCDate()).padStart(2, '0')}`;
    if (!days.has(s)) break; streak++;
  }
  return {
    list, count, total: list.length, cur, finished: cur < 0, started: day >= 0,
    late: Math.max(0, Math.min(due - 1, list.length) - count), // أوراد الأيام الماضية التي لم تتم
    left: Math.max(0, list.length - Math.max(day, 0)),
    pct: Math.round((count / list.length) * 100), doneToday: days.has(today), streak,
  };
}

// خطة جديدة من مدخلات النموذج
export function make(o) {
  return { id: Math.random().toString(36).slice(2, 9), name: o.name || 'ختمة', kind: o.kind || 'tilawa', from: o.from, to: o.to,
    mode: o.mode || 'days', n: Math.max(1, o.n || 30), start: o.start || ymd(), done: {}, time: o.time || '', khatmat: 0, group: o.group || null };
}

// الختمة الجماعية: يُقسم النطاق بين n من المشاركين، ولكل واحد نصيب i
export function share(from, to, n, i) {
  const total = to - from + 1;
  return [from + Math.floor((i * total) / n), from + Math.floor(((i + 1) * total) / n) - 1];
}

// رابط الدعوة إلى خطة (أو ختمة جماعية): يحمل الخطة بلا تقدّم صاحبها
export function invite(p, base) {
  const g = p.group ? { n: p.group.n, from: p.group.from, to: p.group.to } : null;
  const o = { name: p.name, kind: p.kind, from: g ? g.from : p.from, to: g ? g.to : p.to, mode: p.mode, n: p.n, start: p.start, g };
  return `${location.origin}${base}خططي/#انضم=${encodeURIComponent(JSON.stringify(o))}`;
}
