'use strict';
// مكنز: المصحف التفاعلي. البيانات كلها ملفات JSON ثابتة يولّدها scripts/build_site.py من القاعدة.
const $ = s => document.querySelector(s);
const arS = s => String(s).replace(/\d/g, d => '٠١٢٣٤٥٦٧٨٩'[d]);
const ar = n => n == null ? '' : arS(n);
const esc = s => String(s ?? '').replace(/[&<>"]/g, c => ({'&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;'}[c]));
const REPO = 'https://github.com/aymanalsoed-beep/maknaz';
const GRADE = {mutawatir: 'متواترة', sahih: 'صحيحة', shadhdh: 'شاذة'};
const MODE = {qara: 'قرأ به', ruwiya: 'رُوي عنه', nusiba: 'نُسب إليه'};
const KIND = {farsh: ['فرش', 'f'], usul: ['أصول', 'u']};
// درجات الوقف بمصطلح مصادرها، وعلامات المصحف
const WAQF = {kamil: 'كامل', tam: 'تام', kafi: 'كافٍ', hasan: 'حسن', salih: 'صالح', jaiz: 'جائز', mafhum: 'مفهوم', waqf: 'وقف',
  naqis: 'ناقص', qabih: 'قبيح', la_waqf: 'لا يوقف عليه', lazim: 'لازم', mamnu: 'ممنوع', wasl_awla: 'الوصل أولى', waqf_awla: 'الوقف أولى', muanaqa: 'معانقة'};
const WAQF_NO = new Set(['naqis', 'qabih', 'la_waqf', 'mamnu']);

let META;
const S = {page: 1, sel: null, view: 'mushaf', matn: 'shatibiyya', picks: ['shatibiyya:10'], tariq: null, mode: 's', all: true, pm: localStorage.getItem('maknaz.pm') || 'sd'};
const MATN = {shatibiyya: 'الشاطبية', durra: 'الدرة', tayyiba: 'الطيبة'};
const MATN_TARIQ = {shatibiyya: 'طريق الشاطبية (التيسير للداني)', durra: 'طريق الدرة (تحبير التيسير)'};
// المختارون: كل اختيار رواية من متن (الشاطبية أو الدرة أو الطيبة)، وتجتمع اختيارات المتون كلها،
// ولو تكرر الراوي في أكثر من متن. واختيار القارئ يختار راوييه
const pk = (m, id) => `${m}:${id}`;
const SEL = () => S.picks.map(x => { const [m, id] = x.split(':'); const r = META.riwayat.find(y => y.id === +id); return r && {...r, m}; }).filter(Boolean);
const RIDS = () => [...new Set(SEL().map(r => r.id))];
// مصحف العرض وعدّه بحسب أمصار المختارين: إن اجتمعوا على مِصر واحد فمصحفه وعدّه،
// وإن اختلفت أمصارهم، أو لم يُختر أحد، فالمصحف الكوفي (حفص) وعدّه، وتُعلَّم مواضع خلافهم
const MISR = {'نافع': 'madani', 'أبو جعفر': 'madani', 'ابن كثير': 'makki', 'أبو عمرو': 'basri', 'يعقوب': 'basri',
  'ابن عامر': 'shami', 'عاصم': 'kufi', 'حمزة': 'kufi', 'الكسائي': 'kufi', 'خلف': 'kufi'};
const MISR_NAME = {madani: 'المدني', makki: 'المكي', basri: 'البصري', shami: 'الشامي', kufi: 'الكوفي'};
const MISR_DEFAULT = {madani: 'قالون', makki: 'البزي', basri: 'الدوري', shami: 'حفص', kufi: 'حفص'};  // مصحف المِصر إن لم يكن للمختار مصحف
const COUNT_NAME = {1: 'المدني الأول', 2: 'المدني الأخير', 3: 'المكي', 4: 'الشامي', 5: 'البصري', 6: 'الكوفي'};
const COUNT_OF = (m, sel) => m === 'madani' ? (sel.every(x => x.qari === 'أبو جعفر') ? 1 : 2) : {makki: 3, basri: 5, shami: 4, kufi: 6}[m];
function MUSHAF() {
  const sel = META.riwayat.filter(r => RIDS().includes(r.id)), misrs = new Set(sel.map(r => MISR[r.qari] || 'kufi'));
  const hafs = META.riwayat.find(r => r.rawi === 'حفص');
  // مصحف التجويد لحفص وحده، بخط الصفحة الملوّن؛ وكذا المصحف الجامع: نص حفص مهما اختير من الرواة
  if (S.tajweed || HAFS_MODE()) return {r: hafs, count: 6, glyph: true, misr: 'kufi', mixed: false};
  // راوٍ واحد ليس لروايته مصحف مطبوع: نصه مركّب من مواضع خلافه (tarkib.js)، في عرض المصحف وحده
  if (S.view === 'mushaf' && sel.length === 1 && !sel[0].ed) {
    const m = MISR[sel[0].qari] || 'kufi';
    return {r: {...sel[0], font: Tarkib.FONT, tk: true}, count: COUNT_OF(m, sel), glyph: false, misr: m, mixed: false};
  }
  if (misrs.size !== 1) return {r: hafs, count: 6, glyph: true, misr: 'kufi', mixed: sel.length > 0};
  const m = [...misrs][0];
  const def = META.riwayat.find(x => x.rawi === MISR_DEFAULT[m] && x.ed);
  let r = m === 'shami' ? hafs : sel.find(x => x.id === def.id) || sel.find(x => x.ed) || def;
  const count = COUNT_OF(m, sel);
  return {r, count, glyph: r.ed === 1 && count === 6, misr: m, mixed: false};
}
// مصحف العرض (قائمة «المصاحف»): h المصحف الجامع (نص حفص، وعلامتا الفرش المتواتر والشاذ، والقراءات بجانبه: hamish.js)، q مصاحف الروايات، tj التجويد.
// ولا أثر له خارج عرض المصحف: التحضير ومصحف الجمع وصفحة الآية تتبع اختياراتها
const MODES = ['h', 'q', 'tj'];
const HAFS_MODE = () => S.view === 'mushaf' && S.mode === 'h';
// الهامش يأخذ موضع الوجه الثاني. وشرط العرض يُكتب في مواضعه الثلاثة بلفظه: يبدّله بناء مثابة (scripts/sections/build.py)
const ONE = () => S.view === 'mushaf' && (S.mode === 'h' || (S.mode === 'q' && S.picks.length < 2));
// مصحف راوٍ واحد على الطيبة (العشر الكبرى): بجانبه ما زادته له
const RW_TAY = () => S.view === 'mushaf' && S.mode === 'q' && S.picks.length === 1 && S.picks[0].startsWith('tayyiba:');
const RW = () => { const M = MUSHAF(); return {...M.r, count: M.count}; };
const rwName = r => `${r.rawi} عن ${r.qari}`;
const spanOf = new Map();  // المعرّف -> موضع الخلاف (الفرش أولى)
const spansOf = new Map();  // المعرّف -> مواضع الخلاف كلها فيه: فرش وأصول (كلمة فيها إدغام كبير وصلة ميم جمع معًا)
function addSpan(k, sp) {
  spanOf.set(k, sp);
  const a = spansOf.get(k) || [];
  if (!a.some(x => x.id === sp.id)) a.push(sp);
  spansOf.set(k, a);
}
const waqfOf = new Map();  // المعرّف -> موضع وقف يتغير حكمه بالقراءة
// هل يختلف حكم الوقف على الكلمة بين المختارين، أو بينهم وبين حفص: بصمة كل رواية = أحكام المصادر التي تشملها
function waqfDiffers(k) {
  const pt = waqfOf.get(k);
  if (!pt || !S.picks.length) return false;
  const sig = rid => pt.j.filter(j => !j.r || j.r.includes(rid)).map(j => j.src + ':' + j.g).join();
  const hafs = META.riwayat.find(r => r.rawi === 'حفص')?.id, sigs = new Set(RIDS().map(sig));
  return sigs.size > 1 || !sigs.has(sig(hafs));
}
// هل الوجه منسوب إلى الرواية المختارة: إلى راويها، أو إلى قارئها كله
// ومع الطيبة إن اختير طريق: تُستبعد النسبة إلى طريق آخر (يُقبل الطريق نفسه وأصله وفروعه)
// الطريق يُختار حين يكون في الطيبة راوٍ واحد مختار
const oneRid = () => { const t = SEL().filter(r => r.m === 'tayyiba'); return t.length === 1 ? t[0].id : null; };
function tariqLine(id) { const t = (META.turuq[oneRid()] || []), out = []; let x = t.find(y => y.id === id); while (x) { out.push(x.id); x = t.find(y => y.id === x.parent); } return out; }
const tariqOk = (a, r) => !(r.m === 'tayyiba' && S.tariq && oneRid() && a.tid) || tariqLine(S.tariq).includes(a.tid) || tariqLine(a.tid).includes(S.tariq);
const forRiwaya = (a, r) => (a.rid === r.id || (a.level === 'qari' && a.who === r.qari)) && tariqOk(a, r);
// مصادر النسبة بحسب المتن (المرجع): «البدور الزاهرة» للشاطبية والدرة في الفرش، وفي الأصول شرحاهما «الوافي» و«البهجة المرضية»،
// و«النشر» للطيبة. فيُعرف من مصدر النسبة أي مرجع تتبعه
const MATN_SRC = {shatibiyya: ['البدور الزاهرة', 'الوافي', 'غيث النفع'], durra: ['البدور الزاهرة', 'البهجة المرضية'], tayyiba: ['النشر', 'شرح النويري على الطيبة']};
const srcIds = m => m === 'sd' ? [...new Set([...srcIds('shatibiyya'), ...srcIds('durra')])]
  : Object.entries(META.sources).filter(([, x]) => MATN_SRC[m].some(n => (x.short || '').startsWith(n) || x.title.startsWith(n))).map(([i]) => +i);
// مرجع لوحة الكلمة: «الشاطبية والدرة» (sd) أو «الطيبة»، يختاره القارئ من أعلى اللوحة ويُحفظ له
const LENS = () => S.pm === 'tayyiba' ? 'tayyiba' : 'sd';
const LENS_MATN = () => LENS() === 'tayyiba' ? ['tayyiba'] : ['shatibiyya', 'durra'];
// الموضع كما يراه متن: نسب مصدره وحده، فإن لم يُدخل منه شيء عُرض ما في غيره
function lensSpan(sp, m = S.matn) {
  const ids = srcIds(m);
  const wujuh = sp.wujuh.map(w => ({...w, attrs: w.attrs.filter(a => ids.includes(a.src))})).filter(w => w.attrs.length);
  return wujuh.length ? {...sp, wujuh, other: false} : {...sp, other: true};
}
// نسبة تخص المختار r (بمتنه): من مصدر متنه، إلا إن لم يُدخل الموضع منه بعد
// أصول النشر مستقلة عن أصول الشاطبية والدرة: قاعدة الأصول تظهر مع مرجعها وحده؛ ومع «الطيبة» في باب لم يُدخل من النشر بعد
// تظهر قاعدة الشاطبية والدرة مع تنبيه. الفرش (وما لا قاعدة له) يظهر مع المرجعين
const usulOk = (sp, lens) => !sp.marja || (lens === 'tayyiba'
  ? sp.marja === 'tayyiba' || !(META.usul_tayyiba || []).includes(babOf(sp)) : sp.marja === 'sd');
const okFor = (a, r, sp) => forRiwaya(a, r) && (lensSpan(sp, r.m).other || srcIds(r.m).includes(a.src));
const wajhOf = (sp, r) => !usulOk(sp, r.m === 'tayyiba' ? 'tayyiba' : 'sd') ? [] : sp.wujuh.filter(w => w.attrs.some(a => okFor(a, r, sp)));
// هل في الكلمة خلاف يخص المختارين: يخالف أحدهم حفصًا، أو يختلفون فيما بينهم
const differs = k => (spansOf.get(k) || []).some(spanDiffers);
function spanDiffers(sp) {
  if (!sp) return false;
  if (!S.picks.length) return false;  // لم يُختر أحد: حفص بلا علامات
  const reads = new Set();
  for (const r of SEL()) {
    const mine = wajhOf(sp, r);
    if (!mine.length) continue;
    if (mine.some(w => !w.hafs)) return true;
    reads.add(mine.map(w => w.id).join(','));
  }
  return reads.size > 1;
}
const TKT = new Map();  // نص الراوي المركّب: «رقم الراوي:المعرّف» -> نص الكلمة، يُملأ لسور الصفحة قبل رسمها
const textOf = (w, r) => {
  if (r.tk) return w.k ? (t => t === '' ? null : t ?? w.h)(TKT.get(`${r.id}:${w.k}`)) : null;
  if (!r.ed || r.ed === 1) return w.h;
  if (w.t && r.ed in w.t) return w.t[r.ed] === 0 ? null : w.t[r.ed];
  return w.h;
};
const cache = {};
const fonts = {}, READY = new Set();
const words = new Map();  // المعرّف -> {h, x}

const getJSON = url => cache[url] ||= fetch(url).then(r => r.ok ? r.json() : null).catch(() => null);
const pageData = n => getJSON(`data/pages/${n}.json`);
const ayatOf = s => getJSON(`data/ayat/${s}.json`);
// مواضع الأصول المطّردة تأتي مضغوطة (قالب لكل قاعدة، وأرقام الموضع وأوجهه ونصوصها) فتُبسط مواضعَ كغيرها،
// وتُقدَّم على الفرش حتى يغلب الفرشُ في spanOf إذا اشتركا في كلمة
const KH = {};
const khilafOf = s => !META.khilaf_surahs.includes(s) ? Promise.resolve(null) : KH[s] ||= getJSON(`data/khilaf/${s}.json`).then(d => {
  if (d?.occ) {
    const us = d.occ.map(([id, r, keys, ids, texts]) => ({id, keys, notes: null, rule: r, marja: d.rules[r].m === 't' ? 'tayyiba' : 'sd',
      wujuh: d.rules[r].wujuh.map((w, i) => ({...w, id: ids[i], text: texts[i]}))}));
    d.spans = [...us, ...d.spans]; delete d.occ;
  }
  return d;
});
const surahName = s => META.surahs[s - 1].name;
// أحكام التجويد لحفص: لكل سورة كلماتها التي فيها حكم بنصها مقطّعًا [[نص، رقم الحكم أو 0]...]
const tajOf = s => META.tajweed ? getJSON(`data/tajweed/${s}.json`) : Promise.resolve(null);
const tjRule = id => META.tajweed?.find(r => r.id === id);
const tjWord = (segs, only) => segs.map(([t, id]) => id && (!only || id === only) ? `<span style="color:${tjRule(id).color}">${esc(t)}</span>` : esc(t)).join('');
// طبقة التجويد في لوحة الكلمة، حكمًا حكمًا: لكل حكم الرواة المختارون مجموعين بوجههم، وتحته شاهده
// (بيت التحفة لأصل الحكم، وأبيات المرجع المختار لما اختلفوا فيه، ثم نص التيسير والتحبير في الباب).
// المتفق عليه من نص حفص الموسوم (QUL)؛ والمختلف فيه من مواضع الأصول على الكلمة، وهو يحل محل حكم حفص المقابل.
// بلا مختارين: أحكام حفص وحدها
const TJ_BAB = ['المد والقصر', 'نقل حركة الهمزة إلى الساكن قبلها', 'أحكام النون الساكنة والتنوين', 'الإدغام الكبير', 'حروف قربت مخارجها',
  'ذال إذ', 'دال قد', 'تاء التأنيث', 'لام هل وبل', 'الراءات', 'اللامات'];
const TJ_SAKIN = ['ذال إذ', 'دال قد', 'تاء التأنيث', 'لام هل وبل', 'حروف قربت مخارجها', 'أحكام النون الساكنة والتنوين'];
const TJ_OVER = {madda_obligatory_monfasel: /المنفصل/, madda_obligatory_mottasel: /المتصل/, madda_permissible: /اللين/, idgham_ghunnah: /النون الساكنة/, ikhafa: /النون الساكنة/,
  raa_tafkhim: /الراء/, raa_tarqiq: /الراء/, raa_jawaz: /الراء/};
const rawiName = r => r.rawi === 'خلف' && r.qari === 'حمزة' ? 'خلف عن حمزة' : r.rawi;
const spanTitle = (sp, d) => (sp.rule != null && d?.rules?.[sp.rule]?.title) || (sp.wujuh.find(w => !w.hafs) || sp.wujuh[0])?.bab || 'أصل';
async function tajweedHTML(k, spans = [], d = null, sel = []) {
  const segs = (await tajOf(surahOfKey(k)))?.[k] || [];
  const hafs = [...new Set(segs.map(x => x[1]).filter(Boolean))].map(tjRule).filter(Boolean);
  const usul = sel.length ? spans.filter(sp => !sp.wujuh.some(w => w.kind === 'farsh') && TJ_BAB.includes((sp.wujuh.find(w => !w.hafs) || sp.wujuh[0])?.bab)) : [];
  if (!hafs.length && !usul.length) return '';
  const ms = LENS_MATN(), msrc = ms.map(m => META.matn[m]);
  const left = new Set(usul), items = [];
  for (const r of hafs) {
    const sp = TJ_OVER[r.cls] && usul.find(x => left.has(x) && TJ_OVER[r.cls].test(spanTitle(x, d)));
    if (sp) { left.delete(sp); items.push({sp, r}); } else items.push({r});
  }
  for (const sp of usul) if (left.has(sp)) items.push({sp});
  let h = `<div class="lay tjl"><h3>التجويد <small class="muted">${sel.length ? 'للرواة المختارين' : 'رواية حفص'}</small></h3>`;
  for (const {sp, r} of items) {
    if (!sp) {
      h += `<div class="tjr"><div><a href="#j/${r.id}"><b>${esc(r.title)}</b></a>${sel.length ? ' <span class="muted">للجميع</span>' : ''}</div><p>${esc(r.rule)}</p>
        <div class="tjsh">${r.verses.map(b => baytHTML(b)).join('')}</div></div>`;
      continue;
    }
    // الرواة المختارون مجموعين بأوجههم في الموضع
    const groups = new Map();
    for (const x of sel) {
      const ws = wajhOf(sp, x), key = ws.map(w => w.id).join(',');
      const t = ws.length ? ws.map(w => (w.desc || w.text).replace(/^ب(?=\S)/, '')).join('، أو ') : 'لم يُدخل وجهه بعد';
      if (!groups.has(key)) groups.set(key, {t, who: []});
      groups.get(key).who.push(rawiName(x));
    }
    const vs = new Set();
    for (const x of sel) for (const w of wajhOf(sp, x)) w.shawahid.forEach(v => vs.add(v));
    const here = [...vs].map(v => d.verses[v]).filter(b => b && msrc.includes(b.src)).sort((x, y) => msrc.indexOf(x.src) - msrc.indexOf(y.src) || x.no - y.no);
    // نص الباب من التيسير والتحبير، إلا أبواب «الإظهار والإدغام للحروف السواكن»: أول الباب فيها عن «إذ» لا عن الحكم نفسه
    const bab = (sp.wujuh.find(w => !w.hafs) || sp.wujuh[0])?.bab;
    const nus = LENS() === 'sd' && !TJ_SAKIN.includes(bab) ? await babNus(sp) : '';
    h += `<div class="tjr"><div><b>${esc(r ? (r.cls.startsWith('raa_') ? 'الراء' : r.title) : spanTitle(sp, d))}</b></div>
      <ul class="tjg">${[...groups.values()].map(g => `<li>${esc([...new Set(g.who)].join(' و'))}: ${esc(g.t)}</li>`).join('')}</ul>
      <div class="tjsh">${(r?.verses || []).map(b => baytHTML(b)).join('')}${here.map(b => baytHTML(b)).join('')}${nus}
      ${!here.length ? `<p class="note">لم يُدخل بعد شاهد هذا الحكم من ${ms.map(m => MATN[m]).join(' ولا ')}.</p>` : ''}</div></div>`;
  }
  if (sel.length && spans.some(sp => isFarsh(sp) && sel.some(r => wajhOf(sp, r).some(w => !w.hafs))))
    h += '<p class="note">الأحكام المتفق عليها هنا على لفظ حفص؛ ومن قرأ في الفرش بغيره فأحكامه على لفظ قراءته.</p>';
  return h + '<div class="src">مواضع أحكام حفص من نصه الموسوم بأحكام التجويد (QUL)، والخلاف من أبواب الأصول في مكنز.</div></div>';
}

// مصحف التجويد الملوّن: خط المجمع الملوّن (QCF v4، طبقات ألوان COLR) لكل صفحة، ورموز كلماته هي رموز v2 نفسها،
// فيُبدَّل الخط وحده. وهو لحفص، فلا يعمل إلا مع خط الصفحة (المصحف الكوفي بعدّه)
const TJ = () => S.tajweed && MUSHAF().glyph;
const TJ_KEY = [['#b50000', 'مد لازم ٦ حركات'], ['#f40000', 'مد واجب ٤ أو ٥ حركات'], ['#ff7b00', 'مد جائز ٢ أو ٤ أو ٦ حركات'],
  ['#ce9e00', 'مد حركتان'], ['#09b000', 'إخفاء، ومواقع الغنة (حركتان)'], ['#2fadff', 'قلقلة'], ['#3f48e6', 'تفخيم الراء'],
  ['#a3a5a5', 'ما لا يُلفظ']];
function pageFont(n) {
  const tj = TJ(), fam = `${tj ? 'tj' : 'pg'}-${n}`;
  fonts[fam] ||= new FontFace(fam, tj ? `url(fonts/tajweed/p${n}.woff2)` : `url(fonts/pages/p${n}.woff2)`, {display: 'block'}).load()
    .then(f => { document.fonts.add(f); READY.add(fam); return fam; }).catch(() => fam);
  return fonts[fam];
}

// ——— المصحف ———
function lineHTML(L, glyph) {
  if (L.t === 's') return `<div class="ln hdr"><span class="fr">header</span><span class="nm">surah${String(L.s).padStart(3, '0')}</span></div>`;
  if (L.t === 'b') return `<div class="ln bsm">﷽</div>`;
  const r = RW();
  let h = '';
  for (const w of L.k) {
    if (w.m !== undefined) { if (glyph) h += `<span class="mk">${w.g}</span>`; continue; }
    if (w.k) words.set(w.k, w);
    const cls = ['w'];
    // مصحف التجويد بلا علامات الخلاف بين القراء
    if (w.k && HAFS_MODE()) cls.push(...Hamish.cls(w.k));
    else if (w.k && !S.tajweed) {
      if (S.view === 'mushaf' && S.mode === 'q' && S.picks.length === 1) { if (RW_TAY() && tayAdds(w.k).some(({sp}) => !RW_PLAIN.has(babOf(sp)))) cls.push('rwt'); else if (rwDiffers(w, r)) cls.push('rwd'); }
      else if (differs(w.k)) cls.push('x' + (w.x || 'f'));
      if (waqfDiffers(w.k)) cls.push('wq');
    }
    if (w.k && S.sel === w.k) cls.push('on');
    const attr = w.k ? `data-k="${w.k}" title="${esc(w.h)} (${w.k})"` : '';
    if (glyph) {
      if (!w.g) continue;
      h += `<button class="${cls.join(' ')}" ${attr}>${w.g}</button>`;
    } else {
      const t = textOf(w, r);
      if (t == null) continue;
      h += w.k ? `<button class="${cls.join(' ')}" ${attr}${r.tk ? Tarkib.fontStyle(t) : ''}>${esc(t)}</button>` : `<span class="w">${esc(t)}</span>`;
      if (w.e && w.e[r.count]) h += `<span class="mk">۝${ar(w.e[r.count])}</span>`;
    }
  }
  return `<div class="ln${L.c ? ' c' : ''}">${h}</div>`;
}
function firstSurah(d) {
  for (const L of d.l) if (L.t === 'a') for (const w of L.k) if (w.k) return +w.k.split(':')[0];
  for (const L of d.l) if (L.t === 's') return L.s;
  return 1;
}
function juzOf(p) {
  let j = 1;
  if (META.juz) for (const [k, v] of Object.entries(META.juz)) if (v <= p) j = Math.max(j, +k);
  return j;
}
function pageHTML(d, glyph) {
  const s = firstSurah(d), short = d.l.length < 12, r = RW();
  const fam = glyph ? `'${TJ() ? 'tj' : 'pg'}-${d.p}'` : `'rw-${r.font}'`;
  return `<article class="pg" data-p="${d.p}">
    <div class="pg-h"><span>سورة ${esc(surahName(s))}</span><span>الجزء ${ar(juzOf(d.p))}</span></div>
    <div class="frame${short ? ' short' : ''} ${glyph ? 'gl' : 'tx'}${glyph && TJ() ? ' tj' : ''}" style="font-family:${fam}">${d.l.map(L => lineHTML(L, glyph)).join('')}</div>
    <div class="pg-f">${ar(d.p)}</div></article>`;
}
function fit(pg) {
  const fr = pg.querySelector('.frame');
  const W = fr.clientWidth - 16;
  fr.style.fontSize = (W / 14) + 'px';
  let worst = 0;
  fr.querySelectorAll('.ln:not(.hdr):not(.bsm)').forEach(ln => {
    let sum = 0; for (const c of ln.children) sum += c.getBoundingClientRect().width;
    if (ln.classList.contains('c')) sum += parseFloat(getComputedStyle(ln).columnGap || 0) * (ln.children.length - 1);
    worst = Math.max(worst, sum / ln.clientWidth);
  });
  if (worst > 0) fr.style.fontSize = (W / 14 / worst * (fr.classList.contains('gl') ? 0.985 : 0.95)) + 'px';
}

let seq = 0;
async function renderMushaf() {
  const my = ++seq, two = innerWidth >= 1150 && !ONE(), hm = ONE();
  S.page = Math.min(Math.max(1, S.page), META.pages);
  const pages = two ? (S.page % 2 ? [S.page, S.page + 1] : [S.page - 1, S.page]).filter(p => p >= 1 && p <= META.pages) : [S.page];
  syncNav();
  const sp = $('#mushaf');
  if (!sp.children.length) sp.innerHTML = '<div class="loading">جارٍ التحميل…</div>';
  const r = RW(), glyph = MUSHAF().glyph;  // خط الصفحة للكوفي بعدّه، وخط مصحف الرواية لغيره
  const [datas] = await Promise.all([
    Promise.all(pages.map(pageData)),
    glyph ? Promise.all(pages.map(pageFont)) : document.fonts.load(`20px 'rw-${r.font}'`, 'بسم'),
    document.fonts.load('20px "quran-common"', 'header'), document.fonts.load('20px "surah-name-v2"', 'surah001'),
  ]);
  if (my !== seq) return;
  if (datas.some(d => !d)) { sp.innerHTML = '<div class="loading">تعذّر تحميل الصفحة. حاول مرة أخرى.</div>'; return; }
  // مواضع الخلاف في السور التي على الصفحة، لتلوين ما تخالف فيه الرواية حفصًا
  const ss = new Set(datas.flatMap(d => d.l.flatMap(L => (L.k || []).filter(w => w.k).map(w => surahOfKey(w.k)))));
  for (const s of ss) {
    const kd = await khilafOf(s);
    if (kd) { for (const sp of kd.spans) for (const k of sp.keys) addSpan(k, sp); for (const pt of kd.waqf || []) waqfOf.set(pt.k, pt); }
  }
  if (HAFS_MODE()) await Hamish.load(ss);
  if (r.tk) for (const {out} of await Promise.all([...ss].map(s => Tarkib.surah(s, r)))) for (const [k, t] of out) TKT.set(`${r.id}:${k}`, t);
  if (my !== seq) return;
  sp.classList.toggle('two', pages.length > 1);
  sp.classList.toggle('hm-on', hm);
  sp.innerHTML = datas.map(d => pageHTML(d, glyph)).join('') + (hm ? '<aside class="hm" aria-label="القراءات في الهامش"></aside>' : '');
  sp.querySelectorAll('.pg').forEach(fit);
  if (r.tk) tarkibKey();
  if (hm) await Hamish[S.mode === 'h' ? 'render' : 'rawi'](sp.querySelector('.hm'), datas[0]);
  if (my !== seq) return;
  if (typeof Player !== 'undefined') Player.paint();
  // تحميل الصفحات المجاورة مسبقًا
  for (const p of [pages[0] - 1, pages[pages.length - 1] + 1]) if (p >= 1 && p <= META.pages) { pageData(p); if (glyph) pageFont(p); }
}

function syncNav() {
  $('#page').value = S.page;
  if ($('#pgk')) $('#pgk').href = `#k/${S.page}`;
  let s = 1;
  for (const x of META.surahs) if (x.page <= S.page) s = x.n;
  $('#surah').value = s;
}

// ——— لوحة الكلمة ———
function surahOfKey(k) { return +k.split(':')[0]; }
async function spansFor(keys) {
  const s = surahOfKey(keys[0]), d = await khilafOf(s);
  if (!d) return {d: null, spans: []};
  const set = new Set(keys);
  return {d, spans: d.spans.filter(sp => sp.keys.some(k => set.has(k)))};
}
// القراءة الممتدة على أكثر من كلمة (﴿ويوم نسير الجبال﴾، ﴿زين لكثير… قتل أولادهم شركائهم﴾): مواضع الفرش في الآية الواحدة
// التي اتحد فيها توزيع القراء على الأوجه وعبارة المصدر تُجمع موضعًا واحدًا، ونص كل وجه ممتدٌّ من أول كلماتها إلى آخرها
const isFarsh = sp => sp.wujuh.some(w => w.kind === 'farsh');
const ayahOfKey = k => k.split(':').slice(0, 2).join(':');
const slotOf = k => +k.split(':')[2];
const whoSig = w => [...new Set(w.attrs.map(a => `${a.who}|${a.qari || ''}|${a.khulf ? 1 : 0}|${a.src}`))].sort().join(',');
function linkSig(sp) {
  const texts = [...new Set(sp.wujuh.flatMap(w => w.attrs.map(a => a.text)).filter(Boolean))].sort().join(',');
  return texts ? `${ayahOfKey(sp.keys[0])}#${sp.wujuh.map(whoSig).sort().join(';')}#${texts}` : `${sp.id}`;
}
function mergeSpans(g) {
  g = [...g].sort((x, y) => slotOf(x.keys[0]) - slotOf(y.keys[0]));
  const keys = [...new Set(g.flatMap(sp => sp.keys))].sort((x, y) => slotOf(x) - slotOf(y));
  const [s, a] = keys[0].split(':'), from = slotOf(keys[0]), to = slotOf(keys[keys.length - 1]);
  const wujuh = g[0].wujuh.map(w0 => {
    const sig = whoSig(w0), parts = g.map(sp => sp.wujuh.find(w => whoSig(w) === sig) || w0);
    const out = [];
    for (let i = from; i <= to; i++) {
      const k = `${s}:${a}:${i}`, j = g.findIndex(sp => sp.keys.includes(k));
      const t = j < 0 ? words.get(k)?.h : sp_first(g[j], k) ? parts[j].text : null;
      if (t && out[out.length - 1] !== t) out.push(t);
    }
    return {...w0, text: out.join(' '), desc: [...new Set(parts.map(w => w.desc).filter(Boolean))].join('، و'),
      shawahid: [...new Set(parts.flatMap(w => w.shawahid))], attrs: w0.attrs};
  });
  return {...g[0], keys, wujuh, linked: g};
}
const sp_first = (sp, k) => sp.keys[0] === k;
function linkFarsh(spans) {
  const groups = new Map();
  for (const sp of spans.filter(isFarsh)) { const g = linkSig(sp); if (!groups.has(g)) groups.set(g, []); groups.get(g).push(sp); }
  return [...groups.values()].map(g => g.length > 1 ? mergeSpans(g) : g[0]);
}
// كلمات الآيات في words (لنص القراءة الممتدة)
async function loadAyahWords(keys) {
  for (const sa of new Set(keys.map(ayahOfKey))) {
    const [s, a] = sa.split(':').map(Number), ay = await ayatOf(s), x = ay?.a.find(v => v.n === a);
    for (const w of x?.w || []) if (!words.has(w[0])) words.set(w[0], {h: w[1], x: w[2], t: w[3]});
  }
}
function srcLabel(id, vol, page) {
  const s = META.sources[id];
  if (!s) return '';
  let t = s.short || s.title;
  if (page) t += ` ${vol ? arS(vol) + '/' : ''}${arS(page)}`;
  return t;
}
function attrChip(a) {
  const sub = [];
  if (a.level === 'rawi' && a.qari && a.qari !== a.who) sub.push(`عن ${({'أبو عمرو': 'أبي عمرو', 'أبو جعفر': 'أبي جعفر'})[a.qari] || a.qari}`);
  if (a.tariq) sub.push(`من طريق ${a.tariq}`);
  if (a.khulf) sub.push('بخلف عنه');
  if (a.mode && a.mode !== 'qara') sub.push(MODE[a.mode] || a.mode);
  const tip = [a.level === 'qari' ? 'القارئ (بروايتيه)' : 'الراوي', GRADE[a.grade] || a.grade, a.notes].filter(Boolean).join(' · ');
  return `<span class="p${a.level === 'qari' ? ' q' : ''}" title="${esc(tip)}">${esc(a.who)}${sub.length ? ` <small>${esc(sub.join('، '))}</small>` : ''}</span>`;
}
function markRumuz(text, rumuz, state) {
  // يلوّن كلمات الرموز في البيت بترتيبها: أول كلمة بعد الموضع السابق تبدأ بحرف الرمز
  const strip = t => t.replace(/[ً-ْٰـ]/g, '').replace(/^[وف](?=\S{2,})/, m => m);
  const toks = text.split(/(\s+)/);
  for (; state.i < rumuz.length; state.i++) {
    const r = rumuz[state.i].ramz;
    let found = -1;
    for (let j = state.j; j < toks.length; j += 2) {
      const t = strip(toks[j]);
      if (r.length > 1 ? t.includes(r) : t.startsWith(r)) { found = j; break; }
    }
    if (found < 0) break;
    toks[found] = `\u0001${toks[found]}\u0002`;
    state.j = found + 2;
  }
  state.j = state.i < rumuz.length ? 0 : state.j;
  return esc(toks.join('')).replace(/\u0001/g, '<b>').replace(/\u0002/g, '</b>');
}
// coll: بيت ياءات الإضافة في آخر السورة، يذكرها جملةً، ورموزه لكلمات أخرى من الفرش فلا تُعرض
function baytHTML(b, coll) {
  const src = META.sources[b.src], rumuz = coll ? [] : b.rumuz || [];  // بيت لم تُفك رموزه بعد: null
  const s1 = {i: 0, j: 0}, sadr = markRumuz(b.sadr, rumuz, s1);
  const s2 = {i: s1.i, j: 0}, ajuz = markRumuz(b.ajuz, rumuz, s2);
  return `<div class="bayt"><span class="sh">${sadr}</span><span class="sh">${ajuz}</span></div>
    ${rumuz.length ? `<div class="rumuz">${rumuz.map(r => `<span><b>${esc(r.ramz)}</b> ← ${esc(r.persons.join(' و'))}${r.khulf ? ' (بخلف)' : ''}</span>`).join('')}</div>` : ''}
    <div class="src">${esc(src ? src.title : '')}، البيت ${ar(b.no)}${coll ? ' (ياءات الإضافة في آخر السورة مجملةً، وحكمها في بابها)' : ''}</div>`;
}
// خلاصة الكلمة: ما فيها من فرش وأصول، كل باب في سطر بمن يقرأ بغير وجه حفص على المرجع المختار
// (مع المختارين: هم وحدهم؛ وبلا اختيار: كل من نُسب إليه من مصدر المرجع)
function wordSummary(spans, d) {
  const sel = SEL();
  const rows = [...spans].sort((x, y) => isFarsh(y) - isFarsh(x)).map(sp => {
    const w0 = sp.wujuh.find(w => !w.hafs) || sp.wujuh[0];
    const name = w0.kind === 'farsh' ? 'فرش' : (sp.rule != null && d?.rules?.[sp.rule]?.title) || w0.bab || 'أصول';
    let who;
    if (sel.length) who = sel.filter(r => wajhOf(sp, r).some(w => !w.hafs)).map(r => r.rawi + (wajhOf(sp, r).some(w => w.hafs) ? ' (بخلف)' : ''));
    else {
      const L = lensSpan(sp, LENS());
      who = [...new Set(L.wujuh.filter(w => !w.hafs).flatMap(w => w.attrs.map(a => a.who + (a.who === 'الدوري' && a.qari ? ` عن ${a.qari === 'أبو عمرو' ? 'أبي عمرو' : a.qari}` : '') + (a.khulf ? ' (بخلف)' : ''))))];
    }
    return {name, kind: w0.kind, who};
  }).filter(x => x.who.length || !sel.length);
  if (!rows.length) return '';
  return `<div class="lay wsum"><h3>في الكلمة <small class="muted">على ${esc(sel.length ? [...new Set(sel.map(r => MATN[r.m]))].join(' و') : LENS_MATN().map(m => MATN[m]).join(' و'))}</small></h3>
    ${rows.map(x => `<div><span class="tag ${(KIND[x.kind] || [])[1] || ''}">${esc(x.name)}</span> ${x.who.length ? esc(x.who.join('، ')) : '<span class="muted">لا يخالف أحدٌ حفصًا</span>'}</div>`).join('')}</div>`;
}
// نصوص «التيسير» و«تحبير التيسير» للكلمة، وأول أبواب الأصول فيهما (data/nusus، يولدها scripts/nusus)
const nususOf = s => META.nusus?.surahs?.includes(s) ? getJSON(`data/nusus/${s}.json`) : Promise.resolve(null);
const abwabOf = () => META.nusus ? getJSON('data/nusus/abwab.json') : Promise.resolve(null);
const NUS_BOOK = {taysir: ['التيسير', 'التيسير للداني'], tahbir: ['التحبير', 'تحبير التيسير لابن الجزري']};
// النص الطويل (أول الباب) يُعرض أوله، وبقيته تحت «المزيد»
const longTxt = t => t.length <= 360 ? esc(t) : (i => `${esc(t.slice(0, i))}<details class="more"><summary>المزيد</summary>${esc(t.slice(i))}</details>`)(t.lastIndexOf(' ', 340));
const nasHTML = (b, t, p, h) => `<div class="nas"><b>${NUS_BOOK[b][0]}</b> ${longTxt(t)}<div class="src">${NUS_BOOK[b][1]}${h ? '، ' + esc(h) : ''}، ص${arS(p)}</div></div>`;
async function farshNus(sp) {
  if (LENS() !== 'sd') return '';
  const n = await nususOf(surahOfKey(sp.keys[0]));
  if (!n) return '';
  const ord = {taysir: 0, tahbir: 1};
  const ids = [...new Set(sp.keys.flatMap(k => n.keys[k] || []))].sort((a, b) => ord[n.items[a].b] - ord[n.items[b].b] || a - b);
  return ids.map(i => nasHTML(n.items[i].b, n.items[i].t, n.items[i].p)).join('');
}
async function babNus(sp) {
  if (LENS() !== 'sd') return '';
  const A = await abwabOf(), bab = (sp.wujuh.find(w => !w.hafs) || sp.wujuh[0])?.bab;
  // في الباب فصول لقرّاء بأعيانهم («مذهب أبي عمرو في ترك الهمزة»): يُعرض منها ما يخص قرّاء الموضع، وإلا الباب العام
  const L = lensSpan(sp, LENS()), who = new Set(L.wujuh.filter(w => !w.hafs).flatMap(w => w.attrs.flatMap(a => [a.who, a.qari])).filter(Boolean));
  const norm = x => x.replace(/[أإآ]/g, 'ا').replace(/^ابو /, 'ابي ');
  const all = A?.abwab?.[bab] || [], named = all.filter(x => [...who].some(n => norm(x.k).includes(norm(n))));
  const gen = all.filter(x => !/مذهب/.test(x.k));
  return (named.length ? named : gen.length ? gen : all).map(x => nasHTML(x.src, x.t, x.p, x.h)).join('');
}
// مع «الطيبة»: نص النشر في القاعدة (data/nusus/nashr_usul.json، يولده scripts/nusus/nashr_usul.py)،
// والنسبة في الأصول ما زالت على الشاطبية والدرة حتى تُدخل أصول النشر نسبةً نسبةً
const nashrUsul = () => META.nusus?.nashr_usul ? getJSON('data/nusus/nashr_usul.json') : Promise.resolve(null);
async function nashrNus(sp, d) {
  const N = await nashrUsul(), t = sp.rule != null && d?.rules?.[sp.rule]?.title;
  const ps = ((t && N?.rules[t]) || []).map(k => N.passages[k]);
  return (sp.marja === 'tayyiba' ? '' : '<p class="note">لم تُدخل نسبة هذا الباب من النشر بعد، فالنسبة فيه على الشاطبية والدرة؛ والشاهد بيت الطيبة ثم نص النشر.</p>') + ps.map(x =>
    `<div class="nas"><b>النشر</b> ${longTxt(x.t)}<div class="src">النشر في القراءات العشر لابن الجزري، ج${arS(x.v)} ص${arS(x.p)}</div></div>`).join('');
}
// «للسوسي»، «لأبي جعفر»، «لحمزة»
const lam = n => n.startsWith('ال') ? 'ل' + n.slice(1) : 'ل' + n.replace(/^أبو /, 'أبي ').replace(/^ابن /, 'ابن ');
// تحت قراءة الفرش: ما فيها من الأصول لمن يقرأ بها، مثل «(وفيها للسوسي: الهمز المفرد، انظر الأصول)»
function usulPtr(w, usul, d) {
  // يُطابَق القارئ بقارئ والراوي براويه، فلا يلتبس «خلف» الراوي عن حمزة بـ«خلف» العاشر
  const id = a => a.level === 'rawi' ? `r:${a.who}|${a.qari}` : `q:${a.who}`;
  const R = new Set(w.attrs.map(id)), Q = new Set(w.attrs.filter(a => a.level !== 'rawi').map(a => a.who));
  const out = [];
  for (const sp of usul) {
    const L = lensSpan(sp, LENS());
    const who = [...new Set(L.wujuh.filter(x => !x.hafs).flatMap(x => x.attrs).flatMap(a => R.has(id(a)) || (a.level === 'rawi' && Q.has(a.qari)) ? [a.who === 'خلف' && a.qari ? `${a.who} عن ${a.qari}` : a.who]
      : a.level !== 'rawi' ? w.attrs.filter(b => b.level === 'rawi' && b.qari === a.who).map(b => b.who) : []))];
    const name = (sp.rule != null && d?.rules?.[sp.rule]?.title) || sp.wujuh.find(x => !x.hafs)?.bab || 'أصل';
    if (who.length) out.push(`${who.map(lam).join(' و')}: ${name}`);
  }
  return out.length ? `<div class="ptr">(وفيها ${esc(out.join('؛ '))}، انظر الأصول)</div>` : '';
}
// o.bare: بلا عنوان (العنوان للمجموعة: الفرش أو الأصول)؛ o.usul: مواضع الأصول على الكلمة نفسها لإشارة «وفيها…» تحت كل قراءة؛
// o.nus: نصوص الكتب (التيسير والتحبير، أو أبواب الأصول) تحت الأبيات
function spanHTML(sp0, d, o = {}) {
  const sel = SEL(), multi = new Set(sel.map(r => r.m)).size > 1;
  // يُعرض من الأوجه ما قرأ به المختارون، ومن النسب نسبتهم وحدهم (كلٌّ من مصدر متنه)، إلا مع «إظهار الكل»
  // وبلا اختيار: نسب المرجع المختار وحده (الشاطبية أو الطيبة...)، فلا تختلط نسبة السوسي على الشاطبية بنسبته على الطيبة
  const shown = S.all || !sel.length ? lensSpan(sp0, LENS()).wujuh : sp0.wujuh.map(w => ({...w, attrs: w.attrs.filter(a => sel.some(r => okFor(a, r, sp0)))})).filter(w => w.attrs.length);
  let h = o.bare ? '<div class="lay sp">' : '<div class="lay"><h3>المتواتر</h3>';
  // قاعدة الأصول لمرجعها وحده: لا تنبيه لمختاري المرجع الآخر
  const lacking = [...new Set(sel.map(r => r.m))].filter(m => usulOk(sp0, m === 'tayyiba' ? 'tayyiba' : 'sd') && lensSpan(sp0, m).other);
  if (lacking.length) h += `<p class="note">لم يُدخل هذا الموضع من «${[...new Set(lacking.map(m => MATN_SRC[m][0]))].join('» ولا «')}» بعد، والمعروض لمختاري ${lacking.map(m => MATN[m]).join(' و')} من مصدر آخر.</p>`;
  if (!shown.length && sel.length) h += `<p class="note">لم يُدخل بعد وجه ${sel.map(r => esc(r.rawi)).join(' ولا ')} في هذا الموضع.</p>`;
  else if (sel.length && !S.all && !spanDiffers(sp0)) h += `<p class="note">لا يخالف المختارون حفصًا هنا.</p>`;
  const verses = new Set(), texts = new Set(), coll = new Set();
  for (const w of shown) {
    const wsrc = new Set();
    for (const a of w.attrs) { wsrc.add(srcLabel(a.src, a.vol, a.page)); if (a.text) texts.add(a.text); }
    w.shawahid.forEach(v => { verses.add(v); if (w.bab === 'ياءات الإضافة' && d.verses[v] && META.sources[d.verses[v].src]?.short === 'الشاطبية' && d.verses[v].no >= 445) coll.add(v); });
    const notes = w.attrs.filter(a => a.notes).map(a => `<p class="note"><b>${esc(a.who)}:</b> ${esc(a.notes)}</p>`).join('');
    // مربع القراءة: لفظها وقيدها، ثم قراؤها ومصدرها، بلا وسوم (فرش، رواية حفص، مسودة) ولا تلوين لحفص أو للمختار
    h += `<div class="wajh">
      <div class="wt"><span class="qt">${esc(w.text)}</span><span class="ds">${esc(w.desc || '')}</span></div>
      <div class="who">${[...new Set(w.attrs.map(attrChip))].join('')}</div>${notes}
      <div class="src">المصدر: ${[...wsrc].filter(Boolean).map(esc).join('، ')}</div>${o.usul ? usulPtr(w, o.usul, d) : ''}
    </div>`;
  }
  h += '</div>';
  // مع الطيبة: نص النشر (أو شرح النويري حيث اضطرب مطبوع النشر) في الموضع ولو لم يكن المختارون من رواة الطيبة
  const TAY_TXT = /^(النشر|شرح النويري على الطيبة)/;
  if (LENS() === 'tayyiba') for (const w of sp0.wujuh) for (const a of w.attrs) if (a.text && TAY_TXT.test(META.sources[a.src]?.short || META.sources[a.src]?.title || '')) texts.add(a.text);
  // الشاهد من متون المختارين، وما في غيرها مطويًّا
  const ms = LENS_MATN(), msrc = ms.map(m => META.matn[m]);  // الشاهد بحسب زر المرجع في أعلى اللوحة
  const vs = [...verses].sort((x, y) => coll.has(x) - coll.has(y)).map(v => ({...d.verses[v], coll: coll.has(v)}));
  const here = vs.filter(b => msrc.includes(b.src)).sort((x, y) => msrc.indexOf(x.src) - msrc.indexOf(y.src) || x.coll - y.coll || x.no - y.no), other = vs.filter(b => !msrc.includes(b.src));
  h += `<div class="lay"><h3>الشاهد من ${ms.map(m => MATN[m]).join(' و')}</h3>`;
  if (!here.length) h += `<p class="note">لم يُدخل بعد شاهد هذا الموضع من ${ms.map(m => MATN[m]).join(' ولا ')}.</p>`;
  h += here.map(b => baytHTML(b, b.coll)).join('');
  h += o.nus || '';
  if (other.length) h += `<details class="ibara"><summary>من متون أخرى (${ar(other.length)})</summary>${other.map(b => baytHTML(b, b.coll)).join('')}</details>`;
  h += '</div>';
  if (texts.size) {
    h += '<div class="lay"><h3>عبارة المصدر</h3>';
    for (const t of texts) {
      const x = d.texts[t], src = META.sources[x.src];
      // مع الطيبة: نص النشر ظاهرًا بعد بيت الطيبة؛ وغيره مطويًّا
      if (LENS() === 'tayyiba' && TAY_TXT.test(src?.short || src?.title || ''))
        h += `<div class="nas"><b>${esc(src.short || 'النشر')}</b> ${esc(x.text)}<div class="src">${esc(src.title)} ${x.vol ? 'ج' + arS(x.vol) : ''} ص${arS(x.page || '')}</div></div>`;
      else h += `<details class="ibara"><summary>${esc(src ? src.title : '')} ${x.vol ? 'ج' + arS(x.vol) : ''} ص${arS(x.page || '')}</summary><p>${esc(x.text)}</p></details>`;
    }
    h += '</div>';
  }
  return h;
}
// الروايات بأسماء القراء حين تجتمع روايتا القارئ، وإلا بأسماء الرواة
function ridsLabel(rids) {
  const byQ = {}, done = new Set(), out = [];
  for (const r of META.riwayat) (byQ[r.qari] ||= []).push(r.id);
  for (const r of META.riwayat) {
    if (!rids.includes(r.id) || done.has(r.id)) continue;
    const all = byQ[r.qari];
    if (all.every(x => rids.includes(x))) { out.push(`<span class="p q">${esc(r.qari)}</span>`); all.forEach(x => done.add(x)); }
    else { out.push(`<span class="p">${esc(r.rawi)}</span>`); done.add(r.id); }
  }
  return out.join('');
}
// أثر القراءات في الوقف والابتداء: مواضع الوقف على هذه الكلمات، أو التي يتوقف حكمها على وجه فيها
function waqfHTML(keys, d) {
  if (!d?.waqf?.length) return '';
  const set = new Set(keys), wsp = new Map();
  for (const sp of d.spans) for (const w of sp.wujuh) wsp.set(w.id, sp);
  const pts = d.waqf.filter(pt => set.has(pt.k) || pt.j.some(j => j.w.some(id => wsp.get(id)?.keys.some(x => set.has(x)))));
  if (!pts.length) return '';
  const sel = RIDS();
  let h = '<div class="lay"><h3>الأثر في الوقف والابتداء</h3>';
  for (const pt of pts) {
    h += `<div class="wqp"><div class="wqh">الوقف على «${esc(words.get(pt.k)?.h || pt.k)}» <a class="key" href="#w/${pt.k}">${pt.k}</a></div>`;
    for (const j of pt.j) {
      const mine = sel.length && (!j.r || j.r.some(r => sel.includes(r)));
      const x = j.text && d.texts[j.text];
      h += `<div class="wqj${mine ? ' mine' : ''}${WAQF_NO.has(j.g) ? ' no' : ''}">
        <div><span class="g">${esc(WAQF[j.g] || j.g)}${j.g2 ? ' أو ' + esc(WAQF[j.g2] || j.g2) : ''}</span> <span class="c">${esc(j.c || '')}</span></div>
        <div class="who">${j.r ? ridsLabel(j.r) : '<span class="muted">على القراءات كلها</span>'}</div>
        <div class="src">${esc(srcLabel(j.src, j.vol, j.page))}${j.n ? ' · ' + esc(j.n) : ''}</div>
        ${x ? `<details class="ibara"><summary>عبارة ${esc(META.sources[j.src]?.short || '')}</summary><p>${esc(x.text)}</p></details>` : ''}</div>`;
    }
    h += '</div>';
  }
  return h + '</div>';
}
// تحريرات الأوجه: ملف لكل سورة data/tahrirat/{s}.json، ولكل كتاب مرجعه (marja)، فلا تختلط تحريرات الطيبة بالشاطبية
const tahriratOf = s => (META.tahrirat_surahs || []).includes(s) ? getJSON(`data/tahrirat/${s}.json`) : Promise.resolve(null);
const TH_KIND = {mana: 'يمتنع', khass: 'مقيَّد', sahih: 'يصح', adad: 'العدد'};
function tahrirItem(it, d, open) {
  const s = d.sources[it.src].source, r = x => `${ar(x[1])}`;
  const same = it.from[0] === it.to[0], at = same ? (it.from[1] === it.to[1] ? `الآية ${r(it.from)}` : `الآيات ${r(it.from)}–${r(it.to)}`)
    : `${esc(surahName(it.from[0]))} ${r(it.from)} – ${esc(surahName(it.to[0]))} ${r(it.to)}`;
  return `<details class="th"${open ? ' open' : ''}><summary><b>${esc(it.title)}</b> <small class="muted">${at}</small></summary>
    ${it.rules ? `<ul class="thr">${it.rules.map(x => `<li><b>${esc(x.who.join('، '))}</b> (${TH_KIND[x.kind]}): ${esc(x.text)}</li>`).join('')}</ul>` : ''}
    ${it.notes ? `<div class="thn"><b>تعقيب ${s.notes_by ? 'الشيخ ' + esc(s.notes_by) + ' في حاشيته' : 'المحقق'}، لا كلام المؤلف:</b>${it.notes.map(x => `<div>(${ar(x.n)}) ${esc(x.text)}</div>`).join('')}</div>` : ''}
    ${it.remarks ? `<div class="muted">${it.remarks.map(x => `<div>ملحوظة على المطبوع: ${esc(x)}</div>`).join('')}</div>` : ''}
    <details class="rdx"><summary>نص الكتاب</summary><div class="rq">«${esc(it.text)}»</div></details>
    <div class="src">«${esc(s.title)}» لـ${esc(s.author)} (ت ${ar(s.death)}هـ)، سورة ${esc(surahName(it.from[0]))}، عند هذا الموضع</div></details>`;
}
// تحريرات آيات بعينها [[سورة، آية]…] على المرجع المختار
async function tahriratHTML(refs, open) {
  const out = [], seen = new Set();
  for (const s of new Set(refs.map(x => x[0]))) {
    const d = await tahriratOf(s), n = x => x[0] * 1000 + x[1];
    for (const it of d?.items || []) {
      const id = it.src + it.from + it.to + it.title;
      if (seen.has(id) || d.sources[it.src].marja !== LENS() || !refs.some(x => n(x) >= n(it.from) && n(x) <= n(it.to))) continue;
      seen.add(id); out.push(tahrirItem(it, d, open));
    }
  }
  return out.join('');
}
// كتب التحريرات بنصوصها (بدائع البرهان، الفتح الرحماني…): فهرس لكل سورة data/tahrirat/kutub/{s}.json بالعناوين،
// والنص في ملف قسمه من الكتاب ولا يُحمَّل إلا إذا فُتح الموضع. والكتاب كله في #th (lists.js)
const thBook = id => (META.tahrirat_kutub || []).find(b => b.id === id);
const thSec = (b, n) => getJSON(`data/tahrirat/kutub/${b}-${n}.json`);
const thBookSrc = b => `<a href="${esc(b.url)}" target="_blank" rel="noopener">«${esc(b.full)}»</a> لـ${esc(b.author)}${b.death ? ` (ت ${ar(b.death)}هـ)` : b.death_text ? ` (${esc(b.death_text)})` : ''}${b.editor ? `، تحقيق ${esc(b.editor)}` : ''}${b.page_note ? `. ${esc(b.page_note)}` : ''}`;
const thPg = s => esc(s).replace(/⟦([^⟧]+)⟧/g, '<small class="thpg">[ص$1]</small>');
const thText = x => x.map(l => l[0] === '~' ? `<p class="thb">${l.slice(2).split(' *** ').map(q => `<span>${thPg(q)}</span>`).join(' ')}</p>`
  : l[0] === '§' ? `<h4>${esc(l.slice(2))}</h4>` : `<p>${thPg(l)}</p>`).join('');
const thRefs = r => r.map(([a, b]) => `<a href="#a/${a[0]}/${a[1]}">${esc(surahName(a[0]))} ${ar(a[1])}${a + '' === b + '' ? '' : a[0] === b[0] ? `–${ar(b[1])}` : ` – ${esc(surahName(b[0]))} ${ar(b[1])}`}</a>`).join('، ');
document.addEventListener('toggle', async e => {
  const t = e.target, k = t.dataset?.thk;
  if (!k || !t.open || t.dataset.ok) return;
  t.dataset.ok = 1;
  const [b, n, i] = k.split('/'), it = (await thSec(b, n))?.items[i], box = t.querySelector('.thx-t');
  if (!it) { delete t.dataset.ok; box.innerHTML = '<p class="muted">تعذّر التحميل. أغلق الموضع وافتحه مرة أخرى.</p>'; return; }
  box.innerHTML = thText(it.x) + `<p><a href="#th/${b}/${n}/${i}">الموضع في الكتاب</a></p>`;
}, true);
async function thKutubHTML(refs) {
  const by = new Map(), seen = new Set(), n = x => x[0] * 1000 + x[1];
  for (const s of new Set(refs.map(x => x[0]))) {
    if (!(META.tahrirat_kutub_surahs || []).includes(s)) continue;
    for (const it of await getJSON(`data/tahrirat/kutub/${s}.json`) || []) {
      const id = `${it.b}/${it.n}/${it.i}`;
      if (seen.has(id) || thBook(it.b).marja !== LENS() || !it.r.some(([a, b]) => refs.some(x => n(x) >= n(a) && n(x) <= n(b)))) continue;
      seen.add(id); by.set(it.b, [...(by.get(it.b) || []), {...it, id}]);
    }
  }
  return [...by].map(([b, its]) => `<details class="th tn"><summary><b>من «${esc(thBook(b).title)}»</b> <small class="muted">${arS(its.length)}</small></summary>
    ${its.map(it => `<details class="rdx" data-thk="${it.id}"><summary>${esc(it.t)}</summary><div class="thx-t"></div></details>`).join('')}
    <div class="src">${thBookSrc(thBook(b))}</div></details>`).join('');
}
// عزو الأوجه إلى كتب «النشر» من «تحرير النشر» للإزميري (الطيبة وحدها)، والكتاب كله في #tn (lists.js)
function izwItem(it, d, link) {
  const by = it.by ? `<span class="muted" title="صاحب الرواية من الفقرة التي قبلها في الكتاب">[${esc(it.by)}]</span> ` : '';
  const ks = link && it.k ? `<div class="tnk">${[...new Set(it.k.map(k => k.split(':').slice(0, 2).join(':')))].map(a => a.split(':'))
    .map(([s, a]) => `<a href="#w/${it.k.find(k => k.startsWith(`${s}:${a}:`))}">${esc(surahName(+s))} ${ar(a)}</a>`).join('')}</div>` : '';
  return `<div class="tni">${it.t.split('\n').map((x, i) => `<p>${i ? '' : by}${esc(x)}</p>`).join('')}${ks}<small class="muted">ص${ar(it.p)}</small></div>`;
}
// فقرات كلمة بعينها، أو فقرات آيات، مجموعة على القراء بترتيب الكتاب
async function izwHTML(refs, open) {
  if (LENS() !== 'tayyiba') return '';
  let h = '', src = null;
  const seen = new Set(), by = new Map();
  for (const s of new Set(refs.map(x => +x.split(':')[0]))) {
    if (!(META.tahrir_nashr_surahs || []).includes(s)) continue;
    const d = await getJSON(`data/tahrir-nashr/${s}.json`); src = d;
    for (const it of d.items) if (!seen.has(it.i) && it.k.some(k => refs.some(r => k === r || k.startsWith(r + ':')))) {
      seen.add(it.i); by.set(it.sec, [...(by.get(it.sec) || []), it]);
    }
  }
  if (!by.size) return '';
  for (const q of [...by.keys()].sort((a, b) => a - b)) h += `<h4><a href="#tn/${q + 1}">قراءة ${esc(GEN_Q[src.qurra[q]] || src.qurra[q])}</a></h4>${by.get(q).map(it => izwItem(it, src)).join('')}`;
  return `<details class="th tn"${open ? ' open' : ''}><summary><b>عزو الأوجه إلى الكتب والطرق</b> <small class="muted">${arS(seen.size)} من «${esc(src.source.title)}»</small></summary>${h}
    <div class="src">${izwSrc(src.source)}</div></details>`;
}
const GEN_Q = {'أبو عمرو': 'أبي عمرو', 'أبو جعفر': 'أبي جعفر'};
const izwSrc = s => `<a href="${esc(s.url)}" target="_blank" rel="noopener">«${esc(s.full)}» المسمى «${esc(s.title)}»</a> لـ${esc(s.author)} (ت ${ar(s.death)}هـ)، تحقيق ${esc(s.editor)}، ${esc(s.edition)}`;
// «غيث النفع» للصفاقسي على ترتيب الآيات (الشاطبية وحدها)، والكتاب كله في #gn (lists.js)
function ghItem(it, link) {
  const ks = link && it.k ? `<div class="tnk">${[...new Set(it.k.map(k => k.split(':').slice(0, 2).join(':')))]
    .map(a => `<a href="#w/${it.k.find(k => k.startsWith(a + ':'))}">${esc(surahName(+a.split(':')[0]))} ${ar(a.split(':')[1])}</a>`).join('')}</div>` : '';
  return `<div class="tni">${it.t.replace(/ ?\*/g, '').split('\n').map((x, i) => `<p>${!i && it.n ? `<span class="muted">${ar(it.n)} -</span> ` : ''}${esc(x)}</p>`).join('')}${ks}<small class="muted">ص${ar(it.p)}</small></div>`;
}
async function ghHTML(refs, open) {
  if (LENS() !== 'sd') return '';
  let h = '', n = 0, src = null;
  for (const s of new Set(refs.map(x => +x.split(':')[0]))) {
    if (!(META.ghayth_surahs || []).includes(s)) continue;
    const d = await getJSON(`data/ghayth/${s}.json`); src = d.source;
    const its = [...d.secs.flatMap(x => x.items), ...d.x].filter(it => it.k && it.k.some(k => refs.some(r => k === r || k.startsWith(r + ':'))));
    if (!its.length) continue;
    n += its.length; h += its.map(it => ghItem(it)).join('') + `<p><a href="#gn/${s}">سورة ${esc(surahName(s))} في الكتاب</a></p>`;
  }
  if (!n) return '';
  return `<details class="th tn gn"${open ? ' open' : ''}><summary><b>من «${esc(src.title)}»</b> <small class="muted">${arS(n)}</small></summary>${h}<div class="src">${ghSrc(src)}</div></details>`;
}
const ghSrc = s => `<a href="${esc(s.url)}" target="_blank" rel="noopener">«${esc(s.title)}»</a> لـ${esc(s.author)} (ت ${ar(s.death)}هـ)، تحقيق ${esc(s.editor)}، ${esc(s.edition)}`;
// رد الاعتراضات على القراءات المتواترة: ملف لكل سورة data/radd/{s}.json يجمع مسائل كل المصادر
const raddOf = s => (META.radd_surahs || []).includes(s) ? getJSON(`data/radd/${s}.json`) : Promise.resolve(null);
const raddQ = x => `<div class="rq"><b>${esc(x.who)}</b>${x.reported ? ' <small class="muted">(حكاية المؤلف)</small>' : ''}: «${esc(x.quote)}»${x.ref ? ` <small class="muted">(${esc(x.ref)})</small>` : ''}</div>`;
async function raddHTML(k) {
  const d = await raddOf(surahOfKey(k));
  const its = d?.items.filter(it => it.keys.includes(k)) || [];
  if (!its.length) return '';
  return `<div class="lay rdl"><h3>رد الاعتراض على القراءة وتوجيه مشكلها</h3>${its.map(it => raddItem(it, d)).join('')}</div>`;
}
// مسألة واحدة من مسائل الرد، يستعملها لوح الكلمة وقائمة الاعتراضات (lists.js)
function raddItem(it, d) {
  // لكل جهة: أسماء القائلين، ثم الخلاصة، ثم النصوص مطوية
  const side = (t, xs, sum, more) => `<div class="rdh">${t}: ${esc(xs.map(x => x.who).join('، '))}</div>
      ${sum ? `<div class="rds">${esc(sum)}</div>` : ''}
      <details class="rdx"><summary>${more} (${arS(xs.length)})</summary>${xs.map(raddQ).join('')}</details>`;
  const s = d.sources[it.src]?.source || {};
  return `<div class="rd"><div><b class="sht">${esc(it.text)}</b> <span class="muted">قراءة ${esc(it.readers)}</span></div>
      ${it.kind === 'ishkal' ? side('استشكلها', it.objections, it.obj_sum, 'نصوص الإشكال') : side('اعترض عليها', it.objections, it.obj_sum, 'نصوص الاعتراض')}
      ${it.kind === 'ishkal' ? side('ورفع الإشكال', it.replies, it.rep_sum, 'نصوص التوجيه') : side('وردّ عليهم', it.replies, it.rep_sum, 'نصوص الرد')}
      <div class="src">من «${esc(s.title || '')}» لـ${esc(s.author || '')}، ${it.vol ? 'ج' + arS(it.vol) + ' ' : ''}ص ${arS(it.page)}${s.url ? ` · <a href="${esc(s.url)}" target="_blank" rel="noopener">المصدر</a>` : ''}</div></div>`;
}
// توجيه القراءات المتواترة: الخلاصة ظاهرة، ثم نصوص أهل التوجيه كلها على الوفيات. فهرس لكل سورة data/tawjih-mt/{s}.json،
// ومسائلها في أجزاء {s}-{جزء}.json، وما تقدم توجيهه في سورة سابقة يحيل إليها («refs»)
const tawjihMtOf = s => (META.tawjih_mt_surahs || []).includes(s) ? getJSON(`data/tawjih-mt/${s}.json`) : Promise.resolve(null);
function tawjihMtText(e, d) {
  const s = d.sources[e.src];
  if (e.note) { // تعليقة من الحاشية، عزوها برقمها
    const at = `${e.part === 'farsh' ? 'الفرش' : 'الأصول'}، التعليقة ${arS(e.note)}`;
    return `<details class="rdx tjm"><summary><b>${esc(s.short)}</b> <small>«${esc(s.title)}» ${at}</small></summary>
    <p>${esc(e.text)}</p><div class="src">«${esc(s.title)}» لـ${esc(s.author)}، ${at}</div></details>`;
  }
  const at = `${e.vol ? `ج${arS(e.vol)} ` : ''}ص${arS(e.page)}${e.to ? `-${arS(e.to)}` : ''}`;
  return `<details class="rdx tjm"><summary><b>${esc(s.short)}</b> (ت ${s.about ? 'نحو ' : ''}${arS(s.death)}هـ) <small>«${esc(s.title)}» ${at}</small></summary>
    ${e.text.split('\n').map(p => `<p>${esc(p)}</p>`).join('')}
    <div class="src">«${esc(s.title)}» لـ${esc(s.author)}${s.editor ? `، تحقيق ${esc(s.editor)}` : ''}، ${esc(s.edition)}، ${at} · <a href="${esc(s.url)}" target="_blank" rel="noopener">المصدر</a></div></details>`;
}
async function tawjihMtHTML(k) {
  const item = async (d, s, k) => d?.keys[k] && (await getJSON(`data/tawjih-mt/${s}-${d.keys[k][0]}.json`))?.[d.keys[k][1]];
  let s = surahOfKey(k), d = await tawjihMtOf(s), it = await item(d, s, k);
  // «ref» في المسألة: خلاصتها في سورة سابقة، ولهم هنا كلام أيضًا فيُقدَّم
  const to = d?.refs[k] || it?.ref, here = it?.ref ? it.texts.map(e => tawjihMtText(e, d)) : [];
  if (to) { s = surahOfKey(to); d = await tawjihMtOf(s); it = await item(d, s, to); }
  if (!it?.khulasa) return '';
  return `<div class="lay"><h3>توجيه القراءات</h3><div class="rd"><div class="rds">${esc(it.khulasa)}</div>
    ${to ? `<p class="muted">تكلم أهل التوجيه على هذا في <a href="#w/${to}">سورة ${esc(surahName(s))}، الآية ${ar(to.split(':')[1])}</a>.</p>` : ''}
    <div class="rdh">نصوص أهل التوجيه (${arS(here.length + it.texts.length)})</div>${here.join('')}${it.texts.map(e => tawjihMtText(e, d)).join('')}</div></div>`;
}
// توجيه الأصول (data/tawjih-mt/usul.json): مسائل قواعد الكلمة بأسمائها، وما لكلمة بعينها يتقدم. القاعدة الواحدة تظهر خلاصتها، وإن تعددت طُويت كل قاعدة تحت اسمها
async function tawjihUsulHTML(k, spans, d) {
  const u = META.tawjih_mt_usul ? await getJSON('data/tawjih-mt/usul.json') : null;
  if (!u) return '';
  const seen = new Set(), by = new Map();
  for (const t of [k, ...spans.map(sp => spanTitle(sp, d))]) for (const [p, n] of u.keys[t] || []) {
    if (seen.has(`${p}-${n}`)) continue;
    seen.add(`${p}-${n}`);
    const it = (await getJSON(`data/tawjih-mt/usul-${p}.json`))?.[n];
    if (it && it.ref !== k) by.set(t, [...(by.get(t) || []), it]);
  }
  const body = it => `<div class="rds">${esc(it.khulasa)}</div>
    ${it.ref ? `<p class="muted">وتكلموا على هذا أيضًا في <a href="#w/${it.ref}">سورة ${esc(surahName(surahOfKey(it.ref)))}، الآية ${ar(it.ref.split(':')[1])}</a>.</p>` : ''}
    <div class="rdh">نصوص أهل التوجيه (${arS(it.texts.length)})</div>${it.texts.map(e => tawjihMtText(e, u)).join('')}`;
  const out = [...by].map(([t, its]) => [t === k ? 'هذه الكلمة' : t, its.map(body).join('')]);
  if (!out.length) return '';
  return `<div class="lay"><h3>توجيه الأصول</h3><div class="rd">${out.length === 1
    ? `${out[0][0] === 'هذه الكلمة' ? '' : `<div class="rdh">${esc(out[0][0])}</div>`}${out[0][1]}`
    : out.map(([t, b]) => `<details class="rdx"><summary><b>${esc(t)}</b></summary>${b}</details>`).join('')}</div></div>`;
}
// أثر القراءتين في المعنى من أبحاث المعاصرين (data/athar/{باب}.json)، بنص الباحث: الفقرة الأولى ظاهرة وتتمتها مطوية.
// تستعمله قائمة #ath أيضًا (lists.js)
const atharOf = id => getJSON(`data/athar/${id}.json`);
const atharP = t => `<p>${esc(t).replace(/﴿[^﴾]*﴾/g, m => `<span class="qv">${m}</span>`)}</p>`;
function atharItem(it) {
  const [first, ...more] = it.p;
  return `<div class="ath">${atharP(first)}
    ${more.length ? `<details class="rdx"><summary>تتمة كلام الباحث</summary>${more.map(atharP).join('')}</details>` : ''}
    ${it.note ? `<p class="muted"><b>تنبيه من مثابة:</b> ${esc(it.note)}</p>` : ''}</div>`;
}
const atharSrc = s => `«${esc(s.title)}» لـ${esc(s.author)}، بحث معاصر، من ${esc(s.kind)}`;
async function atharHTML(k) {
  const at = META.athar?.keys[k];
  if (!at) return '';
  let h = '';
  for (const [id, i] of at) {
    const d = await atharOf(id);
    h += `<div class="rd">${atharItem(d.items[i])}<div class="src">${atharSrc(d.source)} · <a href="#ath/${id}/${i + 1}">باب ${esc(d.name)}</a></div></div>`;
  }
  return `<div class="lay"><h3>أثر القراءتين</h3>${h}</div>`;
}
// القراءات الشاذة وما وافق المتواتر من غير العشرة (من «معجم القراءات» للخطيب): ملف لكل سورة data/shadh/{s}.json
const shadhOf = s => (META.shadh_surahs || []).includes(s) ? getJSON(`data/shadh/${s}.json`) : Promise.resolve(null);
const shWho = w => esc(w.qari ? `${w.p} عن ${w.qari}` : w.p) + (w.via ? ` <small class="muted">من رواية ${esc(w.via)}</small>` : '') + (w.khulf ? ' بخلف' : '') + (w.mode ? ` (${esc(w.mode)})` : '') + (w.note ? ` <small class="muted">(${esc(w.note)})</small>` : '');
// توجيه القراءات الشاذة (المحتسب لابن جني…): ملف لكل سورة data/tawjih/{s}.json، و«items» مواقع القراءات في ملف الشواذ
const tawjihOf = s => (META.tawjih_surahs || []).includes(s) ? getJSON(`data/tawjih/${s}.json`) : Promise.resolve(null);
const tjText = t => esc(t).replace(/\n/g, '<br>');
function tjEntry(e, d, withReport) {
  const s = d.sources[e.src]?.source || {};
  return `<details class="shtjx"><summary>توجيه ${esc(s.author || '')} في «${esc((s.title || '').split(' ')[0])}»</summary>
    ${withReport ? `<div class="muted">${esc(e.report)}</div>` : ''}
    <div class="shtjt">${tjText(e.tawjih)}</div>
    <div class="src">${esc(s.title || '')} لـ${esc(s.author || '')}، ج${arS(e.vol)} ص${arS(e.page)}${s.url ? ` · <a href="${esc(s.url)}" target="_blank" rel="noopener">المصدر</a>` : ''}</div></details>`;
}
function shItem(it, d, tj) {
  const who = [...it.who.map(shWho), ...(it.anon ? [esc(it.anon)] : [])].join('، ');
  const multi = it.keys.length > 1 ? it.keys.map(k => words.get(k)?.h).filter(Boolean).join(' ') : '';
  return `<div class="sh ${it.class}">
    <div><b class="sht">${esc(it.text)}</b> ${it.desc ? `<span class="muted">${esc(it.desc)}</span>` : ''}${multi ? ` <small class="muted">(في «${esc(multi)}»)</small>` : ''}</div>
    ${who ? `<div>قرأ بها: ${who}</div>` : ''}
    ${it.ten?.length ? `<div>ومن العشرة: ${esc(it.ten.join('، '))}</div>` : ''}
    ${it.shadh_who?.length ? `<div>ونُسبت من غير طرق النشر إلى: ${esc(it.shadh_who.map(x => typeof x === 'string' ? x : [x.p, x.khulf && 'بخلف', x.via && 'من طريق ' + x.via].filter(Boolean).join(' ')).join('، '))}</div>` : ''}
    ${it.tawjih ? `<div class="shtj"><b>التوجيه:</b> ${esc(it.tawjih)}</div>` : ''}
    ${it.tawjih_ithaf ? `<div class="shtj"><b>التوجيه في الإتحاف:</b> ${esc(it.tawjih_ithaf)}</div>` : ''}
    ${it.note ? `<div class="muted">${esc(it.note)}</div>` : ''}
    <div class="src">«${esc(it.quote)}» — ${esc(d.source?.title || 'معجم القراءات')} ${it.vol ? arS(it.vol) + '/' : ''}${arS(it.page)}</div>
    ${(tj?.list || []).filter(e => e.items.includes(it.i)).map(e => tjEntry(e, tj.d, false)).join('')}</div>`;
}
async function shadhHTML(k) {
  const [d, td] = await Promise.all([shadhOf(surahOfKey(k)), tawjihOf(surahOfKey(k))]);
  const its = d?.items.map((it, i) => ({ ...it, i })).filter(it => it.keys.includes(k)) || [];
  const tl = td?.entries.filter(e => e.keys.includes(k)) || [];
  if (!its.length && !tl.length) return '';
  const tj = { d: td, list: tl };
  // توجيه لم يُربط بقراءة من قراءات المعجم: يُعرض بعدها بنص روايته
  const loose = tl.filter(e => !e.items.some(i => its.some(it => it.i === i)));
  const sh = its.filter(it => it.class === 'shadh'), mw = its.filter(it => it.class !== 'shadh');
  let h = `<div class="lay shl"><h3>القراءات الشاذة</h3>`;
  // القسمان مفتوحان: ما خالف المتواتر، وما وافقه من قراءة غير العشرة
  h += `<h4 class="shh">ما خالف المتواتر${sh.length ? ` (${arS(sh.length)})` : ''}</h4>`;
  h += sh.length ? sh.map(it => shItem(it, d, tj)).join('') : '<div class="none">لا قراءة شاذة مخالفة مذكورة في هذه الكلمة.</div>';
  if (mw.length) h += `<h4 class="shh">ما وافق المتواتر من قراءة غير العشرة (${arS(mw.length)})</h4>${mw.map(it => shItem(it, d, tj)).join('')}`;
  if (loose.length) h += `<h4 class="shh">ومن كتب التوجيه</h4>${loose.map(e => `<div class="sh">${tjEntry(e, td, true)}</div>`).join('')}`;
  return h + `<div class="src">من «معجم القراءات» لعبد اللطيف الخطيب. الشاذ: ما لم يرد في النشر والطيبة والشاطبية والدرة ولو نُسب إلى أحد العشرة.</div></div>`;
}
function citation(k, sp) {
  const [s, a] = k.split(':');
  let t = `«${words.get(k)?.h || k}» (${surahName(+s)} ${ar(a)})`;
  if (sp) {
    t += ': ' + sp.wujuh.map(w => `${w.text} ${w.desc ? '(' + w.desc + ')' : ''}: ${w.attrs.map(x => x.who + (x.khulf ? ' بخلف' : '')).join('، ')}`).join(' — ');
    const a0 = sp.wujuh[0]?.attrs[0];
    if (a0) t += `. ${srcLabel(a0.src, a0.vol, a0.page)}.`;
  }
  return t + `\nمكنز: ${location.origin}${location.pathname}#w/${k}`;
}
async function openWord(k) {
  S.sel = k;
  document.querySelectorAll('.w.on').forEach(e => e.classList.remove('on'));
  document.querySelectorAll(`.w[data-k="${k}"]`).forEach(e => e.classList.add('on'));
  const [s, a] = k.split(':').map(Number);
  if (!words.has(k)) { const ay = await ayatOf(s); const w = ay?.a.find(x => x.n === a)?.w.find(x => x[0] === k); if (w) words.set(k, {h: w[1], x: w[2], t: w[3]}); }
  const w = words.get(k) || {};
  const {d, spans: own} = await spansFor([k]);
  let spans = own.filter(sp => usulOk(sp, LENS()));
  // القراءة الممتدة على أكثر من كلمة تُعرض كاملة، وتُعلَّم كلماتها كلها في المصحف
  if (own.some(isFarsh)) {
    const ak = (await ayatOf(s))?.a.find(v => v.n === a)?.w.map(x => x[0]) || [k];
    await loadAyahWords(ak);
    const linked = linkFarsh((await spansFor(ak)).spans).filter(sp => sp.keys.includes(k));
    spans = [...linked, ...own.filter(sp => !isFarsh(sp) && usulOk(sp, LENS()))];
    for (const sp of linked) for (const x of sp.keys) document.querySelectorAll(`.w[data-k="${x}"]`).forEach(e => e.classList.add('on'));
  }
  let h = `<div class="wh"><span class="big">${esc(w.h || '')}</span><span class="key">${k}</span></div>
    <div class="muted">سورة ${esc(surahName(s))}، الآية ${ar(a)}</div>`;
  // مصحف التجويد: أحكام التجويد وحدها، بلا شيء من القراءات
  if (S.tajweed) { await openTajweedWord(k, s, a, w, h); return; }
  // زر المرجع: «الشاطبية والدرة» (الأبيات ثم التيسير ثم التحبير) أو «الطيبة» (بيت الطيبة ثم النشر)
  h += `<div class="pmseg" role="radiogroup">${[['sd', 'الشاطبية والدرة'], ['tayyiba', 'الطيبة']].map(([m, t]) =>
    `<button type="button" data-pm="${m}" class="${LENS() === m ? 'on' : ''}" role="radio" aria-checked="${LENS() === m}">${t}</button>`).join('')}</div>`;
  if (spans.length) {
    const farsh = spans.filter(sp => sp.wujuh.some(w => w.kind === 'farsh')), usul = spans.filter(sp => !farsh.includes(sp));
    h += wordSummary(spans, d);
    // كل القراء يظهرون دائمًا والمختارون مميَّزون، بلا زر «المختارون فقط» (بطلب صاحب المشروع)
    if (farsh.length) {
      h += `<div class="lay grp"><h3>الخلاف في الفرش</h3></div>`;
      for (const sp of farsh) h += spanHTML(sp, d, {bare: true, usul, nus: await farshNus(sp)});
    }
    if (usul.length) {
      h += `<div class="lay grp"><h3>الخلاف في الأصول</h3></div>`;
      for (const sp of usul) {
        const nus = LENS() === 'tayyiba' ? await nashrNus(sp, d) : await babNus(sp);
        h += `<div class="ublk">${spanHTML(sp, d, {bare: true, nus})}</div>`;
      }
    }
  }
  h += await tawjihMtHTML(k) + await tawjihUsulHTML(k, spans.filter(sp => !isFarsh(sp)), d) + await atharHTML(k);
  if (d) { for (const pt of d.waqf || []) waqfOf.set(pt.k, pt); h += waqfHTML([k], d); }
  if (!spans.length) h += `<div class="lay"><h3>الخلاف</h3><div class="none">لا يوجد خلاف بين القراء في هذه الكلمة.</div></div>`;
  const th = await tahriratHTML([[s, a]]) + await thKutubHTML([[s, a]]) + await izwHTML([k]);
  if (th) h += `<div class="lay"><h3>تحريرات الآية من طريق ${LENS() === 'sd' ? 'الشاطبية' : 'الطيبة'}</h3>${th}</div>`;
  const gh = await ghHTML([k]);
  if (gh) h += `<div class="lay"><h3>الكلمة في كتب القراءات السبع</h3>${gh}</div>`;
  h += await raddHTML(k);
  h += await shadhHTML(k);
  h += wordInMushafs(w);
  h += '<div id="wordAudio"></div>';
  const issue = `${REPO}/issues/new?title=${encodeURIComponent('خطأ في ' + k)}&body=${encodeURIComponent('الكلمة: ' + (w.h || '') + ' (' + k + ')\nالرابط: ' + location.href + '\n\nالخطأ:\n')}`;
  h += `<div class="acts"><a class="btn" href="#a/${s}/${a}">صفحة الآية</a>${typeof Player !== 'undefined' && Player.has() ? '<button class="btn o" id="listen">استمع من هنا</button>' : ''}<button class="btn o" id="cite">نسخ للاستشهاد</button><a class="btn o" href="${issue}" target="_blank" rel="noopener">إبلاغ عن خطأ</a></div>`;
  $('#pbody').innerHTML = h;
  $('#panel').hidden = false;
  if (typeof Player !== 'undefined') Player.wordAudio(k, $('#wordAudio'));
  $('#pbody').querySelectorAll('[data-pm]').forEach(b => b.onclick = () => { S.pm = b.dataset.pm; localStorage.setItem('maknaz.pm', S.pm); openWord(k); });
  if ($('#listen')) $('#listen').onclick = () => Player.playKey(k);
  $('#cite').onclick = () => navigator.clipboard.writeText(citation(k, spans[0])).then(() => toast('نُسخ'));
}
function closePanel() {
  $('#panel').hidden = true; S.sel = null;
  document.querySelectorAll('.w.on').forEach(e => e.classList.remove('on'));
  if (location.hash.startsWith('#w/')) history.replaceState(null, '', `#p/${S.page}`);
}
function toast(t) {
  const e = document.createElement('div'); e.className = 'toast'; e.textContent = t;
  document.body.append(e); setTimeout(() => e.remove(), 1600);
}

// ——— صفحة الآية ———
// تقرير القراءات لمجموعة كلمات (آية أو صفحة): الفرش أولًا موضعًا موضعًا (والقراءة الممتدة على أكثر من كلمة موضعٌ واحد) مع الشواهد،
// ثم الأصول مجموعةً بقاعدتها مع كلماتها وشاهدها مرة واحدة، ويختار القارئ أبوابها المعروضة
const UB_HIDE = () => { try { return new Set(JSON.parse(localStorage.getItem('maknaz.ub') || '[]')); } catch (e) { return new Set(); } };
const babOf = sp => (sp.wujuh.find(w => !w.hafs) || sp.wujuh[0])?.bab || 'أصول';
async function khilafReport(keys, d, spans) {
  await loadAyahWords(keys);
  const sel = SEL(), hide = UB_HIDE(), mine = sp => S.all || !sel.length || spanDiffers(sp);
  let h = `<div class="pmseg" role="radiogroup">${[['sd', 'الشاطبية والدرة'], ['tayyiba', 'الطيبة']].map(([m, t]) =>
    `<button type="button" data-pm="${m}" class="${LENS() === m ? 'on' : ''}" role="radio" aria-checked="${LENS() === m}">${t}</button>`).join('')}</div>
    ${sel.length ? `<p class="muted">المختارون: ${esc(sel.map(r => r.rawi).join('، '))}.</p>` : ''}`;
  // الفرش أولًا ثم الأصول، في الشاطبية والدرة والطيبة
  h += '<section><h2>الفرش</h2>';
  const farsh = linkFarsh(spans).filter(mine).sort((x, y) => keys.indexOf(x.keys[0]) - keys.indexOf(y.keys[0]));
  if (!farsh.length) h += '<div class="none">لا خلاف في الفرش هنا.</div>';
  for (const sp of farsh) {
    const t = sp.keys.length > 1 && sp.linked ? sp.wujuh.find(w => w.hafs)?.text || sp.keys.map(k => words.get(k)?.h).join(' ') : sp.keys.map(k => words.get(k)?.h || k).join(' ');
    h += `<div class="mawdi"><h3><a href="#w/${sp.keys[0]}" style="color:inherit;text-decoration:none">${esc(t)}</a> <small class="muted" style="font-family:var(--ui);font-size:14px">${esc(surahName(+sp.keys[0].split(':')[0]))} ${ar(sp.keys[0].split(':')[1])}</small></h3>${spanHTML(sp, d, {bare: true, nus: await farshNus(sp)})}</div>`;
  }
  // الأصول: القاعدة الواحدة في مواضعها كلها مرة واحدة
  const usul = spans.filter(sp => !isFarsh(sp) && mine(sp) && usulOk(sp, LENS())), rules = new Map();
  for (const sp of usul) { const id = sp.rule != null ? 'r' + sp.rule : 's' + sp.id; if (!rules.has(id)) rules.set(id, []); rules.get(id).push(sp); }
  const abwab = [...new Set([...rules.values()].map(g => babOf(g[0])))];
  h += '</section><section><h2>الأصول</h2>';
  if (!abwab.length) h += '<div class="none">لا خلاف في الأصول هنا.</div>';
  else {
    h += `<div class="ubab" aria-label="الأبواب المعروضة">${abwab.map(b => `<button type="button" data-ub="${esc(b)}" aria-pressed="${!hide.has(b)}">${esc(b)} (${ar([...rules.values()].filter(g => babOf(g[0]) === b).reduce((n, g) => n + g.length, 0))})</button>`).join('')}</div>`;
    for (const g of rules.values()) {
      if (hide.has(babOf(g[0]))) continue;
      const sp = g[0], title = (sp.rule != null && d?.rules?.[sp.rule]?.title) || babOf(sp);
      const ws = g.flatMap(x => [x.keys[0]]).map(k => `<a href="#w/${k}">${esc(words.get(k)?.h || k)}<small>${ar(k.split(':')[1])}</small></a>`).join('');
      // الوجه بوصفه لا بلفظ كلمة بعينها، لأن القاعدة تعم مواضعها
      const gen = g.length > 1 ? {...sp, wujuh: sp.wujuh.map(w => ({...w, text: w.desc || w.text, desc: ''}))} : sp;
      const nus = LENS() === 'tayyiba' ? await nashrNus(sp, d) : await babNus(sp);
      h += `<div class="mawdi"><h3 style="font-family:var(--ui);font-size:18px">${esc(title)} <small class="muted">${esc(babOf(sp))}</small></h3>
        <div class="uwords">${ws}</div>${spanHTML(gen, d, {bare: true, nus})}</div>`;
    }
  }
  h += '</section>';
  const refs = [...new Set(keys.map(k => k.split(':').slice(0, 2).join(':')))].map(x => x.split(':').map(Number));
  const th = await tahriratHTML(refs, refs.length === 1) + await thKutubHTML(refs) + await izwHTML(refs.map(x => x.join(':')));
  if (th) h += `<section><h2>التحريرات من طريق ${LENS() === 'sd' ? 'الشاطبية' : 'الطيبة'}</h2>${th}</section>`;
  const gh = await ghHTML(refs.map(x => x.join(':')));
  if (gh) h += `<section><h2>في كتب القراءات السبع</h2>${gh}</section>`;
  return h;
}
function bindReport(root, again) {
  root.querySelectorAll('[data-pm]').forEach(b => b.onclick = () => { S.pm = b.dataset.pm; localStorage.setItem('maknaz.pm', S.pm); again(); });
  root.querySelectorAll('[data-ub]').forEach(b => b.onclick = () => {
    const x = UB_HIDE(), n = b.dataset.ub; x.has(n) ? x.delete(n) : x.add(n);
    localStorage.setItem('maknaz.ub', JSON.stringify([...x])); again();
  });
}
// قراءات الصفحة كاملة (#k/رقم الصفحة)
async function renderPageK(n) {
  const pd = await pageData(n), el = $('#pagek');
  const keys = (pd?.l || []).flatMap(L => (L.k || []).map(w => w.k).filter(Boolean));
  if (!keys.length) { el.innerHTML = '<div class="loading">لا توجد هذه الصفحة.</div>'; return; }
  for (const L of pd.l) for (const w of L.k || []) if (w.k && !words.has(w.k)) words.set(w.k, {h: w.h, x: w.x, t: w.t});
  const bySurah = new Map();
  for (const k of keys) { const x = surahOfKey(k); if (!bySurah.has(x)) bySurah.set(x, []); bySurah.get(x).push(k); }
  let h = `<div class="crumb"><a href="#p/${n}">المصحف، الصفحة ${ar(n)}</a><span>·</span><span>الجزء ${ar(juzOf(n))}</span></div>
    <h1>قراءات الصفحة ${ar(n)}</h1>`;
  // صفحة فيها سورتان: يُعرض تقرير كل سورة ببياناتها
  for (const [x, ks] of bySurah) {
    const r = await spansFor(ks);
    if (bySurah.size > 1) h += `<h2>سورة ${esc(surahName(x))}</h2>`;
    h += r.d ? await khilafReport(ks, r.d, r.spans) : '<div class="none">لم يُدخل الخلاف في هذه السورة بعد.</div>';
  }
  h += `<div class="anav">${n > 1 ? `<a class="btn o" href="#k/${n - 1}">› الصفحة السابقة</a>` : '<span></span>'}${n < META.pages ? `<a class="btn o" href="#k/${n + 1}">الصفحة التالية ‹</a>` : ''}</div>`;
  el.innerHTML = h;
  bindReport(el, () => renderPageK(n));
}
async function renderAyah(s, a) {
  const ay = await ayatOf(s), x = ay?.a.find(v => v.n === a);
  const el = $('#ayah');
  if (!x) { el.innerHTML = '<div class="loading">لا توجد هذه الآية.</div>'; return; }
  for (const w of x.w) words.set(w[0], {h: w[1], x: w[2], t: w[3]});
  const r = RW(), useRw = !MUSHAF().glyph;
  const keys = x.w.map(w => w[0]);
  const {d, spans} = await spansFor(keys);
  for (const sp of spans) for (const k of sp.keys) addSpan(k, sp);
  for (const pt of d?.waqf || []) waqfOf.set(pt.k, pt);
  const total = META.surahs[s - 1].ayat;
  const prev = a > 1 ? `#a/${s}/${a - 1}` : s > 1 ? `#a/${s - 1}/${META.surahs[s - 2].ayat}` : null;
  const next = a < total ? `#a/${s}/${a + 1}` : s < 114 ? `#a/${s + 1}/1` : null;
  let h = `<div class="crumb"><a href="#p/${x.p}">المصحف، الصفحة ${ar(x.p)}</a><span>·</span><span>الجزء ${ar(juzOf(x.p))}</span></div>
    <h1>سورة ${esc(surahName(s))}، الآية ${ar(a)}</h1>
    <div class="atext"${useRw ? ` style="font-family:'rw-${r.font}'"` : ''}>${x.w.map(w => { const t = useRw ? textOf({h: w[1], t: w[3]}, r) : w[1]; return t == null ? '' : `<button class="w${differs(w[0]) ? ' x' + (w[2] || 'f') : ''}${waqfDiffers(w[0]) ? ' wq' : ''}" data-k="${w[0]}">${esc(t)}</button>`; }).join(' ')} <span class="an">﴿${ar(a)}﴾</span></div>
    <p class="muted">${esc(mushafLabel())}. ورقم الآية هنا على العدّ الكوفي.</p>
    ${s >= 93 && (a === 1 || a === total) ? '<p class="tkb-a">بين سور الختم تكبير عند من رواه: <a href="#takbir">التكبير عند الختم</a></p>' : ''}
    <section><h2>القراءات في الآية</h2>`;
  h += spans.length ? await khilafReport(keys, d, spans) : `<div class="none">لا خلاف مسجّلًا في هذه الآية بعد.</div>`;
  h += `</section>
    <section><h2>الآية في مصاحف الروايات</h2>${ayahInMushafs(x)}</section>
    <section><h2>أثر القراءات في الوقف والابتداء</h2>${waqfHTML(keys, d) || `<div class="none">لا موضع وقف يتغير بالقراءة مسجّلًا في هذه الآية.</div>`}</section>
    <section><h2>الآية بالروايات مسموعة</h2><div id="cmpBox"><div class="none">جارٍ التحميل…</div></div></section>
    <section><h2>قريبًا في صفحة الآية</h2><div class="none">مواضعها في المتون وشروحها، والمظانّ.</div></section>
    <div class="anav">${prev ? `<a class="btn o" href="${prev}">› الآية السابقة</a>` : '<span></span>'}${next ? `<a class="btn o" href="${next}">الآية التالية ‹</a>` : ''}</div>`;
  el.innerHTML = h;
  bindReport(el, () => renderAyah(s, a));
  if (typeof Player !== 'undefined') { Player.paint(); Player.compare(s, a, $('#cmpBox')); }
  scrollTo(0, 0);
}

// ——— العدسة: المتن والرواية والطريق ———
function saveLens() { localStorage.setItem('maknaz.lens', JSON.stringify({matn: S.matn, picks: S.picks, tariq: S.tariq})); }
function loadLens() {
  try {
    const x = JSON.parse(localStorage.getItem('maknaz.lens'));
    if (!x || !MATN[x.matn]) return false;
    if (x.rid && !x.rids) x.rids = [x.rid];
    if (!x.picks && x.rids) x.picks = x.rids.map(i => pk(x.matn, i));
    S.matn = x.matn; S.picks = (x.picks || []).filter(p => MATN[p.split(':')[0]] && META.riwayat.some(r => r.id === +p.split(':')[1]));
    S.tariq = x.tariq || null; return true;
  } catch (e) {}
  return false;
}
const riwayatOf = m => META.riwayat.filter(r => m === 'tayyiba' || r.matn === m);
function turuqOptions(rid) {
  const t = META.turuq[rid] || [], top = t.filter(x => !x.parent);
  let h = '<option value="">كل الطرق</option>';
  for (const p of top) {
    h += `<option value="${p.id}">طريق ${esc(p.name)}</option>`;
    for (const c of t.filter(x => x.parent === p.id)) h += `<option value="${c.id}">— ${esc(c.name)} عن ${esc(p.name)}</option>`;
  }
  return h;
}
// منتقي القراء والرواة: يُختار القارئ (براوييه) أو الراوي وحده، وأكثر من واحد
function pickerHTML() {
  const qurra = [];
  for (const r of riwayatOf(S.matn)) { let q = qurra.find(x => x.name === r.qari); if (!q) qurra.push(q = {name: r.qari, rs: []}); q.rs.push(r); }
  return `<div class="pick">${qurra.map(q => {
    const on = q.rs.filter(r => S.picks.includes(pk(S.matn, r.id))).length;
    return `<div class="pq"><button type="button" class="qb${on === q.rs.length ? ' on' : on ? ' half' : ''}" data-q="${esc(q.name)}">${esc(q.name)}</button>${q.rs.map(r =>
      `<button type="button" class="rb${S.picks.includes(pk(S.matn, r.id)) ? ' on' : ''}" data-r="${r.id}">${esc(r.rawi)}</button>`).join('')}</div>`;
  }).join('')}${S.picks.length ? '<button type="button" class="clr" data-clear>إلغاء الكل</button>' : ''}</div>`;
}
function selLabel() {
  const parts = [];
  for (const m of Object.keys(MATN)) {
    const sel = SEL().filter(r => r.m === m), out = [];
    for (const r of sel) {
      const both = riwayatOf(m).filter(x => x.qari === r.qari);
      if (both.every(x => S.picks.includes(pk(m, x.id)))) { if (!out.includes(r.qari)) out.push(r.qari); } else out.push(r.rawi);
    }
    if (out.length) parts.push(`${MATN[m]}: ${out.join('، ')}`);
  }
  return parts.join(' · ') || 'لا أحد (حفص)';
}
function mushafLabel() {
  const M = MUSHAF();
  if (!S.picks.length) return 'لم يُختر أحد: مصحف حفص على الأصل وعدّه الكوفي، بلا علامات خلاف';
  if (M.mixed) return 'اختلفت أمصار المختارين: المصحف الكوفي (حفص) وعدّه، ومواضع خلافهم معلَّمة';
  if (M.r.tk) return `نص ${rwName(M.r)} مركّب من مواضع الخلاف (مسودة)، والعدّ ${COUNT_NAME[M.count]}`;
  const by = M.misr === 'shami' ? 'لا يتوفر بعدُ مصحف شامي، فالنص نص حفص' : `بنص مصحف ${rwName(M.r)}`;
  return `المصحف ${MISR_NAME[M.misr]} (${by})، والعدّ ${COUNT_NAME[M.count]}`;
}
function lensControls(pfx, inline) {
  const one = oneRid();
  return `<div class="seg" role="radiogroup" aria-label="المتن">${Object.entries(MATN).map(([k, v]) =>
      `<button type="button" data-matn="${k}" class="${S.matn === k ? 'on' : ''}" role="radio" aria-checked="${S.matn === k}">${v}${(n => n ? ` <small class="cnt">${ar(n)}</small>` : '')(S.picks.filter(x => x.startsWith(k + ':')).length)}</button>`).join('')}</div>
    ${inline ? pickerHTML() : `<div class="fld">القراء والرواة<button type="button" class="pickb" id="${pfx}pk">${esc(selLabel())} ▾</button></div>`}
    ${S.matn === 'tayyiba'
      ? (one ? `<label class="fld">الطريق<select id="${pfx}tq">${turuqOptions(one)}</select></label>` : '<span class="fixed">الطريق يُختار حين تختار من الطيبة راويًا واحدًا</span>')
      : `<span class="fixed">${MATN_TARIQ[S.matn]}</span>`}`;
}
function bindPicker(root, onChange) {
  root.querySelectorAll('[data-q]').forEach(b => b.onclick = () => {
    const ids = riwayatOf(S.matn).filter(r => r.qari === b.dataset.q).map(r => pk(S.matn, r.id));
    const all = ids.every(i => S.picks.includes(i));
    S.picks = all ? S.picks.filter(i => !ids.includes(i)) : [...new Set([...S.picks, ...ids])];
    S.tariq = null; onChange();
  });
  root.querySelectorAll('[data-r]').forEach(b => b.onclick = () => {
    const i = pk(S.matn, b.dataset.r);
    S.picks = S.picks.includes(i) ? S.picks.filter(x => x !== i) : [...S.picks, i];
    S.tariq = null; onChange();
  });
  root.querySelectorAll('[data-clear]').forEach(b => b.onclick = () => { S.picks = []; S.tariq = null; onChange(); });
}
function bindLens(root, pfx, onChange) {
  root.querySelectorAll('[data-matn]').forEach(b => b.onclick = () => {
    S.matn = b.dataset.matn;  // المتن هنا لتصفح رواته، ولا يُلغي اختيارات المتون الأخرى
    onChange();
  });
  bindPicker(root, onChange);
  const pk = root.querySelector(`#${pfx}pk`);
  if (pk) pk.onclick = () => { const p = $('#lensPick'); p.hidden = !p.hidden; };
  const tq = root.querySelector(`#${pfx}tq`);
  if (tq) { tq.value = S.tariq || ''; tq.onchange = e => { S.tariq = e.target.value ? +e.target.value : null; onChange(); }; }
}
function renderBar() {
  const bar = $('#lens'), r = RW(), lp = $('#lensPick'), open = lp ? !lp.hidden : false;

  $('#lensBody').innerHTML = `<div id="lensPick" class="lens-pick"${open ? '' : ' hidden'}>${pickerHTML()}</div>
    <div class="lens-in">${lensControls('b')}
    <span class="lens-note">${esc(mushafLabel())}</span></div>`;
  const on = () => { saveLens(); renderBar(); applyLens(); };
  bindLens(bar.querySelector('.lens-in'), 'b', on);
  bindPicker(bar.querySelector('#lensPick'), on);
  if (typeof Player !== 'undefined') Player.render();  // المصاحف المرتلة تتبع المختارين
}
// لوحة الكلمة في مصحف التجويد: الكلمة وأحكامها وأبيات شواهدها، ولا شيء من القراءات
// رواة مصحف التجويد: اختيار مستقل عن مصحف القراءات (maknaz.tjpicks)، وبلا اختيار فحفص وحده
const TJ_SEL = () => (S.tjPicks || []).map(i => META.riwayat.find(r => r.id === i)).filter(Boolean).map(r => ({...r, m: r.matn}));
function tjPickerHTML() {
  const qurra = [];
  for (const r of META.riwayat) { let q = qurra.find(x => x.name === r.qari); if (!q) qurra.push(q = {name: r.qari, rs: []}); q.rs.push(r); }
  return `<details class="tjpk"${S.tjPicks?.length ? ' open' : ''}><summary>الرواة: ${S.tjPicks?.length ? esc(TJ_SEL().map(rawiName).join('، ')) : 'حفص وحده'}</summary>
    <div class="pick">${qurra.map(q => `<div class="pq"><span class="qb">${esc(q.name)}</span>${q.rs.map(r =>
      `<button type="button" class="rb${S.tjPicks?.includes(r.id) ? ' on' : ''}" data-tjr="${r.id}">${esc(r.rawi)}</button>`).join('')}</div>`).join('')}
    ${S.tjPicks?.length ? '<button type="button" class="clr" data-tjclear>حفص وحده</button>' : ''}</div></details>`;
}
async function openTajweedWord(k, s, a, w, h) {
  const {d, spans} = await spansFor([k]);
  h += tjPickerHTML();
  h += await tajweedHTML(k, spans, d, TJ_SEL()) || `<div class="lay"><div class="none">لا حكم مسجّل في هذه الكلمة.</div></div>`;
  h += '<div id="wordAudio"></div>';
  h += `<div class="acts">${typeof Player !== 'undefined' && Player.has() ? '<button class="btn o" id="listen">استمع من هنا</button>' : ''}<a class="btn o" href="#j">أحكام التجويد ومواضعها</a></div>`;
  $('#pbody').innerHTML = h;
  $('#panel').hidden = false;
  if (typeof Player !== 'undefined') Player.wordAudio(k, $('#wordAudio'));
  if ($('#listen')) $('#listen').onclick = () => Player.playKey(k);
  const save = () => { localStorage.setItem('maknaz.tjpicks', JSON.stringify(S.tjPicks)); openWord(k); };
  $('#pbody').querySelectorAll('[data-tjr]').forEach(b => b.onclick = () => { const i = +b.dataset.tjr; S.tjPicks = S.tjPicks.includes(i) ? S.tjPicks.filter(x => x !== i) : [...S.tjPicks, i]; save(); });
  $('#pbody').querySelectorAll('[data-tjclear]').forEach(b => b.onclick = () => { S.tjPicks = []; save(); });
}
// المصحفان في القائمة العليا: مصحف القراءات (الأصل) ومصحف التجويد. لكلٍّ مفتاحه ولوحته
function setMode(mode) {
  S.mode = mode; S.tajweed = mode === 'tj'; S.rwList = mode === 'q';  // «الروايات» تفتح قائمة المصاحف أولًا
  localStorage.setItem('maknaz.mode', mode);
  if (S.view !== 'mushaf') { S.rwKeep = S.rwList; location.hash = `#p/${S.page}`; return; }
  closePanel(); renderBar(); applyLens(); markMode();
}
function markMode() {
  const inM = S.view === 'mushaf';
  $('#lens').classList.toggle('no-pick', HAFS_MODE());  // لا أثر لاختيار الرواة فيه: يبقى شريط التلاوة وحده
  $('#lens').hidden = inM && S.tajweed;
  document.querySelectorAll('.tops [data-mode]').forEach(b => {
    if (inM && b.dataset.mode === S.mode) b.setAttribute('aria-current', 'page'); else b.removeAttribute('aria-current');
  });
}
// فوق المصحف: مفتاح «المصحف الجامع، الروايات»، ومع الجامع زرّان يُظهران علامتيه أو يخفيانهما، ومع الروايات زر الرواية المعروضة يفتح قائمة المصاحف: كل قارئ وراوياه،
// واختيار الراوي يفتح مصحفه وحده على الصفحة نفسها. سبعة منها نصها مصحف المجمع المطبوع، والباقي مركّب (tarkib.js) وعليه تنبيهه
const MARJA = [['sd', 'الشاطبية والدرة <small>(العشر الصغرى)</small>'], ['tayyiba', 'الطيبة <small>(العشر الكبرى)</small>']];
const RW_SEG = [['h', 'المصحف الجامع'], ['q', 'الروايات']];
const rwCur = () => S.picks.length === 1 ? META.riwayat.find(r => r.id === +S.picks[0].split(':')[1]) : S.picks.length ? null : META.riwayat.find(r => r.rawi === 'حفص');
function rwbarHTML() {
  let h = `<div class="rwseg" role="group" aria-label="عرض المصحف">${RW_SEG.map(([m, t]) =>
    `<button type="button" data-seg="${m}" aria-pressed="${S.mode === m}">${t}</button>`).join('')}</div>`;
  if (S.mode === 'h') return h + Hamish.keyHTML();
  if (S.mode !== 'q') return h;
  const cur = rwCur(), tay = S.picks[0]?.startsWith('tayyiba:');
  if (S.rwList) {
    const qurra = new Map();
    for (const r of META.riwayat) { if (!qurra.has(r.qari)) qurra.set(r.qari, []); qurra.get(r.qari).push(r); }
    return h + `<div class="pmseg rwm" role="group" aria-label="المرجع">${MARJA.map(([m, t]) => `<button type="button" data-rwm="${m}" class="${(m === 'tayyiba') === !!tay ? 'on' : ''}" aria-pressed="${(m === 'tayyiba') === !!tay}">${t}</button>`).join('')}</div>
      <h2>اختر المصحف</h2><div class="rwl">${[...qurra].map(([q, rs]) => `<div class="rwq"><b>${esc(q === 'خلف' ? 'خلف العاشر' : q)}</b><div>${rs.map(r =>
      `<button type="button" data-rw="${r.id}" class="${r.ed ? '' : 'tk'}" aria-pressed="${r === cur}">${esc(r.rawi)}</button>`).join('')}</div></div>`).join('')}</div>
      <p class="rwk">الإطار المتصل: مصحف مجمع الملك فهد. والمتقطع: مركّب في مكنز، مسودة تحتاج مراجعة متخصص.${tay ? ' ونص الصفحة على العشر الصغرى، وتُعلَّم فيه المواضع التي زادت فيها الطيبة، وتُذكر أوجهها بجانبها.' : ''}</p>`;
  }
  return h + `<button type="button" class="rwnow" data-rwlist>${cur ? `${esc(cur.rawi)} عن ${esc(cur.qari === 'خلف' ? 'خلف العاشر' : QARI_GEN[cur.qari] || cur.qari)}` : `${ar(S.picks.length)} رواة مختارون`}${tay && cur ? '، الطيبة' : ''} <small>غيّر الرواية ▾</small></button>` +
    (cur && !cur.ed ? tarkibNote(cur) : '');
}
// ما خالفت فيه الرواية حفصًا يُكتب بالأخضر لأنه متواتر، وما زادته الطيبة بالأزرق: كل خلاف يظهر في الوصل، إلا المد فلا يُلوَّن (وتفصيله في لوحة الكلمة)
const RW_PLAIN = new Set(['المد والقصر', 'وقف حمزة وهشام على الهمز', 'إمالة هاء التأنيث وما قبلها في الوقف', 'الوقف على مرسوم الخط']);
// ما زادته الطيبة للراوي المختار على مرجعه (الشاطبية أو الدرة) في الكلمة: مواضعها وأوجهها الزائدة.
// الفرش موضع واحد للمرجعين، والأصول لكل مرجع مواضعه فتُقابل بلفظ الوجه ووصفه في الباب نفسه.
// وما لا ذكر له في مرجعه فهو فيه على وجه حفص
// ووجه الفرش قد يُدخل مرتين باختلاف صورة التنوين أو الوصف، فيُقابل بلفظه، وبما لا يظهر في اللفظ من إشمام ونحوه
const farshSig = w => [...w.text.replace(/[ࣰٗ]/g, 'ً').replace(/[ࣱٞ]/g, 'ٌ').replace(/[ࣲٖ]/g, 'ٍ').replace(/ٱ/g, 'ا').replace(/ؤ/g, 'ء').replace(/[\u06d6-\u06dc\u06e0\u06e1\u0652\u0653\u0640]/g, '')
  .matchAll(/[^\u064b-\u065f\u0670\u06dd-\u06ed\u08f0-\u08f2][\u064b-\u065f\u0670\u06dd-\u06ed\u08f0-\u08f2]*/g)].map(([c]) => c[0] + [...c.slice(1)].sort().join('')).join('') +
  '|' + ['إشمام', 'اختلاس', 'روم', 'تسهيل', 'سكت', 'إدخال'].filter(t => (w.desc || '').includes(t)).join();
const sameFarsh = (x, y) => { const [a, p] = farshSig(x).split('|'), [b, q] = farshSig(y).split('|'); return p === q && (a === b || a.startsWith(b + ' ') || b.startsWith(a + ' ') || a.endsWith(' ' + b) || b.endsWith(' ' + a)); };
const TAY = {};
function tayAdds(k) {
  const x = SEL()[0], y = {...x, m: x.matn}, id = `${x.id}:${k}`;
  if (TAY[id]) return TAY[id];
  const sps = spansOf.get(k) || [], sig = w => `${w.text}/${w.desc || ''}`, out = [];
  for (const sp of sps) {
    if (k === '3:80:2') continue;  // ﴿ولا يأمركم﴾: رفع الراء في النشر مقابل النصب، وأبو عمرو فيه على أصله في الإسكان والاختلاس
    if (!usulOk(sp, 'tayyiba') || lensSpan(sp, 'tayyiba').other) continue;
    const mine = wajhOf(sp, x);
    let had;
    if (isFarsh(sp)) { const h = wajhOf(sp, y); if (!h.length) continue; had = w => h.some(o => sameFarsh(o, w)); }
    else {
      const old = sps.filter(o => !isFarsh(o) && babOf(o) === babOf(sp) && o.keys.join() === sp.keys.join()).flatMap(o => wajhOf(o, y)), h = new Set(old.map(sig));
      had = w => h.has(sig(w)) || (w.hafs && (!old.length || old.some(o => o.hafs)));
    }
    const add = mine.filter(w => !had(w));
    if (add.length) out.push({sp, add});
  }
  return TAY[id] = out;
}
function rwDiffers(w, r) {
  const x = {...SEL()[0]};
  if (x.rawi === 'حفص') return false;
  x.m = x.matn;  // نص الصفحة على مرجع الراوي من الشاطبية أو الدرة ولو اختيرت الطيبة
  const t = textOf(w, r);
  return (t != null && letters(t) !== letters(w.h)) || (spansOf.get(w.k) || []).some(sp => (isFarsh(sp) || !RW_PLAIN.has(babOf(sp))) && wajhOf(sp, x).some(v => !v.hafs));
}
// تنبيه النص المركّب، ومفتاح العلامات التي ترد في الوجه المعروض (يُملأ بعد رسمه)
const TK_KEY = [[/\u065c(?!م)/, 'رٜىٰ', 'إمالة'], [/\u06ea/, 'ر۪ىٰ', 'تقليل'], [/\u06dc/, 'لۡۜ', 'سكت'], [/ص\u06ec/, 'ص۬', 'إشمام الصاد زايًا'],
  [/[قسغجح]\u06ec/, 'ق۬يلَ', 'إشمام الكسر الضم'], [/[\u0876\u0879\u0887]/, 'ءَ\u0876', 'همزة مسهّلة أو مبدلة']];
const tarkibNote = r => `<details class="tkn"><summary>مسودة تحتاج مراجعة متخصص</summary>نص هذه الرواية مركّب من مواضع الفرش والأصول في مكنز على رسم مصحف ${r.rawi === 'قنبل' ? 'البزي' : 'حفص'}، وصلًا لا وقفًا، وعلامات الوقف منه. وما فيه للراوي وجهان كُتب أحدهما، والآخر في لوحة الكلمة.<div class="tkk"></div></details>`;
function tarkibKey() {
  const k = $('#rwbar .tkk'); if (!k) return;
  const t = [...document.querySelectorAll('#mushaf .w')].map(x => x.textContent).join(' ');
  k.innerHTML = TK_KEY.filter(([re]) => re.test(t)).map(([, s, n]) => `<span><i style="font-family:'rw-${Tarkib.fontOf(s)}'">${s}</i>${n}</span>`).join('');
}
const QARI_GEN = {'أبو عمرو': 'أبي عمرو', 'أبو جعفر': 'أبي جعفر'};
// فوق المصحف: مفتاح الألوان في مصحف التجويد، وأزرار الروايات في مصاحف الروايات، ولا شيء في غيرهما
function renderLegend() {
  const L = $('#legend');
  L.innerHTML = S.tajweed
    ? TJ_KEY.map(([c, t]) => `<span><i class="sw" style="background:${c}"></i>${t}</span>`).join('') +
      '<span class="muted">رواية حفص عن عاصم.</span><a class="muted" href="#j">أحكام التجويد ومواضعها</a>'
    : '';
  const B = $('#rwbar'), on = S.view === 'mushaf' && S.mode !== 'tj';
  B.hidden = !on; B.innerHTML = on ? rwbarHTML() : '';
  B.classList.toggle('open', on && S.mode === 'q' && !!S.rwList);
  Hamish.bindKey(B);
  B.querySelectorAll('[data-seg]').forEach(b => b.onclick = () => setMode(b.dataset.seg));
  B.querySelector('[data-rwlist]')?.addEventListener('click', () => { S.rwList = true; closePanel(); renderLegend(); });
  B.querySelectorAll('[data-rw]').forEach(b => b.onclick = () => {
    const r = META.riwayat.find(x => x.id === +b.dataset.rw);
    S.rwList = false; rwPick(r, S.picks[0]?.startsWith('tayyiba:')); applyLens();
  });
  B.querySelectorAll('[data-rwm]').forEach(b => b.onclick = () => {
    rwPick(rwCur() || META.riwayat.find(r => r.rawi === 'حفص'), b.dataset.rwm === 'tayyiba'); renderLegend();
  });
}
// اختيار الرواية ومرجعها: ولوحة الكلمة على المرجع نفسه
function rwPick(r, tay) {
  S.matn = tay ? 'tayyiba' : r.matn; S.picks = [pk(S.matn, r.id)]; S.tariq = null;
  S.pm = tay ? 'tayyiba' : 'sd'; localStorage.setItem('maknaz.pm', S.pm);
  saveLens(); renderBar();
}
function applyLens() {
  renderLegend();
  if (S.view === 'ayah') route(); else renderMushaf();
  if (!$('#panel').hidden && S.sel) openWord(S.sel);
}
// ——— مصاحف الروايات ———
// مصاحف المجمع الرقمية المتوفرة في «مرقوم»، ويُجمع منها ما اتفق في كتابة الكلمة أو الآية
const mushafs = () => META.riwayat.filter(r => r.ed);
function groupMushafs(textFn) {
  const g = new Map();
  for (const r of mushafs()) { const t = textFn(r); if (!g.has(t)) g.set(t, []); g.get(t).push(r); }
  return [...g];
}
// الفرق في الحروف لا في الضبط وحده: تُحذف علامات الضبط، وتُوحَّد صور ألف الوصل والياء المغربية
const letters = t => t.replace(/[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u0888-\u089F\u08CA-\u08FF\u0640]/g, '')
  .replace(/[ٱ\u0870-\u0887]/g, 'ا').replace(/[ىے]/g, 'ي').replace(/ۓ/g, 'ئ');
function wordInMushafs(w) {
  const g = groupMushafs(r => textOf(w, r));
  if (g.length < 2) return '';
  // مطويّ آخر اللوحة: أكثره يكرر الفرش، وفائدته ضبط الكلمة كما طُبع في مصحف كل رواية
  return `<details class="lay rwm"><summary>الكلمة في مصاحف الروايات (${ar(g.length)})</summary><div class="rwg">${g.map(([t, rs]) =>
    `<div class="rwr"><span class="rt" style="font-family:'rw-${rs[0].font}'">${t == null ? '<i class="muted">ليست في مصحفه</i>' : esc(t)}</span><span class="rn">${rs.map(r => esc(r.rawi)).join('، ')}</span></div>`).join('')}</div>
    <div class="src">من مصاحف مجمع الملك فهد الرقمية بالروايات، عبر «مرقوم».</div></details>`;
}
// نص الآية (على حدودها في العدّ الكوفي) في كل مصحف، والمصاحف المتفقة مجموعة
function ayahInMushafs(x) {
  const toks = x.w.map(w => ({k: w[0], h: w[1], t: w[3]}));
  for (const [i, t] of [...(x.z || [])].reverse()) toks.splice(i, 0, {k: null, h: null, t});
  const txt = r => toks.map(w => textOf(w, r)).filter(t => t != null).join(' ');
  const g = groupMushafs(txt);
  let h = g.length === 1 ? '<div class="none">لا تختلف المصاحف في كتابة هذه الآية وضبطها.</div>' : '';
  for (const [, rs] of g) {
    const r = rs[0];
    const body = toks.map(w => {
      const t = textOf(w, r);
      if (t == null) return '';
      const d = !w.h || letters(t) !== letters(w.h);
      return w.k ? `<button class="w${d ? ' dv' : ''}" data-k="${w.k}">${esc(t)}</button>` : `<span class="w0 dv" title="ليست في مصحف حفص">${esc(t)}</span>`;
    }).filter(Boolean).join(' ');
    h += `<div class="rwa"><div class="rn">${rs.map(x => esc(rwName(x))).join('، ')}</div><div class="rt" style="font-family:'rw-${r.font}'">${body}</div></div>`;
  }
  return h + '<div class="src">من مصاحف مجمع الملك فهد الرقمية بالروايات (عبر «مرقوم»). المنقوط ما خالف فيه المصحفُ حفصًا في حروفه لا في ضبطه وحده.</div>';
}

// ——— أحكام التجويد (#j، و#j/<رقم الحكم>/<السورة>) ———
async function renderTajweed(arg) {
  const el = $('#tajweed'), T = META.tajweed;
  if (!T) { el.innerHTML = '<div class="loading">لم تُدخل أحكام التجويد بعد.</div>'; return; }
  const [id, s0] = arg.split('/').map(Number), r = T.find(x => x.id === id);
  if (!r) {
    const babs = [...new Set(T.map(x => x.bab))];
    el.innerHTML = `<h1>أحكام التجويد</h1>
      <p class="muted">أحكام التجويد في رواية حفص عن عاصم، كل حكم بتعريفه وشاهده ومواضعه في المصحف كله. والألوان ألوان مصحف التجويد، ويُفعَّل من زر «مصحف التجويد» فوق المصحف. المواضع مولَّدة من نص حفص الموسوم بالتجويد (QUL).</p>
      ${babs.map(b => `<section><h2>${esc(b)}</h2><div class="tjc">${T.filter(x => x.bab === b).map(x =>
        `<a class="tjk" href="#j/${x.id}"><span><i class="sw" style="background:${x.color}"></i><b>${esc(x.title)}</b></span><span class="muted">${ar(x.n)} موضعًا</span><span class="d">${esc(x.rule)}</span></a>`).join('')}</div></section>`).join('')}`;
    return;
  }
  const keys = await getJSON(`data/tajweed/r${r.id}.json`) || [];
  const bySurah = new Map();
  for (const k of keys) { const s = surahOfKey(k); if (!bySurah.has(s)) bySurah.set(s, []); bySurah.get(s).push(k); }
  const s = bySurah.has(s0) ? s0 : bySurah.keys().next().value, d = await tajOf(s) || {};
  el.innerHTML = `<div class="crumb"><a href="#j">أحكام التجويد</a><span>·</span><span>${esc(r.bab)}</span></div>
    <h1><i class="sw" style="background:${r.color};width:22px;height:22px"></i>${esc(r.title)}</h1>
    <p>${esc(r.rule)}</p>
    ${r.verses.length ? `<div class="lay"><h3>الشاهد</h3>${r.verses.map(baytHTML).join('')}</div>` : ''}
    <section><h2>مواضعه: ${ar(keys.length)} كلمة في ${ar(bySurah.size)} سورة</h2>
    <label class="fld tjs">السورة<select id="tjS">${[...bySurah].map(([n, ks]) => `<option value="${n}"${n === s ? ' selected' : ''}>${ar(n)}. ${esc(surahName(n))} (${ar(ks.length)})</option>`).join('')}</select></label>
    <div class="tjlist">${(bySurah.get(s) || []).map(k => `<a href="#w/${k}" title="${k}">${d[k] ? tjWord(d[k], r.id) : k}<small>${arS(k.split(':')[1])}</small></a>`).join('')}</div></section>
    <p class="muted">مواضع الحكم من نص حفص الموسوم بالتجويد (QUL). والمعرّف سورة:آية:كلمة.</p>`;
  $('#tjS').onchange = e => { location.hash = `#j/${r.id}/${e.target.value}`; };
}

// ——— التوجيه ———
// التبويب الذي تُحمَّل بياناته يقول ذلك، ولا يبقى فارغًا كأنه معلّق
const waiting = sel => { const el = $(sel); if (el && !el.firstElementChild) el.innerHTML = '<p class="loading" role="status">جارٍ التحميل…</p>'; };
async function route() {
  const h = decodeURIComponent(location.hash.slice(1));
  let m;
  S.view = ''; markMode();  // يُعلَّم المصحف المختار في القائمة حين يُعرض المصحف
  if (/^h(\/|$)/.test(h)) {  // حفظ المتون انتقل إلى تعاهد: الروابط القديمة #h و#h/<رقم المتن> تحيل إليه
    const id = /^h\/(\d+)$/.exec(h);
    location.replace(`../تعاهد/#متون${id ? `/mk${id[1]}` : ''}`);
    return;
  }
  $('#lists').hidden = true; $('#isnad').hidden = true; $('#rwbar').hidden = true; $('#jm').hidden = true; document.body.classList.remove('in-jm');
  const tah = /^t(\/|$)/.test(h);
  $('#pagek').hidden = true; $('#tawjihv').hidden = !/^tj(\/|$)/.test(h);
  $('#tahdir').hidden = !tah; $('#lens').hidden = tah || S.tajweed; $('#legend').hidden = tah; $('#tajweed').hidden = true; $('#mutun').hidden = true;
  document.body.classList.toggle('in-tahdir', tah);
  if (tah) {  // منصة التحضير (tahdir.js)
    S.view = 'tahdir'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true;
    renderTahdir(h.slice(2)); scrollTo(0, 0);
    return;
  }
  const mt = /^m(\/|$)/.test(h);
  $('#mutun').hidden = !mt;
  if (mt) {  // مكتبة المتون (mutun.js)
    S.view = 'mutun'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true;
    $('#legend').hidden = true; $('#tilawat').hidden = true; $('#lens').hidden = true;
    waiting('#mutun'); await Mutun.render(h.slice(2)); if (!/^m\/\d+\/\d+$/.test(h)) scrollTo(0, 0);
    return;
  }
  const tjv = /^j(\/|$)/.test(h);
  $('#tajweed').hidden = !tjv; if (tjv) $('#legend').hidden = true;
  if (tjv) {  // أحكام التجويد
    S.view = 'tajweed'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true; $('#tilawat').hidden = true;
    document.title = 'أحكام التجويد — مكنز';
    renderTajweed(h.slice(2)); scrollTo(0, 0);
    return;
  }
  const tjl = /^tj(\/|$)/.test(h);
  if (tjl) {  // قائمة توجيه القراءات الشاذة (tawjih.js)
    S.view = 'tawjih'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true;
    $('#legend').hidden = true; $('#tilawat').hidden = true; $('#lens').hidden = true;
    waiting('#tawjihv'); await Tawjih.render(h.slice(3)); scrollTo(0, 0);
    return;
  }
  if ((m = h.match(/^(sh|x)(?:\/(\d+))?$/))) {  // قائمتا القراءات الشاذة والاعتراضات على المتواتر (lists.js)
    S.view = 'lists'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true;
    $('#legend').hidden = true; $('#tilawat').hidden = true; $('#lens').hidden = true; $('#lists').hidden = false;
    waiting('#lists'); await Lists.render(m[1], m[2] ? +m[2] : 0); scrollTo(0, 0);
    return;
  }
  if ((m = h.match(/^(tn|gn)(?:\/(\d+))?$/))) {  // «تحرير النشر» و«غيث النفع» كاملين (lists.js)
    S.view = 'lists'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true;
    $('#legend').hidden = true; $('#tilawat').hidden = true; $('#lens').hidden = true; $('#lists').hidden = false;
    await Lists[m[1] === 'tn' ? 'book' : 'ghayth'](m[2] ? +m[2] : 0); scrollTo(0, 0);
    return;
  }
  if ((m = h.match(/^th(?:\/([a-z]+)(?:\/(\d+)(?:\/(\d+))?)?)?$/))) {  // كتب التحريرات (lists.js)
    S.view = 'lists'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true;
    $('#legend').hidden = true; $('#tilawat').hidden = true; $('#lens').hidden = true; $('#lists').hidden = false;
    waiting('#lists'); if (!await Lists.tahrirat(m[1], +(m[2] || 0), m[3] && +m[3])) scrollTo(0, 0);
    return;
  }
  if ((m = h.match(/^ath(?:\/(anbiya|sira|usra)(?:\/(\d+))?)?$/))) {  // أثر القراءات في قصص الأنبياء والسيرة والأسرة (lists.js)
    S.view = 'lists'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true;
    $('#legend').hidden = true; $('#tilawat').hidden = true; $('#lens').hidden = true; $('#lists').hidden = false;
    scrollTo(0, 0); await Lists.athar(m[1], m[2] ? +m[2] : 0);
    return;
  }
  if ((m = h.match(/^takbir(?:\/([a-z]+))?$/))) {  // التكبير عند ختم المصحف (lists.js)
    S.view = 'lists'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true;
    $('#legend').hidden = true; $('#tilawat').hidden = true; $('#lens').hidden = true; $('#lists').hidden = false;
    waiting('#lists'); scrollTo(0, 0); await Lists.takbir(m[1]);
    return;
  }
  if (/^isnad(\/|$)/.test(h)) {  // شجرة الأسانيد (asanid.js)
    S.view = 'isnad'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true;
    $('#legend').hidden = true; $('#tilawat').hidden = true; $('#lens').hidden = true; $('#isnad').hidden = false;
    waiting('#isnad'); await Asanid.render(h.slice(6)); if (!/^isnad\/[^/]+\/./.test(h)) scrollTo(0, 0);
    return;
  }
  const jm = h.match(/^jm(?:\/(\d+))?$/);
  $('#jm').hidden = !jm; document.body.classList.toggle('in-jm', !!jm);
  if (jm) {  // مصحف الجمع (jmushaf.js)
    S.view = 'jm'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true;
    $('#legend').hidden = true; $('#tilawat').hidden = true; $('#lens').hidden = true;
    if (window.mathabaPreview && !window.mathabaPreview('mushaf-jam')) { $('#jm').innerHTML = '<p class="none">مصحف الجمع قريبًا إن شاء الله.</p>'; return; }
    await JMushaf.render(jm[1] ? +jm[1] : 0); scrollTo(0, 0);
    return;
  }
  const til = /^r(\/|$)/.test(h);
  $('#tilawat').hidden = !til; if (til) $('#legend').hidden = true;
  if (til) {  // فهرس المصاحف المرتلة (player.js)
    S.view = 'tilawat'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true;
    if (typeof Player !== 'undefined') Player.renderIndex(); scrollTo(0, 0);
    return;
  }
  if ((m = h.match(/^k\/(\d+)$/))) {  // قراءات الصفحة كاملة
    S.view = 'pagek'; $('#mushaf').hidden = true; $('#ayah').hidden = true; $('#panel').hidden = true; $('#pagek').hidden = false;
    S.page = Math.min(Math.max(1, +m[1]), META.pages); syncNav();
    document.title = `قراءات الصفحة ${ar(S.page)} — مكنز`;
    await renderPageK(S.page); scrollTo(0, 0);
    return;
  }
  if ((m = h.match(/^a\/(\d+)\/(\d+)$/))) {
    S.view = 'ayah'; $('#mushaf').hidden = true; $('#ayah').hidden = false;
    document.title = `سورة ${surahName(+m[1])} ${ar(m[2])} — مكنز`;
    $('#panel').hidden = true;
    await renderAyah(+m[1], +m[2]);
    const ay = await ayatOf(+m[1]); const x = ay?.a.find(v => v.n === +m[2]); if (x) { S.page = x.p; syncNav(); }
    return;
  }
  $('#mushaf').hidden = false; $('#ayah').hidden = true; S.view = 'mushaf'; S.rwList = !!S.rwKeep; S.rwKeep = false; markMode(); renderLegend();
  document.title = 'مَكْنَز — القرآن كما تُلُقّي';
  if ((m = h.match(/^w\/(\d+):(\d+):(\d+)$/))) {
    const [s, a] = [+m[1], +m[2]];
    const ay = await ayatOf(s), x = ay?.a.find(v => v.n === a);
    if (x) S.page = x.p;
    await renderMushaf();
    openWord(`${m[1]}:${m[2]}:${m[3]}`);
    return;
  }
  if ((m = h.match(/^p\/(\d+)$/))) S.page = +m[1];
  await renderMushaf();
}
const go = p => { location.hash = `#${S.view === 'jm' ? 'jm' : 'p'}/${Math.min(Math.max(1, p), META.pages)}`; };

async function init() {
  META = await getJSON('data/meta.json');
  // «ال عمران» بلا مدّ و«المائـدة» بتطويل في البيانات
  META.surahs.forEach(s => { s.name = s.name.replace(/\u0640/g, '').replace(/^ال عمران$/, 'آل عمران'); });
  // سكربتات التبويبات (المتون والتحضير…) بعد هذا الملف: قد تصل البيانات قبلها، فيُنتظر تمام الصفحة وإلا بقي التبويب فارغًا
  if (document.readyState === 'loading') await new Promise(ok => document.addEventListener('DOMContentLoaded', ok, {once: true}));
  const st = document.createElement('style');
  st.textContent = `@font-face{font-family:"quran-common";src:url(fonts/quran-common.woff2) format("woff2");font-display:block}
@font-face{font-family:"surah-name-v2";src:url(fonts/surah-name-v2.woff2) format("woff2");font-display:block}` +
    META.riwayat.filter(r => r.font).map(r => `@font-face{font-family:"rw-${r.font}";src:url(fonts/riwayat/${r.font}.ttf) format("truetype");font-display:block}`).join('');
  document.head.append(st);
  $('#surah').innerHTML = META.surahs.map(s => `<option value="${s.n}">${ar(s.n)}. ${esc(s.name)}</option>`).join('');
  $('#surah').onchange = e => go(META.surahs[e.target.value - 1].page);
  $('#page').onchange = e => go(+e.target.value);
  $('#prev').onclick = () => go(S.page - (S.view !== 'jm' && innerWidth >= 1150 && !ONE() ? 2 : 1));
  $('#next').onclick = () => go(S.page + (S.view !== 'jm' && innerWidth >= 1150 && !ONE() ? 2 : 1));
  $('#closeP').onclick = closePanel;
  try { S.tjPicks = (JSON.parse(localStorage.getItem('maknaz.tjpicks')) || []).filter(i => META.riwayat.some(r => r.id === i)); } catch (e) { S.tjPicks = []; }
  document.querySelectorAll('.tops [data-mode]').forEach(b => b.onclick = () => setMode(b.dataset.mode));
  document.addEventListener('click', e => {
    const mk = e.target.closest('#mushaf .mk');
    if (mk && typeof Player !== 'undefined' && Player.has()) {
      let p = mk.previousElementSibling; while (p && !p.dataset.k) p = p.previousElementSibling;
      if (p) { Player.playKey(p.dataset.k); return; }
    }
    const b = e.target.closest('.w[data-k]');
    if (b && ONE() && b.closest('.pg') && Hamish.show(b.dataset.k)) return;
    if (b && S.view !== 'tahdir' && S.view !== 'jm') { const k = b.dataset.k; history.replaceState(null, '', S.view === 'ayah' ? location.hash : `#w/${k}`); openWord(k); }
  });
  document.addEventListener('keydown', e => {
    if (e.target.matches('input,select')) return;
    if (e.key === 'Escape') closePanel();
    if (S.view !== 'mushaf') return;
    if (e.key === 'ArrowLeft') $('#next').click();
    if (e.key === 'ArrowRight') $('#prev').click();
  });
  let rt; addEventListener('resize', () => { clearTimeout(rt); rt = setTimeout(() => S.view === 'mushaf' && renderMushaf(), 150); });
  // تغيّر عرض المصحف بلا تغيّر النافذة (لوحة الآية عمودًا، والفهرس المثبّت): يعاد قياس الخط على ما بقي للوجه
  let mw = 0; new ResizeObserver(() => { const w = $('#mushaf').clientWidth; if (w && w !== mw) { mw = w; $('#mushaf').querySelectorAll('.pg').forEach(fit); } }).observe($('#mushaf'));
  // شريط التلاوة سطر واحد، وزر يفتح القراء والمتون (وبقية الخيارات على الجوال)، فيبقى للمصحف مكانه (style.css)
  const tg = document.createElement('button');
  tg.type = 'button'; tg.className = 'lens-tg'; tg.setAttribute('aria-expanded', 'false'); tg.textContent = 'القراء ▴';
  tg.onclick = () => { const on = $('#lens').classList.toggle('open'); tg.setAttribute('aria-expanded', String(on)); tg.textContent = on ? 'أغلق ▾' : 'القراء ▴'; };
  $('#lens').insertBefore(tg, $('#lensBody'));
  // التبويب المختار يبقى ظاهرًا في صف التبويبات على الجوال
  const topTab = () => setTimeout(() => { const n = document.querySelector('.tops'), c = n?.querySelector('[aria-current]'); if (c && n.scrollWidth > n.clientWidth) n.scrollBy({left: c.getBoundingClientRect().left + c.offsetWidth / 2 - innerWidth / 2}); }, 80);
  addEventListener('hashchange', topTab); topTab();
  addEventListener('hashchange', route);
  const known = loadLens();
  // من لم يختر مصحفًا بعد (أو كان على «المصحف بلا خلافات» قبل دمجه): المصحف الجامع، إلا من كان اختار رواة أو مصحف التجويد قبل هذه القائمة
  const md = localStorage.getItem('maknaz.mode'), other = S.picks.length > 1 || S.picks.some(x => META.riwayat.find(r => r.id === +x.split(':')[1])?.rawi !== 'حفص');
  S.mode = MODES.includes(md) ? md : md === 's' ? 'h' : localStorage.getItem('maknaz.tajweed') ? 'tj' : known && other ? 'q' : 'h';
  S.tajweed = S.mode === 'tj';
  renderBar();
  route();
  if (typeof Player !== 'undefined') Player.init();
}
init();
