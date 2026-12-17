// ملاحظات القارئ الخاصة وتظليله ومجموعات آياته. كلها في المتصفح، وتُزامن مع الحساب (lib/sync.ts يزامن مفاتيح mathaba-).
// ليست «لقط»: لقط فوائد تُنشر، وهذه للقارئ وحده.
//   mathaba-notes: {«س:آ» أو «س:آ:ك»: {t النص، u وقت آخر تعديل}}
//   mathaba-hl:    {«س:آ»: رقم اللون ١..٤}
//   mathaba-coll:  [{id، name، items: [«س:آ»]، u}]
export const HL = ['#FDE68A', '#BBF7D0', '#BFDBFE', '#FBCFE8']; // تظهر للقارئ «لون ١» إلى «لون ٤»
const get = (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch { return d; } };
const put = (k, v) => { localStorage.setItem(k, JSON.stringify(v)); dispatchEvent(new CustomEvent('mathaba:notes')); };

export const notes = () => get('mathaba-notes', {});
export const note = (key) => notes()[key]?.t || '';
export function setNote(key, t) {
  const n = notes(); t = String(t || '').trim().slice(0, 4000);
  if (t) n[key] = { t, u: Date.now() }; else delete n[key];
  put('mathaba-notes', n);
}

export const highlights = () => get('mathaba-hl', {});
export function setHl(key, c) { const h = highlights(); if (c) h[key] = c; else delete h[key]; put('mathaba-hl', h); }

export const colls = () => get('mathaba-coll', []);
export const saveColls = (l) => put('mathaba-coll', l);
export function addTo(id, key, name) {
  const l = colls();
  let c = id ? l.find((x) => x.id === id) : null;
  if (!c) { c = { id: Math.random().toString(36).slice(2, 9), name: name || 'مجموعة', items: [], u: Date.now() }; l.push(c); }
  if (!c.items.includes(key)) c.items.push(key);
  c.u = Date.now(); saveColls(l); return c;
}
export function removeFrom(id, key) { const l = colls(), c = l.find((x) => x.id === id); if (c) { c.items = c.items.filter((k) => k !== key); saveColls(l); } }
export const inColls = (key) => colls().filter((c) => c.items.includes(key));
// رابط مشاركة مجموعة: يحمل اسمها وآياتها (بلا ملاحظات)
export const shareLink = (c, base) => `${location.origin}${base}محفوظاتي/#مجموعة=${encodeURIComponent(JSON.stringify({ name: c.name, items: c.items }))}`;

// تطبيق التظليل وعلامة الملاحظة على كلمات المصحف المعروضة
export function paint(root = document) {
  const h = highlights(), n = notes();
  const noted = new Set(Object.keys(n).map((k) => k.split(':').slice(0, 2).join(':')));
  root.querySelectorAll('.pg .w[data-a]').forEach((w) => {
    const a = w.dataset.a, c = h[a];
    if (c) { w.style.setProperty('--hl', HL[c - 1]); w.classList.add('hl'); } else if (w.classList.contains('hl')) { w.classList.remove('hl'); w.style.removeProperty('--hl'); }
  });
  root.querySelectorAll('.pg .mk[data-a]').forEach((m) => m.classList.toggle('noted', noted.has(m.dataset.a)));
}
