// ما في مكنز عن قراءات آية، لصفحة الآية داخل مصحف مكنز (?embed=maknaz): لا ملخص ولا «المزيد في مكنز».
// الفرش ثم الأصول على «الشاطبية والدرة» أو «الطيبة»، كلٌّ بقرائه ومصدره وشاهده، ثم القراءات الشاذة والاعتراضات على المتواتر.
// النسبة بحسب المرجع كما في مكنز (sites/maknaz/web/app.js: MATN_SRC وlensSpan وusulOk): نسب مصدره وحده، فإن لم يُدخل
// الموضع منه بعد عُرض ما في غيره بتنبيه. والمرجع المختار هو المحفوظ في مكنز نفسه (maknaz.pm).
import { site, getJSON, esc, ar } from './lenses.js';
import { AYAH } from './hasila.js';

const PM = 'maknaz.pm';
const MARJA = [['sd', 'الشاطبية والدرة'], ['tayyiba', 'الطيبة']];
const SRC = {
  sd: ['البدور الزاهرة', 'الوافي', 'غيث النفع', 'البهجة المرضية'],
  tayyiba: ['النشر', 'شرح النويري على الطيبة'],
};
const MATN = { sd: ['shatibiyya', 'durra'], tayyiba: ['tayyiba'] };
const lens = () => (localStorage.getItem(PM) === 'tayyiba' ? 'tayyiba' : 'sd');
const part = (id) => AYAH.find((x) => x[0] === id)[3];

const name = (x) => {
  if (x.level === 'qari') return x.who === 'خلف' ? 'خلف العاشر' : x.who;
  if (!['الدوري', 'خلف'].includes(x.who) || !x.qari) return x.who;
  return `${x.who} عن ${x.qari === 'أبو عمرو' ? 'أبي عمرو' : x.qari}`;
};
const whoOf = (w) => [...new Set([...w.attrs].sort((x, y) => x.o - y.o).map((x) => name(x) + (x.khulf ? ' بخلف عنه' : '')))].join('، ');

export async function maknazFull(s, a) {
  const H = site.maknaz.home, L = lens(), at = (keys) => keys?.some((k) => k.startsWith(`${s}:${a}:`));
  const [kh, meta, shadh, radd] = await Promise.all([getJSON(`${H}data/khilaf/${s}.json`), getJSON(`${H}data/meta.json`), part('shadh')(s, a).catch(() => ''), part('radd')(s, a).catch(() => '')]);
  if (!kh || !meta) return '<p class="muted">تعذّر جلب القراءات من مكنز. حاول مرة أخرى.</p>';
  const ids = new Set(Object.entries(meta.sources).filter(([, x]) => SRC[L].some((n) => (x.short || '').startsWith(n) || x.title.startsWith(n))).map(([i]) => +i));
  const matn = MATN[L].map((m) => meta.matn[m]);

  const onLens = (wujuh) => {
    const ws = wujuh.map((w) => ({ ...w, attrs: (w.attrs || []).filter((x) => ids.has(x.src)) })).filter((w) => w.attrs.length);
    return ws.length ? { ws, other: false } : { ws: wujuh, other: true };
  };
  const srcOf = (ws) => [...new Set(ws.flatMap((w) => w.attrs.map((x) => `${meta.sources[x.src]?.short || meta.sources[x.src]?.title || ''}${x.page ? `، ${x.vol ? `ج${ar(x.vol)} ` : ''}ص${ar(x.page)}` : ''}`)))].filter(Boolean).join('؛ ');
  // الشواهد من متون المرجع، كل بيت مرة. وبيت آخر السورة في ياءات الإضافة يذكرها جملةً، ورموزه لغيرها فلا تُعرض
  const bayt = (ws) => {
    const seen = new Map();
    for (const w of ws) for (const v of w.shawahid || []) {
      const b = kh.verses[v];
      if (b && matn.includes(b.src) && !seen.has(v)) seen.set(v, { ...b, coll: w.bab === 'ياءات الإضافة' && b.src === meta.matn.shatibiyya && b.no >= 445 });
    }
    return [...seen.values()].sort((x, y) => matn.indexOf(x.src) - matn.indexOf(y.src) || x.no - y.no).map((b) =>
      `<blockquote class="mk-b">${esc(b.sadr)}<br>${esc(b.ajuz)}${!b.coll && b.rumuz?.length ? `<br><small>${b.rumuz.map((r) => `${esc(r.ramz)}: ${esc(r.persons.join(' و'))}${r.khulf ? ' بخلف' : ''}`).join('، ')}</small>` : ''}<br><small>${esc(meta.sources[b.src]?.short || '')}، البيت ${ar(b.no)}</small></blockquote>`).join('');
  };
  // شواهد القاعدة من الأصول قد تطول، فتُطوى إن زادت على بيتين
  const fold = (h) => { const n = h.split('<blockquote').length - 1; return n > 2 ? `<details><summary>الشواهد (${ar(n)})</summary>${h}</details>` : h; };
  const block = (title, wujuh) => {
    const { ws, other } = onLens(wujuh);
    return `<div class="mk-e">${title ? `<p><b>${esc(title)}</b></p>` : ''}<ul class="wujuh">${ws.map((w) =>
      `<li><span class="q">${esc(w.text)}</span>${w.desc ? ` ${esc(w.desc)}` : ''}: <span class="who">${esc(whoOf(w))}</span></li>`).join('')}</ul>` +
      `${other ? `<p class="muted">لم يُدخل هذا الموضع من مصادر ${L === 'sd' ? 'الشاطبية والدرة' : 'الطيبة'} بعد، والنسبة من المصدر المذكور.</p>` : ''}` +
      `<p class="muted">${esc(srcOf(ws))}</p>${title ? fold(bayt(wujuh)) : bayt(wujuh)}</div>`;
  };

  // أصول النشر مستقلة عن أصول الشاطبية والدرة: القاعدة مع مرجعها، ومع الطيبة في باب لم يُدخل من النشر تظهر قاعدة الشاطبية والدرة
  const marja = (r) => (r?.m === 't' ? 'tayyiba' : 'sd');
  const babOf = (r) => (r.wujuh.find((w) => !w.hafs) || r.wujuh[0])?.bab || '';
  const okRule = (r) => marja(r) === L || (L === 'tayyiba' && !(meta.usul_tayyiba || []).includes(babOf(r)));
  const spans = (kh.spans || []).filter((x) => at(x.keys));
  const isFarsh = (x) => x.wujuh.some((w) => w.kind === 'farsh');
  const order = (x) => Math.min(...x.keys.filter((k) => at([k])).map((k) => +k.split(':')[2]));
  const farsh = spans.filter(isFarsh).sort((x, y) => order(x) - order(y)).map((x) => block('', x.wujuh));
  const usul = spans.filter((x) => !isFarsh(x)).map((x) => block(babOf(x), x.wujuh));
  for (const [, tk, keys, , texts] of kh.occ || []) {
    const r = kh.rules?.[tk];
    if (r && at(keys) && okRule(r)) usul.push(block(r.title, r.wujuh.map((w, i) => ({ ...w, text: texts[i] ?? '' }))));
  }

  const none = (t) => `<p class="muted">${t}</p>`;
  return `<div class="src-chips" role="group" aria-label="المرجع">${MARJA.map(([m, t]) => `<button type="button" class="chip" data-mk-pm="${m}" aria-pressed="${m === L}">${t}</button>`).join('')}</div>` +
    `<h4>الفرش</h4>${farsh.join('') || none('لا خلاف في الفرش في هذه الآية.')}` +
    `<h4>الأصول</h4>${usul.join('') || none('لا خلاف في الأصول في هذه الآية.')}` +
    (shadh ? `<h4>القراءات الشاذة</h4>${shadh}` : '') + (radd ? `<h4>الاعتراضات على المتواتر</h4>${radd}` : '');
}
// تبديل المرجع: يُحفظ لمكنز كله، ثم يُعاد رسم اللوح
export const setMarja = (m) => localStorage.setItem(PM, m === 'tayyiba' ? 'tayyiba' : 'sd');
