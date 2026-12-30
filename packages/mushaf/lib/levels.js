// مستويات لوحة المصحف: الكلمة، والصفحة، وعلوم السورة (ومستوى الآية هو ألواح الأقسام في lenses.js).
// لكل مستوى تبويبات ثابتة، وكل تبويب يقرأ ما ينشره قسمه من بيانات، وما لم يُدخل بعد يقال إنه لم يُدخل،
// لا إنه غير موجود. حيث يكون للعلم أكثر من مصدر تظهر أزرار المصادر فيختار القارئ (srcs أدناه).
import { site, getJSON, esc, ar, plural, marqumWords, fasilaText } from './lenses.js';
import { ROOT, balaghaFor, balaghaLink } from './words.js';
import { jamiHtml } from './jami.js';

const fasrData = (s) => getJSON(`${site.fasr.home}data/s/${s}.json`);
const gharibOf = (s) => getJSON(`${ROOT}data/gharib/${s}.json`);
const statsOf = (s) => getJSON(`${ROOT}data/stats/${s}.json`);
const tafseelOf = (s) => getJSON(`${ROOT}data/tafseel/${s}.json`);
const uslubOf = (s) => getJSON(`${ROOT}data/uslub/${s}.json`);
const jadwalOf = (s) => getJSON(`${ROOT}data/jadwal/${s}.json`);
const jadwalIrabOf = (s) => getJSON(`${ROOT}data/jadwal-irab/${s}.json`);
const jamiOf = (s) => getJSON(`${ROOT}data/jami/${s}.json`);
const kutubOf = (b, part, s) => getJSON(`${ROOT}data/kutub/${b}-${part}/${s}.json`);
const khilafOf = (s) => getJSON(`${site.maknaz.home}data/khilaf/${s}.json`);
// القراءات الشاذة من «معجم القراءات» (مكنز: data/shadh/{s}.json)
const shadhOf = (s) => getJSON(`${site.maknaz.home}data/shadh/${s}.json`);
// توجيه القراءات الشاذة في مكنز («المحتسب»…): data/tawjih/{s}.json، و«items» مواقع القراءات في data/shadh/{s}.json
const tawjihOf = (s) => getJSON(`${site.maknaz.home}data/tawjih/${s}.json`);
const waqfIdx = () => getJSON(`${site.marqum.home}data/waqf.json`);
const waqfOf = (s) => getJSON(`${site.marqum.home}data/waqf/${s}.json`);
const afnanOf = (s) => getJSON(`${site.afnan.home}data/a/${s}.json`);
const muted = (t) => `<p class="muted">${t}</p>`;
const row = (k, v) => `<tr><th>${k}</th><td>${v}</td></tr>`;
const table = (rows) => `<table class="kv"><tbody>${rows.filter(Boolean).join('')}</tbody></table>`;
const afnanTag = (e) => ''; // وسوم الحالة لا تظهر للقارئ

// أزرار المصادر: لكل مصدر زر، ويظهر نصّ المختار وحده
export function srcs(list) {
  if (list.length < 2) return list[0]?.html ?? '';
  return `<div class="srcs"><div class="src-chips" role="tablist">${list.map((x, i) =>
    `<button type="button" class="chip" role="tab" data-src="${i}" aria-pressed="${i === 0}">${esc(x.name)}</button>`).join('')}</div>` +
    list.map((x, i) => `<div class="src-pane"${i ? ' hidden' : ''}>${x.html}</div>`).join('') + '</div>';
}
if (typeof document !== 'undefined') document.addEventListener('click', (e) => {
  const b = e.target.closest?.('.src-chips [data-src]');
  if (!b) return;
  const box = b.closest('.srcs');
  box.querySelectorAll('[data-src]').forEach((x) => x.setAttribute('aria-pressed', String(x === b)));
  box.querySelectorAll(':scope > .src-pane').forEach((p, i) => (p.hidden = i !== +b.dataset.src));
});

// ---------- منهج الإحصاء ----------
export const STATS_METHOD = `<details class="method"><summary>منهج الإحصاء</summary><ol>
<li>تُعدّ الكلمة بصيغتها كما رُسمت في مصحف المدينة بحروفها وحركاتها، فـ«الرَّحِيمُ» غير «الرَّحِيمِ»، و«وَٱللَّهُ» غير «ٱللَّهُ»؛ لأن السوابق واللواحق جزء من الكلمة.</li>
<li>لا تدخل في العدّ علامات الوقف والرموز المضافة إلى الرسم.</li>
<li>الكلمة ما بين فراغين في المصحف، على تقسيم الكلمات المعتمد في مثابة (سورة:آية:كلمة).</li>
<li>ترتيب الموضع: رقم هذا الموضع بين مواضع الصيغة نفسها على ترتيب المصحف.</li>
<li>الجذر من بيانات الصرف في فسر، ولا جذر للحروف المقطعة وكثير من الحروف والأسماء المبنية. وترتيب الجذر: مكانه بين الجذور مرتبة من الأكثر ورودًا.</li>
<li>تُعدّ الحروف من الرسم الإملائي للكلمة، وتُردّ صور الهمزة والألف إلى حروفها (أ إ آ ٱ ألفًا، ؤ واوًا، ئ ى ياءً، ة هاءً)، ولا تُعدّ الهمزة المفردة حرفًا.</li>
<li>الحركات من رسم المصحف: الفتحة والضمة والكسرة والسكون والشدة والتنوين بأنواعه.</li>
<li>أعداد الآي ومواضع الخلاف فيها من مرقوم، وهي على الأعداد الستة المشهورة.</li>
</ol><p class="muted">هذه الأرقام تُحسب آليًّا، وقد تختلف عن إحصاءات أخرى بحسب منهج العدّ.</p></details>`;

// ---------- «الجدول» ----------
function jadwalCite(jd, g) {
  const pg = g.p.length ? `، ج${ar(g.p[0][0])} ص${ar(g.p[0][1])}${g.p.length > 1 ? `–${ar(g.p[g.p.length - 1][1])}` : ''}` : '';
  const span = g.a[0] === g.a[1] ? '' : ` (الكلام على الآيات ${ar(g.a[0])}–${ar(g.a[1])} معًا)`;
  return `<p class="muted">${esc(jd.book.title)}، ${esc(jd.book.author)}${pg}${span}. <a href="${jd.book.source}" target="_blank" rel="noopener">المصدر</a>.</p>`;
}

// ---------- كتب الإعراب والصرف: خيارات للقارئ ----------
const groupAt = (d, a) => d?.g?.find((x) => x.a[0] <= a && a <= x.a[1]);
const bookItem = (x) => `<p>${x[0] ? `<b>(${esc(x[0])})</b> ` : ''}${esc(x[1]).replace(/\n/g, '<br>')}</p>`;
// بنود مربوطة بالكلمات: بند الكلمة أولًا، ثم كلام الآية كله مطويًّا، ثم العزو
function itemsPane(d, g, list, key, what) {
  const mine = list.filter((x) => x[2].includes(key));
  return (mine.length ? mine.map(bookItem).join('') : muted(`لم يُربط بهذه الكلمة بندٌ من ${what} في «${d.book.title}»، فانظر كلامه على ${g.a[0] === g.a[1] ? 'الآية' : 'الآيات'}.`)) +
    `<details${mine.length ? '' : ' open'}><summary>${what} في ${g.a[0] === g.a[1] ? 'الآية' : 'الآيات'} كله</summary>${list.map(bookItem).join('')}</details>` + jadwalCite(d, g);
}
// «التفصيل»: ## عنوان وجه، و**لفظ القرآن**، و[١] إحالة إلى حاشيته
const tafseelHtml = (t, fn = []) => esc(t).replace(/\*\*([^*]+?)\*\*/g, '<b>$1</b>').split('\n').filter((x) => x.trim())
  .map((x) => (x.startsWith('## ') ? `<p><b>${x.slice(3)}</b></p>` : `<p>${x}</p>`)).join('') +
  (fn.length ? `<details><summary>الحواشي</summary>${fn.map(([n, x]) => `<p>[${ar(n)}] ${esc(x)}</p>`).join('')}</details>` : '');
const parasOf = (t) => t.split('\n').map((x) => `<p>${esc(x)}</p>`).join('');

// ---------- الكلمة ----------
export const WORD_TABS = [['mana', 'المعنى'], ['qiraat', 'القراءات'], ['sarf', 'التصريف'], ['bayan', 'البيان'], ['irab', 'الإعراب'], ['uslub', 'الأسلوب'], ['waqf', 'الوقف والابتداء'], ['rasm', 'الرسم'], ['stats', 'الإحصاءات']];

export async function wordLevel(key, p, tab) {
  const [s, a] = key.split(':').map(Number);
  const d = await fasrData(s);
  const w = d?.words?.[key] || {};
  const html = await WORD[tab]?.(key, s, a, p, w).catch(() => '') ;
  return { t: w.t || '', html: html || muted('لا بيانات في هذا التبويب لهذه الكلمة بعد.') };
}
export const WORD = {
  async mana(key, s) {
    const gh = await gharibOf(s);
    const g = gh?.w?.[key] || [];
    if (!g.length) return muted('لم يُدخل لهذه الكلمة غريب في فسر.') + `<a class="more" href="${site.fasr.home}كلمة/${key}/">الكلمة في فسر ←</a>`;
    // «أضف إلى مفرداتي» (lib/vocab.js): يحفظ الكلمة مع أول معنى، ويراجعها القارئ في /مفرداتي/
    const vb = `<button type="button" class="btn ghost vocab-add" data-vocab="${key}" data-m="${esc(g[0][3])}" data-src="${esc(g[0][0])}">＋ أضف إلى مفرداتي</button>`;
    return vb + srcs(g.map((x) => ({ name: x[0], html: `<p>${esc(x[3])}</p><p class="muted">${esc(x[0])}${x[1] ? `، ${esc(x[1])}` : ''}${x[2] ? `، ${esc(x[2])}` : ''}</p>` }))) +
      `<a class="more" href="${site.fasr.home}كلمة/${key}/">الكلمة في فسر ←</a>`;
  },
  // مجمل القراءات: متواترة وشاذة فقط مع توجيهها، بلا شواهد وبلا تفريق بين الشاطبية والطيبة (التفصيل في مكنز)
  async qiraat(key, s) {
    const [kh, shd, tj] = await Promise.all([khilafOf(s), shadhOf(s), tawjihOf(s)]);
    // الفرش في spans، ومواضع الأصول المطّردة مضغوطة في occ وقوالبها في rules (انظر build_site.py في مكنز)
    const who = (v) => [...new Set((v.attrs || []).map((x) => x.who))].join('، ');
    const li = (text, v, note) => `<li><span class="q">${esc(text)}</span>${who(v) ? ` <span class="muted">${esc(who(v))}</span>` : ''}${note ? ` <small class="muted">(${esc(note)})</small>` : ''}</li>`;
    const mut = [
      ...(kh?.spans || []).filter((x) => x.keys.includes(key)).flatMap((x) => x.wujuh.map((v) => li(v.text, v))),
      // قواعد النشر ("m": "t") تعرضها عدسة «الطيبة» في مكنز؛ والمجمل هنا من قواعد الشاطبية والدرة
      ...(kh?.occ || []).filter((o) => o[2].includes(key) && kh.rules?.[o[1]]?.m !== 't').flatMap(([, tk, , , texts]) => {
        const r = kh.rules?.[tk];
        return texts.map((t, i) => li(t, r?.wujuh?.[i] || {}, r?.title));
      }),
    ];
    const tjE = (e, rep) => {
      const src = tj.sources[e.src]?.source || {};
      return `<details><summary>توجيه ${esc(src.author || '')} في «${esc((src.title || '').split(' ')[0])}»</summary>${rep ? `<p class="muted">${esc(e.report)}</p>` : ''}${parasOf(e.tawjih)}<p class="muted">${esc(src.title || '')}، ج${e.vol} ص${e.page}</p></details>`;
    };
    const tl = (tj?.entries || []).filter((e) => e.keys.includes(key));
    const items = (shd?.items || []).map((x, i) => ({ ...x, i })).filter((x) => x.class === 'shadh' && x.keys.includes(key));
    const shw = (x) => [...x.who.map((w) => w.p + (w.via ? ` (من رواية ${w.via})` : '')), ...(x.anon ? [x.anon] : [])].join('، ');
    const sh = items.map((x) => `<li><span class="q">${esc(x.text)}</span> <span class="muted">${esc(x.desc || '')}${shw(x) ? ': ' + esc(shw(x)) : ''}</span>` +
      (x.tawjih ? `<p><b>التوجيه:</b> ${esc(x.tawjih)}</p>` : '') + tl.filter((e) => e.items.includes(x.i)).map((e) => tjE(e)).join('') + '</li>');
    const loose = tl.filter((e) => !e.items.some((i) => items.some((x) => x.i === i))).map((e) => `<li><span class="q">${esc(e.quote)}</span>${tjE(e, true)}</li>`);
    const more = `<a class="more" href="${site.maknaz.home}#w/${key}">التفصيل والشواهد في مكنز ←</a>`;
    if (!mut.length && !sh.length && !loose.length) return muted(kh ? 'لا يوجد خلاف بين القراء في هذه الكلمة.' : 'تعذّر جلب بيانات مكنز.') + more;
    return `<h4>القراءات المتواترة</h4>` + (mut.length ? `<ul class="wujuh">${mut.join('')}</ul>` : muted('لا خلاف بين القراء العشرة في هذه الكلمة.')) +
      (sh.length || loose.length ? `<h4>القراءات الشاذة</h4><ul class="wujuh">${sh.join('')}${loose.join('')}</ul>` : '') + more;
  },
  // الصرف والبيان والإعراب من أكثر من كتاب بأزرار المصادر؛ المعتمد أولًا («الجدول»)، ثم الدرويش والدعاس، ثم «التفصيل»
  async sarf(key, s, a, p, w) {
    const [jd, dw] = await Promise.all([jadwalOf(s), kutubOf('darwish', 'sarf', s)]);
    const list = [];
    const g = groupAt(jd, a);
    if (g?.sarf) list.push({ name: 'الجدول', html: itemsPane(jd, g, g.sarf, key, 'الصرف') });
    const gd = groupAt(dw, a);
    if (gd?.lugha) list.push({ name: 'الدرويش', html: itemsPane(dw, gd, gd.lugha, key, 'اللغة والصرف') });
    if (!w.t && !list.length) return '';
    const corpus = table([w.root && row('الجذر', esc(w.root)), w.lemma && row('الأصل', esc(w.lemma)), w.wazn && row('الباب', esc(w.wazn)),
      w.prefix && row('السابقة', esc(w.prefix)), w.suffix && row('اللاحقة', esc(w.suffix)), w.sarf && row('الصرف', esc(w.sarf))]);
    return (list.length ? srcs(list) : muted('لا صرف لهذه الآية في كتب الصرف المدخلة.')) +
      (w.t ? `<details><summary>بيانات آلية من المدونة القرآنية</summary>${corpus}</details>` : '') +
      `<a class="more" href="${site.fasr.home}كلمة/${key}/">الكلمة في فسر ←</a>`;
  },
  // البيان: نكت «موسوعة التفسير البلاغي» المربوطة بالكلمة، و«الجدول» للآية
  async bayan(key, s, a) {
    const [jd, dw, bl] = await Promise.all([jadwalOf(s), kutubOf('darwish', 'bayan', s), getJSON(`${ROOT}data/balagha/${s}.json`)]);
    const q = (t) => esc(t).replace(/﴿[^﴾]*﴾/g, (x) => `<span class="q">${x}</span>`);
    const nk = balaghaFor(bl, key);
    const hq = (nk.length ? nk.map((n) => `<p><a href="${balaghaLink(key, n)}"><b>${q(n[0])}</b></a>${n[1] ? `<br><span class="muted">${q(n[1])}</span>` : ''}</p>`).join('')
      : muted('لا نكتة مربوطة بهذه الكلمة بعينها في «موسوعة التفسير البلاغي».')) +
      `<a class="more" href="${site.fasr.home}آية/${s}/${a}/#hqsa">التفسير البلاغي للآية في فسر ←</a>`;
    const pane = (d, g) => (g.bayan ? parasOf(g.bayan) : muted('لا بلاغة لهذه الآية فيه.')) +
      (g.fawaid ? `<details><summary>الفوائد</summary>${parasOf(g.fawaid)}</details>` : '') + jadwalCite(d, g);
    const list = [];
    const g = groupAt(jd, a);
    if (g?.bayan || g?.fawaid) list.push({ name: 'الجدول', html: pane(jd, g) });
    const gd = groupAt(dw, a);
    if (gd) list.push({ name: 'الدرويش', html: pane(dw, gd) });
    list[nk.length || !list.length ? 'unshift' : 'push']({ name: 'موسوعة التفسير البلاغي', html: hq });
    return srcs(list);
  },
  async irab(key, s, a) {
    const [jd, dw, da, ir, jm, d] = await Promise.all([jadwalIrabOf(s), kutubOf('darwish', 'irab', s), kutubOf('daas', 'irab', s), tafseelOf(s), jamiOf(s), fasrData(s)]);
    const list = [];
    const jami = d?.words && jamiHtml(jm, s, a, (k) => d.words[k]?.t || '', key);
    if (jami) list.push({ name: 'الجامع', html: jami });
    for (const [name, d] of [['الجدول', jd], ['الدرويش', dw], ['الدعاس', da]]) {
      const g = groupAt(d, a);
      if (g?.irab) list.push({ name, html: itemsPane(d, g, g.irab, key, 'الإعراب') });
    }
    const x = ir?.a?.[a];
    if (x) list.push({ name: 'التفصيل', html: `<p class="muted">إعراب الآية كلها:</p>${tafseelHtml(x[0], x[2])}
      <p class="muted">${esc(ir.book?.title || '')}${ir.book?.author ? `، ${esc(ir.book.author)}` : ''}${x[1] ? `، ${esc(x[1])}` : ''}</p>` });
    if (!list.length) return muted('لم يُدخل إعراب هذه الآية بعد.');
    return srcs(list) + `<a class="more" href="${site.fasr.home}آية/${s}/${a}/#${jami ? 'الإعراب-الجامع' : 'irab'}">الإعراب في فسر ←</a>`;
  },
  // اختيارات أصحاب كتب الوقف والابتداء في الكلمة، بلفظهم ومعزوّة، مرتبين بوفاة المؤلف (من مرقوم)
  async waqf(key, s) {
    const [W, d] = await Promise.all([waqfIdx(), waqfOf(s)]);
    if (!W) return muted('تعذّر جلب بيانات الوقف من مرقوم.');
    const bk = Object.fromEntries(W.books.map((b) => [b.key, b]));
    const n = W.books.filter((b) => W.counts?.[b.key]).length;
    const es = (d?.w?.[d?.k?.[key]] || []).slice().sort((x, y) => (bk[x.b]?.death || 1e4) - (bk[y.b]?.death || 1e4));
    const more = `<a class="more" href="${site.marqum.home}waqf.html#${s}:${String(key).split(':')[1]}">قارن الآية كلها في جميع كتب الوقف ←</a>`;
    if (!es.length) return muted(`لم يُنقل في هذه الكلمة حكم من كتب الوقف والابتداء المدخلة (${ar(n)} كتب).`) + more;
    const neg = (g) => /قبيح|لا يوقف|ليس ب|غير جائز/.test(g);
    const by = new Set(es.map((e) => e.b));
    return `<p>حكم في الوقف على هذه الكلمة ${plural(by.size, 'كتاب', 'كتب', 'كتابًا', 'كتابان')} من ${ar(n)} كتب مدخلة:</p><ul class="waqf-b">${es.map((e) => {
      const b = bk[e.b] || { short: e.b };
      return `<li><b>${esc(b.short)}</b>${b.death ? ` <span class="muted">(ت ${ar(b.death)}هـ)</span>` : ''}: <span class="${neg(e.g) ? 'neg' : 'pos'}">${esc(e.g)}</span>` +
        `<details><summary>نصّه</summary><blockquote>${esc(e.q || '')}</blockquote><p class="muted">${esc(b.title || '')}${e.l ? `، ${esc(e.l)}` : ''}${e.source_url ? ` · <a href="${esc(e.source_url)}" target="_blank" rel="noopener">المصدر</a>` : ''}</p></details></li>`;
    }).join('')}</ul><p class="muted">خلوّ كتاب من حكم لا يعني أنه يوافق أو يخالف.</p><p class="wq-x"><button type="button" class="btn" data-waqf-x="card" data-waqf-k="${key}">بطاقة المقارنة</button> <button type="button" class="btn" data-waqf-x="pdf" data-waqf-k="${key}">ملف PDF</button></p>` + more;
  },
  // الأسلوب: عضيمة، «دراسات لأسلوب القرآن الكريم» (data/uslub/adhima.json، انظر scripts/uslub/extract.py)
  // ما رُبط بهذه الكلمة أولًا، ثم سائر ما في الآية مجموعًا على أبواب الكتاب.
  async uslub(key, s, a, p) {
    const u = p ? await uslubOf(p) : null;
    const ref = `${s}:${a}`, all = (u?.e || []).filter((e) => e.r === ref);
    if (!all.length) return muted(u ? 'لم يذكر عضيمة هذه الآية في «دراسات لأسلوب القرآن الكريم»، أو لم تُطابق إحالته بعد.' : 'تعذّر جلب بيانات الأسلوب لهذه الصفحة.');
    const pg = (id) => { const x = u.pg[id]; return `<a href="${u.src.link}${id}" target="_blank" rel="noopener">${ar(x[0])}/${ar(x[1])}</a>`; };
    const one = (e) => {
      const head = [u.h[e.h], e.l].filter(Boolean).map(esc).join(' › ');
      return `<div class="us">${head ? `<p><b>${head}</b></p>` : ''}` +
        (e.q ? `<p class="q">﴿${esc(e.q)}﴾</p>` : '') +
        (e.n || []).map((t) => `<p>${esc(t)}</p>`).join('') +
        `<p class="muted">${pg(e.p)}${e.fix ? `، ورقمها في المطبوع ${ar(e.fix.replace(':', ': '))}` : ''}</p></div>`;
    };
    const groups = (list, open) => {
      const by = new Map();
      for (const e of list) (by.get(e.c) || by.set(e.c, []).get(e.c)).push(e);
      return [...by].map(([c, es]) => { const ch = u.c[c];
        return `<details${open ? ' open' : ''}><summary>${esc(ch.title)} <small class="muted">(${esc(ch.sec)}${es.length > 1 ? `، ${ar(es.length)}` : ''})</small></summary>${es.map(one).join('')}</details>`; }).join('');
    };
    const mine = all.filter((e) => e.w?.includes(key)), rest = all.filter((e) => !e.w?.includes(key));
    return (mine.length ? `<h4>في هذه الكلمة</h4>${groups(mine, true)}` : '') +
      (rest.length ? `<h4>في الآية</h4>${groups(rest, !mine.length && rest.length < 3)}` : '') +
      `<p class="muted">${esc(u.src.author)} (ت ${ar(u.src.death)}هـ)، ${esc(u.src.book)}.</p>` +
      `<a class="more" href="${site.fasr.home}آية/${s}/${a}/#uslub">الأسلوب في فسر ←</a>`;
  },
  async rasm(key, s, a, p) {
    const mq = p ? await marqumWords(p) : null;
    const mw = mq?.find((x) => x.key === key);
    if (!mq) return muted('تعذّر جلب بيانات مرقوم لهذه الصفحة.');
    if (!mw) return muted('لم تُطابق الكلمة في بيانات مرقوم.');
    const body = (mw.fas ? `<p><b>${mw.fas.all ? 'العدّ' : 'خلاف في العدّ'}:</b> ${fasilaText(mw.fas)}.</p>` : '') + (mw.diff.length
      ? `<p>يختلف رسمها في مصاحف الروايات:</p><ul>${mw.diff.map(([r, t]) => `<li>${esc(r)}: <span class="q">${esc(t)}</span></li>`).join('')}</ul>`
      : '<p>لا يختلف رسم حروفها في مصاحف الروايات السبع في مرقوم.</p>');
    return body + `<a class="more" href="${site.marqum.home}">مرقوم ←</a>`;
  },
  async stats(key, s, a, p, w) {
    const st = await statsOf(s);
    const x = st?.w?.[key];
    if (!x) return '';
    return table([row('الكلمة', `<span class="q">${esc(w.t)}</span>`), row('تكرارها في المصحف', ar(x[0])), row('عدد السور التي وردت فيها', ar(x[1])),
      row('عدد الآيات التي وردت فيها', ar(x[2])), row('ترتيب هذا الموضع بين مواضعها', `${ar(x[3])} من ${ar(x[0])}`),
      ...(x.length > 4 ? [row('جذرها', esc(w.root)), row('تكرار الجذر في المصحف', ar(x[4])), row('عدد السور التي ورد فيها الجذر', ar(x[5])),
        row('عدد الآيات التي ورد فيها الجذر', ar(x[6])), row('ترتيب الجذر بين الجذور كثرةً', ar(x[7]))] : [row('جذرها', 'لا جذر لها في بيانات الصرف')])]) + STATS_METHOD;
  },
};

// ---------- الصفحة: ما في آياتها من الأقسام ----------
export const PAGE_TABS = [['gharib', 'معاني الكلمات'], ['qiraat', 'القراءات'], ['rasm', 'الرسم'], ['afnan', 'علوم القرآن']];
export async function pageLevel(p, ayat, tab) {
  if (!ayat.length) return muted('لا أعرف آيات هذه الصفحة هنا. افتح الصفحة في المصحف.');
  const html = await PAGE[tab]?.(p, ayat).catch(() => '');
  return html || muted('لا بيانات في هذا التبويب لهذه الصفحة بعد.');
}
const surahsOf = (ayat) => [...new Set(ayat.map(([s]) => s))];
const inPage = (ayat) => { const set = new Set(ayat.map(([s, a]) => `${s}:${a}`)); return (k) => set.has(k.split(':').slice(0, 2).join(':')); };
const PAGE = {
  async gharib(p, ayat) {
    const ok = inPage(ayat), out = [];
    for (const s of surahsOf(ayat)) {
      const [gh, d] = await Promise.all([gharibOf(s), fasrData(s)]);
      for (const [k, g] of Object.entries(gh?.w || {})) if (ok(k) && g[0]) out.push([k, d?.words?.[k]?.t || k, g[0]]);
    }
    out.sort((x, y) => x[0].localeCompare(y[0], 'en', { numeric: true }));
    return out.length ? `<dl class="pg-list">${out.map(([k, t, g]) => `<dt><button type="button" class="link" data-word="${k}">${esc(t)}</button></dt><dd>${esc(String(g[3]).slice(0, 160))}${String(g[3]).length > 160 ? '…' : ''} <span class="muted">(${esc(g[0])})</span></dd>`).join('')}</dl>` : '';
  },
  async qiraat(p, ayat) {
    const ok = inPage(ayat), out = [];
    for (const s of surahsOf(ayat)) for (const sp of (await khilafOf(s))?.spans || []) if (sp.keys.some(ok)) out.push(sp);
    return out.length ? `<p>${plural(out.length, 'موضع خلاف', 'مواضع خلاف', 'موضع خلاف', 'موضعا خلاف')} في فرش الصفحة (والأصول في تبويب الكلمة):</p><ul>${out.map((sp) =>
      `<li><button type="button" class="link" data-word="${sp.keys[0]}">${sp.wujuh.map((v) => `<span class="q">${esc(v.text)}</span>`).join(' / ')}</button></li>`).join('')}</ul>` : '';
  },
  async rasm(p) {
    const mq = await marqumWords(p);
    const d = (mq || []).filter((w) => w.diff.length);
    return d.length ? `<p>${plural(d.length, 'كلمة', 'كلمات', 'كلمة', 'كلمتان')} يختلف رسمها في مصاحف الروايات:</p><ul>${d.map((w) =>
      `<li><button type="button" class="link" data-word="${w.key}">${esc(w.h)}</button>: ${w.diff.map(([r, t]) => `${esc(r)} <span class="q">${esc(t)}</span>`).join('، ')}</li>`).join('')}</ul>` : (mq ? '<p>لا تختلف حروف كلماتها في مصاحف الروايات السبع.</p>' : '');
  },
  async afnan(p, ayat) {
    const out = [];
    for (const [s, a] of ayat) for (const e of (await afnanOf(s))?.ayat?.[a] || []) out.push([s, a, e]);
    return out.length ? `<ul>${out.map(([s, a, e]) => `<li><b>${esc(e.k)}</b> (${ar(a)}): <a href="${esc(e.url || site.afnan.home)}">${esc(e.title)}</a>${afnanTag(e)}</li>`).join('')}</ul>` : '';
  },
};

// ---------- علوم السورة ----------
export const SURAH_TABS = [['asma', 'أسماء السورة'], ['makan', 'نزولها'], ['maqsad', 'مقاصدها'], ['fadl', 'فضائلها'], ['count', 'عدد آياتها'], ['stats', 'الإحصاءات']];
export async function surahLevel(s, tab) {
  const html = await SURAH[tab]?.(s).catch(() => '');
  return html || muted('لم يُدخل في هذا لهذه السورة شيء بعد.');
}
async function afnanKind(s, kind) {
  const list = ((await afnanOf(s))?.surah || []).filter((e) => e.kind === kind);
  return list.map((e) => `<section class="ent"><h4><a href="${esc(e.url || site.afnan.home)}">${esc(e.title)}</a>${afnanTag(e)}</h4>${e.summary ? `<p>${esc(e.summary)}</p>` : ''}</section>`).join('') +
    (list.length ? `<a class="more" href="${site.afnan.home}سورة/${s}/">السورة في أفنان ←</a>` : '');
}
const SURAH = {
  asma: (s) => afnanKind(s, 'asma'),
  makan: (s) => afnanKind(s, 'makan'),
  maqsad: (s) => afnanKind(s, 'maqsad'),
  fadl: (s) => afnanKind(s, 'fadl'),
  async count(s) {
    const st = await statsOf(s);
    const c = st?.count;
    if (!c) return '';
    const g = new Map(); for (const [n, v] of c.systems) g.set(v, [...(g.get(v) || []), n]);
    let h = `<p>${[...g].sort((x, y) => x[0] - y[0]).map(([v, ns]) => `${ar(v)} في ${ns.join(' و')}`).join('، و')}.</p>`;
    if (c.diffs.length) h += `<p>${plural(c.diffs.length, 'موضع', 'مواضع', 'موضعًا', 'موضعان')} مختلف في عدّه رأسَ آية:</p><ol>${c.diffs.map((x) =>
      `<li><button type="button" class="link q" data-word="${x.k}">${esc(x.t)}</button> (${ar(x.k.split(':')[1])}): عدّه ${x.yes.join(' و')}، ولم يعدّه ${x.no.join(' و')}.</li>`).join('')}</ol>`;
    else h += '<p>لا خلاف في عدّ آيها.</p>';
    return h + `<a class="more" href="${site.marqum.home}">العدّ في مرقوم ←</a>`;
  },
  async stats(s) {
    const st = await statsOf(s);
    const x = st?.sum;
    if (!x) return '';
    const list = (l) => (l.length ? l.join('، ') : 'لا يوجد');
    return table([row('اسم السورة', esc(x.name)), row('رقمها في المصحف', ar(s)), x.type && row('مكية أو مدنية', `${esc(x.type)} <span class="muted">(كما في رأس السورة في مصحف المدينة)</span>`),
      row('افتتاحها', x.muqattaat ? 'حروف مقطعة' : '—'), row('عدد آياتها في العدّ الكوفي', ar(x.ayat)),
      row('الآيات المكررة فيها بلفظها', x.repeated ? ar(x.repeated) : 'لا يوجد')]) +
      `<h4>الكلمات</h4>` + table([row('عدد الكلمات', ar(x.words)), row('أطول كلمة', `<span class="q">${esc(x.longest)}</span>`), row('أكثر كلمة تكررت', `<span class="q">${esc(x.top[0])}</span> (${ar(x.top[1])})`)]) +
      `<h4>الحروف</h4>` + table([row('عدد الحروف', ar(x.letters)), row('الحروف التي لم ترد فيها', list(x.missing)), row('الحروف التي وردت في كل آياتها', list(x.everyAyah)), row('أكثر حرف تكرر', `${esc(x.topLetter[0])} (${ar(x.topLetter[1])})`)]) +
      `<h4>الحركات</h4>` + table([row('عدد الحركات', ar(x.harakat)), row('الحركات التي لم ترد فيها', list(x.harakaMissing)), row('الحركات التي وردت في كل آياتها', list(x.harakaEvery)),
        ...Object.entries(x.harakaN).sort((p, q) => q[1] - p[1]).map(([k, v]) => row(k, ar(v)))]) + STATS_METHOD;
  },
};
