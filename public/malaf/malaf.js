// «ملف PDF»: يحوّل فائدة أو شرحًا أو ترجمة إلى ملف مرتّب بصفحات، يُصنع في جهاز القارئ ويُشارك أو يُحفظ.
// يُستدعى بـ window.mathabaMalaf(doc) (public/share.js)، والمستند:
//   {title, sub, kicker, url, ay: {s, a}, parts: [{t, el|html, on}], src: [مصدر], who: {name, rows: [[ب، ج]], note}, pick, build}
//   who لصاحب الترجمة، وsrc للمصادر: يختار القارئ أفي أول الملف يكونان أم في آخره.
//   pick وbuild لما يُجمع عند الطلب (أبيات من متن وشروح مختارة): {from, to, min, max, unit, items: [{id, name, note, on, g}], label} وbuild(pick) يرجع مستندًا.
//   وwords: {text, marked, sel} كلمات الآية يختار منها القارئ (ترتيبها في sel)، وhl في المستند ما يبرز من كلمات آيته.
//   بلا unit لا مدى، وg عنوان المجموعة التي فيها العنصر إن كانت العناصر مجموعات.
// الصفّ في المتصفح بخطوط مثابة، والكتابة في pdf.js، وتعيين الآيات الواردة في ayat.js.
// لا يُغيَّر حرف من النص المنقول: يُحذف منه أزرار الموقع وروابطه وحدها.
import { FONTS, fontUrl, googleFont, collect, write } from './pdf.js';
import { findAyat } from './ayat.js';

const KIT = window.mathabaShareKit, { P, esc, ar } = KIT;
const SIZES = { a4: { t: 'صفحة A4', w: 794, h: 1123, mx: 76, my: 84, fs: 18 }, jawwal: { t: 'صفحة الجوال', w: 420, h: 746, mx: 30, my: 54, fs: 17 } };
const SCALE = [['صغير', 0.88], ['متوسط', 1], ['كبير', 1.18]];
// أشكال الملف. page: ما يُرسم على كل صفحة تحت النص، tint: أرضية ملوّنة حول الورق
const box = (st) => `<div style="position:absolute;${st}"></div>`;
const SHAPES = [
  { n: 'المتن' },
  { n: 'الكتاب', page: (S) => { const a = S.mx * 0.42, b = a + 4; return box(`inset:${a}px;border:1.5px solid var(--a)`) + box(`inset:${b}px;border:.7px solid var(--n)`); } },
  { n: 'الورقة', tint: 0.13, page: (S) => box(`inset:${S.mx * 0.42}px;background:var(--p);border:1px solid var(--l)`) },
  { n: 'الترويسة', page: (S, i) => box(`left:0;right:0;top:0;height:${i ? 7 : S.my + 2}px;background:var(--a)`) + (i ? '' : box(`left:0;right:0;top:0;height:5px;background:var(--n)`)) },
  { n: 'الشريط', page: (S) => box(`top:0;bottom:0;right:0;width:${S.mx * 0.3}px;background:var(--a)`) + box(`top:0;bottom:0;right:${S.mx * 0.3}px;width:3px;background:var(--n)`) },
  { n: 'القوالب', tint: 0.1 },
];
// ضبط لكل خط: [مضاعف الحجم، ارتفاع السطر]، لأن الخطوط تختلف أحجام حروفها في المقاس الواحد
const TUNE = { Lateef: [1.36, 1.6], 'Scheherazade New': [1.14, 1.8], 'Markazi Text': [1.2, 1.6], 'Aref Ruqaa': [1.1, 1.8], 'Aref Ruqaa Ink': [1.1, 1.8], Gulzar: [0.95, 2.5], 'Noto Nastaliq Urdu': [0.82, 2.7],
  'Noto Naskh Arabic': [0.97, 1.95], 'Noto Kufi Arabic': [0.86, 1.95], 'Readex Pro': [0.9, 1.9], Alexandria: [0.88, 1.9], Kufam: [0.92, 1.9] };
const FLIST = window.mathabaFonts || [], DEF = 'Thmanyah Serif Text';
const KEY = 'mathaba-malaf';
const opt = { shape: 0, font: DEF, size: 'jawwal', fs: 1, white: false, who: 'first', src: 'last', ayat: 'none' };
try { Object.assign(opt, JSON.parse(localStorage.getItem(KEY) || '{}')); } catch {}
if (!SHAPES[opt.shape]) opt.shape = 0; if (!FLIST.some((f) => f[0] === opt.font)) opt.font = DEF;
if (!SIZES[opt.size]) opt.size = 'jawwal'; if (!SCALE[opt.fs]) opt.fs = 1;

// ---------- تنقية النص المأخوذ من الصفحة ----------
const DROP = 'button, svg, canvas, img, input, textarea, script, style, link, nav, audio, video, iframe, .msh-b, .mth-more, .cl-more, .hs-pick, .src-chips, a.more, .more, .read, .tf-src, .loader';
const KEEP = /^(P|H[1-6]|UL|OL|LI|BLOCKQUOTE|TABLE|THEAD|TBODY|TR|TD|TH|DL|DT|DD|B|STRONG|SUP|SMALL|BR)$/;
// رموز الدعاء المركبة التي لا يرسمها كثير من الخطوط، بلفظها
const LIG = { '\uFD40': 'رحمه الله', '\uFD41': 'رضي الله عنه', '\uFD42': 'رضي الله عنها', '\uFD43': 'رضي الله عنهم', '\uFD44': 'رضي الله عنهما', '\uFD45': 'رضي الله عنهن', '\uFD47': 'عليه السلام', '\uFD48': 'عليهم السلام', '\uFD49': 'عليهما السلام', '\uFD4A': 'عليه الصلاة والسلام', '\uFD46': 'صلى الله عليه وآله', '\uFD4C': 'صلى الله عليه وآله وسلم', '\uFD4D': 'عليها السلام', '\uFD4E': 'تبارك وتعالى', '\uFD4F': 'رحمهم الله', '\uFDFE': 'سبحانه وتعالى', '\uFDFF': 'عز وجل' };
const UTH = /[\u0671\u0656-\u065F\u06D6-\u06ED\u08D3-\u08FF]/; // ضبط المصحف: لا يُرسم إلا بخط المصحف
function text(t, inQ) {
  t = t.replace(/[\uFD40-\uFD4F\uFDFE\uFDFF]/g, (c) => LIG[c] || c).replace(/[\u200b\u2060\ufeff]/g, '');
  if (inQ) return esc(t);
  return t.split(/(﴿[^﴾]*﴾)/).map((x) => (x[0] === '﴿' ? `<span class="q">${esc(x)}</span>`
    : esc(x).replace(/[^\s<>&;]+/g, (w) => (UTH.test(w) ? `<span class="q">${w}</span>` : w)))).join('');
}
function clean(node, inQ = false) {
  if (node.nodeType === 3) return text(node.data, inQ);
  if (node.nodeType !== 1 && node.nodeType !== 11) return '';
  const kids = (q = inQ) => [...node.childNodes].map((c) => clean(c, q)).join('');
  if (node.nodeType === 11) return kids();
  const T = node.tagName, c = node.classList;
  if (node.matches(DROP) || (node.hidden && !c.contains('src-pane') && !node.dataset.keep)) return '';
  if (T === 'A' && /←\s*$/.test(node.textContent)) return ''; // روابط الانتقال في الموقع
  if (T === 'SELECT') return `<p class="c">${esc(node.selectedOptions[0]?.textContent || '')}</p>`;
  // نقل طويل مطوي: عنوانه أول النص نفسه، فيُكتفى بالنص كاملًا
  if (T === 'SUMMARY') return node.parentElement?.classList.contains('naql-more') ? '' : `<p class="sm">${kids()}</p>`;
  const rw = /rw-[\w-]+/.exec(node.style?.fontFamily || '');
  if (rw) return `<span class="q" style="font-family:'${rw[0]}',ml-q">${kids(true)}</span>`;
  if (c.contains('mt-b') || c.contains('bayt')) return `<div class="v">${[...node.children].map((x) => `<span>${clean(x, false).replace(/^<[^>]+>|<\/span>$/g, '')}</span>`).join('')}</div>`;
  if (c.contains('mt-n')) return '';
  if ('vv' in node.dataset) return `<div class="vv nb">${kids()}</div>`;
  if ('nb' in node.dataset) return `<div class="nb">${kids()}</div>`; // قسم لا تقطعه الصفحة
  if (c.contains('zyd-h')) return `<h4>${kids()}</h4>`;
  const q = inQ || c.contains('q') || c.contains('qt') || c.contains('ayah');
  let h = kids(q); if (!h.trim() && T !== 'BR') return '';
  if (q && !inQ) h = `<span class="q">${h}</span>`;
  const mu = c.contains('muted') || c.contains('meta') || c.contains('cite') || c.contains('cites') || c.contains('src') || c.contains('naql-head') || c.contains('mt-pg') || c.contains('gh-c');
  if (T === 'OL' || T === 'UL') { let i = 0; return `<ul>${h.replace(/<li>/g, () => `<li><i class="mk">${T === 'OL' ? `${ar(++i)}.` : '•'}</i>`)}</ul>`; }
  // سطر كله لفظ واحد بارز: عنوان لما بعده
  if (T === 'P' && node.children.length === 1 && node.firstElementChild.matches('b, strong, .q') && node.firstElementChild.textContent.trim() === node.textContent.trim()) return `<p class="sm">${h}</p>`;
  if (T === 'LI') return `<li>${h}</li>`;
  if (KEEP.test(T)) { const tag = T === 'H3' && !c.length ? 'h3' : /^H[1-6]$/.test(T) ? 'h4' : T.toLowerCase(); return T === 'BR' ? '<br>' : `<${tag}${mu ? ' class="c"' : ''}>${h}</${tag}>`; }
  const block = /^(DIV|SECTION|ARTICLE|DETAILS|ASIDE|HEADER|FOOTER|FIGURE|MAIN)$/.test(T);
  return block ? `<div${mu ? ' class="c"' : ''}>${h}</div>` : mu ? `<span class="c">${h}</span>` : h;
}
/** ينقّي عنصرًا من الصفحة أو قطعة ظلّلها القارئ. */
export function fromDOM(node) {
  const h = clean(node);
  return /<(p|div|ul|h4|table|blockquote|dl)\b/.test(h) ? h : `<p>${h}</p>`;
}
const partHTML = (p) => (p.clean ??= p.el ? fromDOM(p.el) : fromDOM(Object.assign(document.createElement('template'), { innerHTML: p.html }).content));
const plain = (h) => { const d = document.createElement('div'); d.innerHTML = h.replace(/<\/(p|div|li|td|h4)>|<br>/g, '$& '); return d.textContent; };

// ---------- الصفّ ----------
// التنسيق في ظل (shadow) فلا تصل إليه أنماط القسم الذي فيه القارئ
const FACES = () => Object.entries(FONTS).flatMap(([f, ws]) => Object.entries(ws).flatMap(([w, files]) => files.map((u) =>
  `@font-face{font-family:${f};src:url(${fontUrl(u)}) format('woff2');font-weight:${Object.keys(ws).length > 1 ? w : '100 900'}${/-latin-/.test(u) ? ';unicode-range:U+0000-02FF,U+2000-206F' : /malaf/.test(u) ? ';unicode-range:U+0600-06FF,U+0750-077F,U+08A0-08FF,U+25CC,U+FB50-FDFF,U+FE70-FEFC' : ''}}`))).join('');
const CSS = `:host{all:initial;display:block}
.ml-x{direction:rtl;text-align:right;font-family:var(--f),ml-amiri,ml-q;font-synthesis:none;color:var(--i);line-height:var(--lh);box-sizing:border-box}
.ml-x *{box-sizing:border-box;margin:0;padding:0}
.ml-x p,.ml-x li,.ml-x dd{text-align:justify;margin-bottom:.45em}
.ml-x .q{font-family:ml-q,ml-amiri;font-weight:400;color:var(--a);line-height:1.9}
.ml-x .c{color:var(--m);font-family:ml-sans,ml-amiri,ml-q;font-size:calc(.8em/var(--k));line-height:1.7;text-align:right;font-weight:400}.ml-x .c .c{font-size:1em}
.ml-x b,.ml-x strong,.ml-x th{font-weight:700}.ml-x i{font-style:normal}.ml-x sup{font-size:.65em;color:var(--a);vertical-align:super;line-height:1}
.ml-x small{font-size:.85em;color:var(--m);font-weight:400}
.ml-x .kn{font:400 .8em/1.6 ml-sans,ml-amiri;color:var(--n)}
.ml-x h2{font-weight:700;font-size:1.7em;line-height:calc(var(--lh)*.82);color:var(--a);margin-bottom:.1em;text-align:right}
.ml-x h3{font-weight:700;font-size:1.22em;line-height:calc(var(--lh)*.88);color:var(--a);margin:1em 0 .35em;padding-bottom:.15em;border-bottom:1px solid var(--l)}
.ml-x h4{font-weight:700;font-size:1.02em;margin:.8em 0 .2em}
.ml-x .sm{font-weight:700;margin-top:.4em}.ml-x .sm .q{font-size:1.2em}
.ml-x blockquote{border-right:2px solid var(--n);padding-right:.8em;margin:.4em 0;text-align:justify}
.ml-x ul{margin:.2em 0 .5em}.ml-x li{display:block;position:relative;padding-right:1.6em}.ml-x .mk{position:absolute;right:0;color:var(--n)}
.ml-x table{width:100%;border-collapse:collapse;font-size:.88em;margin:.5em 0}.ml-x td,.ml-x th{border-bottom:1px solid var(--l);padding:.25em .3em;text-align:right;vertical-align:top}
.ml-x.wq table{table-layout:fixed}.ml-x.wq td:nth-child(1){width:42%}.ml-x.wq td:nth-child(3){width:26%}
.ml-x dl{display:grid;grid-template-columns:auto 1fr;gap:.1em 1em}.ml-x dt{color:var(--m)}.ml-x dd{text-align:right;margin:0}
.ml-x .tb{border-bottom:2px solid var(--a);padding-bottom:.5em;margin-bottom:1em}
.ml-x .bx{background:color-mix(in srgb,var(--a) 7%,var(--pg));padding:.7em 1em;margin:0 0 1em}
.ml-x .bx h4{margin:0 0 .2em;color:var(--a)}.ml-x .bx p{text-align:right;margin-bottom:.15em}
.ml-x .ay{text-align:center;font-family:ml-q,ml-amiri;color:var(--a);font-size:calc(1.4em/var(--k));line-height:2;margin:.1em 0 .7em}
.ml-x .ay small{display:block;font:400 .52em/1.6 ml-sans,ml-amiri;color:var(--m)}
.ml-x .ay .hl{color:var(--n);border-bottom:1.5px solid var(--n)}
.ml-x .ls .ay{font-size:calc(1.15em/var(--k));text-align:right;margin:0 0 .35em}.ml-x .ls .ay small{display:inline}
.ml-x .v{display:grid;grid-template-columns:1fr 1fr;gap:0 1.4em;font-family:ml-amiri,ml-q;font-size:calc(1.12em/var(--k));line-height:2;color:var(--a);margin:.1em 0}
.ml-x .v span:last-child{text-align:left}.ml-x .v span:only-child{grid-column:1/-1;text-align:center}
.ml-x.sz-jawwal .v{grid-template-columns:1fr}.ml-x.sz-jawwal .v span:only-child{text-align:center}
.ml-x .vv{background:color-mix(in srgb,var(--a) 7%,var(--pg));padding:.35em .9em;margin:1.1em 0 .6em}
.ml-x .end{display:flex;align-items:center;gap:.6em;border-top:1px solid var(--l);margin-top:1.4em;padding-top:.8em}
.ml-x .end b{font:400 1.7em/1.4 ml-ruqaa;color:var(--i)}.ml-x .end [data-draw=logo]{width:42px;height:42px}
.ml-x .end .qb{margin-right:auto;background:#fff;padding:5px}.ml-x .end [data-draw=qr]{display:block;width:58px;height:58px}
/* ٢ الكتاب */
.sh-1 .tb{border:0;text-align:center}.sh-1 h2,.sh-1 h3,.sh-1 .tb .c{text-align:center}.sh-1 .tb .c{border-top:1px solid var(--n);padding-top:.5em;margin-top:.5em}
.sh-1 h3{border-top:1px solid var(--n);border-bottom:1px solid var(--n);padding:.15em 0;margin:1.1em 18% .6em}.sh-1 .bx,.sh-1 .vv{background:none;border:1px solid var(--n)}.sh-1 .end{border-top-color:var(--n)}
/* ٣ الورقة */
.sh-2 .tb{border-bottom:1px solid var(--n);text-align:center}.sh-2 h2,.sh-2 .tb .c{text-align:center}.sh-2 h3{border:0;color:var(--n);margin-bottom:.1em}.sh-2 .vv{background:none;border-right:3px solid var(--n)}
/* ٤ الترويسة */
.sh-3 .tb{background:var(--a);margin:0 calc(var(--mx)*-1) 1.2em;padding:0 var(--mx) 1.1em;border:0}.sh-3 .tb h2,.sh-3 .tb .c,.sh-3 .tb .kn{color:var(--pg)}
.sh-3 h3{border:0;border-right:5px solid var(--n);background:color-mix(in srgb,var(--a) 9%,var(--pg));padding:.12em .6em}.sh-3 .tb+.ay{margin-top:0}
/* ٥ الشريط */
.sh-4 .tb{border:0;margin-bottom:.6em}.sh-4 h2{font-size:2em}.sh-4 h3{border:0;color:var(--n);font-size:1.3em;margin-bottom:.05em}.sh-4 .bx{background:none;border-top:1px solid var(--a);border-bottom:1px solid var(--a);padding:.6em 0}.sh-4 .vv{background:none;border-top:1px solid var(--l);border-bottom:1px solid var(--l);padding:.35em 0}
/* ٦ القوالب */
.sh-5 .pt,.sh-5 .bx{background:var(--p);border:1px solid var(--l);padding:.8em 1em;margin:0 0 .9em}.sh-5 .pt h3:first-child{margin-top:0}.sh-5 .tb{border:0;text-align:center;margin-bottom:.8em}.sh-5 h2,.sh-5 .tb .c{text-align:center}
.sh-5 .vv{margin-top:.5em}.sh-5 .end{border:0}
.ml-pg{position:relative;overflow:hidden;direction:rtl}
.ml-pg .hd,.ml-pg .fo{position:absolute;font:400 11px/18px ml-sans,ml-amiri;color:var(--m);display:flex;justify-content:space-between;align-items:center}
.ml-pg .hd span{white-space:nowrap;overflow:hidden}
.ml-pg .fo b{font:400 15px/20px ml-ruqaa;color:var(--i)}
`;
const UI = `.ml-host{position:fixed;left:-20000px;top:0;visibility:hidden}
.msh-pv:has(.ml-pv){place-items:start center}@media (min-width:721px){.msh-pv:has(.ml-pv)>div{position:sticky;top:14px}}
.ml-pv{overflow:hidden;border-radius:6px;box-shadow:0 2px 14px #0002;direction:ltr}
.ml-fnts{display:flex;flex-wrap:wrap;gap:6px;max-height:150px;overflow:auto;padding:2px}.ml-fnts button{font:inherit;font-size:14px;min-height:40px;padding:2px 12px;border:1px solid #ddd;border-radius:20px;background:none;color:inherit;cursor:pointer}.ml-fnts button[aria-pressed=true]{border-color:#1b1b1b;box-shadow:inset 0 0 0 1px #1b1b1b;font-weight:700}
.ml-nav{display:flex;gap:8px;align-items:center;justify-content:center;margin-top:10px;font-size:14px}.ml-nav button{min-width:44px;min-height:40px;border:1px solid #ddd;border-radius:10px;background:#fff;font:inherit;cursor:pointer}
.ml-list{display:flex;flex-direction:column;gap:2px;max-height:210px;overflow:auto;border:1px solid #e3e3e3;border-radius:12px;padding:6px 10px}
.ml-list label{display:flex;gap:8px;align-items:center;min-height:36px;font-size:15px;cursor:pointer}.ml-list input{width:18px;height:18px;flex:none}.ml-list small{color:#666}
.ml-rng{display:flex;gap:10px;align-items:center;font-size:15px}.ml-rng input{width:84px;min-height:44px;font:inherit;text-align:center;border:1px solid #ccc;border-radius:10px}
.msh-sz.w{flex-wrap:wrap}
.ml-sw{display:flex;gap:8px;align-items:center;margin-top:8px;font-size:15px;min-height:36px;cursor:pointer}.ml-sw input{width:18px;height:18px}`;
let styled = false;
function style() { if (styled) return; styled = true; const s = document.createElement('style'); s.textContent = FACES() + UI; document.head.append(s); }

const shade = (h) => { const r = h.shadowRoot || h.attachShadow({ mode: 'open' }), s = document.createElement('style'); s.textContent = CSS; r.replaceChildren(s); return r; };
const srcBox = (d) => (d.src?.length ? `<div class="bx${d.src.length > 5 ? '' : ' nb'}"><h4>${d.src.length > 1 ? 'المصادر' : 'المصدر'}</h4>${d.src.map((x) => `<p>${text(x)}</p>`).join('')}</div>` : '');
const whoBox = (d) => `<div class="bx nb"><h4>${esc(d.who.name)}</h4>${d.who.rows.length ? `<dl>${d.who.rows.map(([k, v]) => `<dt>${esc(k)}</dt><dd>${text(v)}</dd>`).join('')}</dl>` : ''}</div>`;
// hl: ترتيب ما يبرز من كلمات الآية
const ayHTML = (x, hl) => `<div class="ay">﴿${Array.isArray(hl) && hl.length ? x.text.split(' ').map((w, i) => (hl.includes(i) ? `<span class="hl">${esc(w)}</span>` : esc(w))).join(' ') : esc(x.text)}﴾ <small>${esc(x.surah)} ${ar(x.a)}</small></div>`;
function flowHTML(d) {
  const parts = d.parts.filter((p) => p.on !== false), many = parts.length > 1 || (parts[0]?.t && parts[0].t !== d.title);
  const head = !d.who || opt.who === 'first';
  const list = d.cited?.length && opt.ayat !== 'none' ? `<div class="pt"><h3>الآيات الواردة</h3><div class="ls">${d.cited.map(ayHTML).join('')}</div></div>` : '';
  let h = '';
  if (head && (d.title || d.sub)) h += `<div class="tb nb">${d.kicker ? `<div class="kn">${esc(d.kicker)}</div>` : ''}${d.title ? `<h2>${text(d.title)}</h2>` : ''}${d.sub ? `<div class="c">${text(d.sub)}</div>` : ''}</div>`;
  if (d.ayt) h += ayHTML({ ...d.ayt, a: d.ay.a }, d.hl);
  if (d.who && opt.who === 'first' && d.who.rows.length) h += whoBox(d).replace(/<h4>.*?<\/h4>/, '');
  if (opt.src === 'first') h += srcBox(d);
  if (opt.ayat === 'first') h += list;
  h += parts.map((p) => `<div class="pt">${many && p.t ? `<h3>${text(p.t)}</h3>` : ''}${partHTML(p)}</div>`).join('');
  if (opt.ayat === 'last') h += list;
  if (d.who && opt.who === 'last') h += whoBox(d);
  if (opt.src !== 'first') h += srcBox(d);
  return `${h}<div class="end nb"><i data-draw="logo"></i><b>مثابة</b><span class="qb"><i data-draw="qr"></i></span></div>`;
}

const theme = () => { const v = P[KIT.colour()][1]; return { ...v, pg: opt.white ? '#ffffff' : v.p }; };
const varsOf = (v) => { // الورق الأبيض يحتاج حبرًا داكنًا
  const dark = opt.white && lum(v.i) > 0.5; const x = { ...(dark ? { ...P[0][1], pg: '#ffffff' } : v) };
  if (opt.white) x.p = '#ffffff';
  return Object.entries(x).map(([k, c]) => `--${k}:${c}`).join(';');
};
const mix = (a, b, k) => `#${[1, 3, 5].map((i) => Math.round(parseInt(a.slice(i, i + 2), 16) * k + parseInt(b.slice(i, i + 2), 16) * (1 - k)).toString(16).padStart(2, '0')).join('')}`;
const lum = (h) => { const n = parseInt(h.slice(1), 16); return ((n >> 16) * 0.3 + ((n >> 8) & 255) * 0.59 + (n & 255) * 0.11) / 255; };

function paginate(c, H) {
  // الصفوف: ما تقاطع من الكلمات رأسيًّا صف واحد (أعمدة الجدول وشطرا البيت)، والصفحة لا تقطع صفًّا
  const it = c.words.map((w) => { const m = w.base - w.st.size * 0.3; return { a: m - w.st.size * 0.35, b: m + w.st.size * 0.35, top: m - w.st.lh / 2, bot: m + w.st.lh / 2, st: w.st, w }; })
    .concat(c.marks.map((m) => ({ a: m.y, b: m.y + m.h, top: m.y, bot: m.y + m.h, st: { nb: m.el.closest('.nb') }, m }))).sort((x, y) => x.a - y.a);
  const rows = [];
  for (const x of it) {
    const r = rows[rows.length - 1];
    if (r && x.a < r.b) { r.b = Math.max(r.b, x.b); r.top = Math.min(r.top, x.top); r.bot = Math.max(r.bot, x.bot); r.it.push(x); } else rows.push({ a: x.a, b: x.b, top: x.top, bot: x.bot, it: [x], block: x.st.block, nb: x.st.nb, head: x.st.head });
  }
  const bad = (i) => { // لا تنتهي الصفحة بعد الصف i
    const r = rows[i], n = rows[i + 1]; if (!n) return false;
    if (n.block !== r.block && n.block?.matches('.c:not(td)')) return true; // العزو لا ينفصل عن نصه
    if (r.block?.matches('.c') && rows[i - 1]?.head) return true;
    if (r.head || (r.nb && r.nb === n.nb) || r.it.some((x) => x.st.nb?.classList.contains('kn'))) return true;
    return r.block && r.block === n.block && (rows[i - 1]?.block !== r.block || rows[i + 2]?.block !== r.block);
  };
  const out = [];
  for (let i = 0; i < rows.length;) {
    let j = i; while (j + 1 < rows.length && rows[j + 1].bot - rows[i].top <= H) j++;
    if (j + 1 < rows.length) { let k = j; while (k > i && j - k < 24 && bad(k)) k--; if (k > i && !bad(k)) j = k; }
    out.push({ y0: rows[i].top, y1: rows[j].bot, rows: rows.slice(i, j + 1) }); i = j + 1;
  }
  if (out.length) out[0].y0 = 0;
  return out;
}
const chrome = (d, S, i, n) => {
  const e = S.my / 2 - 12 + (/^[12]$/.test(opt.shape) ? S.mx * 0.21 : 0); // داخل الإطار
  const run = opt.who === 'last' && d.who ? '' : d.title || '';
  return `${SHAPES[opt.shape].page?.(S, i) || ''}${i ? `<div class="hd" style="left:${S.mx}px;right:${S.mx}px;top:${e}px"><span>${esc(run)}</span></div>` : ''}
  <div class="fo" style="left:${S.mx}px;right:${S.mx}px;bottom:${e}px"><b>مثابة</b><span>${n > 1 ? `${ar(i + 1)} / ${ar(n)}` : ''}</span></div>`;
};

// ---------- النافذة ----------
let dlg = null, D = null, doc = null, L = null, page = 0, seq = 0, host = null, last = null;
const $ = (s) => dlg.querySelector(s);
const say = (t) => { const e = dlg && $('.msh-st'); if (e) e.textContent = t; };
const seg = (k, v, t) => `<button type="button" data-o="${k}" data-v="${v}">${t}</button>`;
export async function open(d) {
  style(); KIT.addStyle(); D = d; doc = d.build ? null : d; page = 0; last = document.activeElement;
  dlg?.remove(); dlg = document.createElement('div'); dlg.className = 'msh-dlg'; dlg.setAttribute('data-no-alam', ''); dlg.setAttribute('role', 'dialog'); dlg.setAttribute('aria-modal', 'true'); dlg.setAttribute('aria-label', 'ملف PDF');
  const pk = d.pick, parts = !pk && d.parts.length > 1;
  dlg.innerHTML = `<div class="msh-box"><button type="button" class="msh-x" aria-label="إغلاق">✕</button>
    <div class="msh-pv"><div><div class="ml-pv"></div><div class="ml-nav"><button type="button" data-pg="-1" aria-label="الصفحة السابقة">→</button><span></span><button type="button" data-pg="1" aria-label="الصفحة التالية">←</button></div></div></div>
    <div class="msh-o">
    ${pk ? `${pk.unit ? `<section><h3>${esc(pk.unit)}</h3><div class="ml-rng"><label>من <input type="number" inputmode="numeric" data-r="from" min="${pk.min}" max="${pk.max}" value="${pk.from}"></label><label>إلى <input type="number" inputmode="numeric" data-r="to" min="${pk.min}" max="${pk.max}" value="${pk.to}"></label></div></section>` : ''}
      ${pk.words ? '<section><h3>الكلمة</h3><div class="msh-wd hl"></div></section>' : ''}
      ${[...new Set(pk.items.map((x) => x.g ?? pk.label))].map((g) => `<section><h3>${esc(g)}</h3><div class="ml-list">${pk.items.map((x, i) => ((x.g ?? pk.label) !== g ? '' : `<label><input type="checkbox" data-it="${i}"${x.on ? ' checked' : ''}><span>${esc(x.name)} <small>${esc(x.note || '')}</small></span></label>`)).join('')}</div></section>`).join('')}` : ''}
    ${parts ? `<section><h3>ما يدخل في الملف</h3><div class="ml-list">${d.parts.map((x, i) => `<label><input type="checkbox" data-pt="${i}"${x.on !== false ? ' checked' : ''}><span>${esc(x.t || `القسم ${ar(i + 1)}`)}${x.note ? ` <small>${esc(x.note)}</small>` : ''}</span></label>`).join('')}</div></section>` : ''}
    <section><h3>الصفحة</h3><div class="msh-sz">${Object.entries(SIZES).map(([k, s]) => seg('size', k, s.t)).join('')}</div></section>
    <section><h3>الشكل</h3><div class="msh-mods">${SHAPES.map((x, i) => `<button type="button" data-o="shape" data-v="${i}"><b>${ar(i + 1)}</b> ${x.n}</button>`).join('')}</div></section>
    <section><h3>الخط</h3><div class="ml-fnts">${[...FLIST].sort((x, y) => (y[0] === DEF) - (x[0] === DEF)).map((f) => seg('font', f[0], f[1])).join('')}</div></section>
    <section><h3>حجم الخط</h3><div class="msh-sz">${SCALE.map(([t], i) => seg('fs', i, t)).join('')}</div></section>
    ${d.who ? `<section><h3>صاحب الترجمة</h3><div class="msh-sz">${seg('who', 'first', 'في أول الملف')}${seg('who', 'last', 'في آخره')}</div></section>` : ''}
    ${d.src?.length || pk ? `<section><h3>المصدر</h3><div class="msh-sz">${seg('src', 'first', 'في أول الملف')}${seg('src', 'last', 'في آخره')}</div></section>` : ''}
    <section><h3>الآيات الواردة في النص</h3><div class="msh-sz w">${seg('ayat', 'none', 'كما في النص')}${seg('ayat', 'first', 'كاملة في أوله')}${seg('ayat', 'last', 'كاملة في آخره')}</div></section>
    <section><h3>اللون</h3><div class="msh-cols">${KIT.swatches()}</div><label class="ml-sw"><input type="checkbox" data-white${opt.white ? ' checked' : ''}> ورق أبيض للطباعة</label></section>
    <div class="msh-go"><button type="button" class="msh-pri" data-go="share">مشاركة الملف</button><button type="button" data-go="save">حفظ الملف</button></div>
    <div class="msh-st" aria-live="polite"></div></div></div>`;
  host = document.createElement('div'); host.className = 'ml-host'; host.style.zoom = String(1 / (parseFloat(document.documentElement.style.zoom) || 1)); /* القياس لا يتبع حجم الواجهة */ host.setAttribute('aria-hidden', 'true'); dlg.append(host);
  document.body.append(dlg);
  dlg.addEventListener('click', click); dlg.addEventListener('change', change);
  dlg.addEventListener('keydown', (e) => { if (e.key === 'Escape') close(); });
  $('.msh-x').focus();
  marks(); wordsBox(); await relay(true);
}
function close() { seq++; dlg?.remove(); dlg = D = doc = L = null; try { last?.focus(); } catch {} }
function wordsBox() {
  const w = D.pick?.words; if (!w) return;
  const el = $('.msh-wd'), top = el.scrollTop;
  el.innerHTML = `<p>${w.sel.length ? 'أحكام ما اخترته وحده. <button type="button" class="md" data-wd="all">الآية كلها</button>' : 'أحكام الآية كلها. تحت كل كلمة فيها حكم خط، فاضغط كلمة أو أكثر للاقتصار عليها.'}</p>${w.text.split(' ').map((x, i) => `<button type="button" data-wd="${i}"${w.marked.has(i) ? ' class="mk"' : ''} aria-pressed="${w.sel.includes(i)}">${esc(x)}</button>`).join('')}`;
  const on = !top && $('.msh-wd [aria-pressed=true]');
  el.scrollTop = on ? on.getBoundingClientRect().top - el.getBoundingClientRect().top - 60 : top; // أول فتح: إلى الكلمة المختارة
}
function pickWord(v) {
  const w = D.pick.words, i = +v;
  if (v === 'all') w.sel.length = 0; else if (!w.marked.has(i)) { say('لم يُنقل في الوقف على هذه الكلمة حكم من الكتب المدخلة.'); return; } else if (w.sel.includes(i)) w.sel.splice(w.sel.indexOf(i), 1); else w.sel.push(i);
  page = 0; wordsBox(); relay(true);
}
function marks() {
  dlg.querySelectorAll('[data-o]').forEach((b) => b.setAttribute('aria-pressed', String(String(opt[b.dataset.o]) === b.dataset.v)));
  dlg.querySelectorAll('[data-c]').forEach((b) => b.setAttribute('aria-pressed', String(+b.dataset.c === KIT.colour())));
  try { localStorage.setItem(KEY, JSON.stringify(opt)); } catch {}
}
async function relay(rebuild) {
  const me = ++seq; L = null; say('يُرتَّب الملف…');
  try {
    if (D.build && (rebuild || !doc)) { const x = await D.build(D.pick); if (me !== seq) return; doc = x; }
    if (doc.ay && !doc.ayt) { const t = await KIT.ayahText(doc.ay); if (me !== seq) return; doc.ayt = t; }
    let note = '';
    if (opt.ayat !== 'none') {
      const body = doc.parts.filter((p) => p.on !== false).map((p) => plain(partHTML(p))).join('\n');
      if (doc.citedOf !== body) {
        const r = await findAyat(body, doc.ay); const full = [];
        for (const x of r.list) { const t = await KIT.ayahText(x); if (t) full.push({ ...x, text: t.text, surah: t.surah }); }
        if (me !== seq) return; doc.cited = full; doc.unknown = r.unknown; doc.citedOf = body;
      }
      note = !doc.cited.length ? 'لا آيات بين ﴿ ﴾ في هذا النص ثبت موضعها.' : doc.unknown ? `${ar(doc.unknown)} من المواضع لم تُذكر سورته لأن لفظه تكرر في القرآن أو لم يطابق.` : '';
    }
    const fam = await family(); if (me !== seq) return;
    const S = SIZES[opt.size], v = theme(), sh = SHAPES[opt.shape], [k, lh] = TUNE[opt.font] || [1, 1.85], flow = document.createElement('div');
    flow.className = `ml-x sz-${opt.size} sh-${opt.shape} ${doc.cls || ''}`;
    flow.style.cssText = `${varsOf(v)};--f:${fam};--lh:${lh};--k:${k};--mx:${S.mx}px;width:${S.w - 2 * S.mx}px;font-size:${S.fs * SCALE[opt.fs][1] * k}px`;
    flow.lang = 'ar'; flow.innerHTML = flowHTML(doc);
    extraFonts(flow);
    shade(host).append(flow);
    await Promise.all([KIT.libs(), ...[`400 16px ${fam}`, `700 16px ${fam}`, '400 16px ml-sans', '400 16px ml-q', '400 16px ml-amiri', '400 16px ml-ruqaa', ...Object.keys(rw).map((f) => `400 16px "${f}"`)].map((f) => document.fonts.load(f, 'اب ﴿1a'))]);
    if (me !== seq) return;
    const c = collect(flow), pages = paginate(c, S.h - 2 * S.my);
    L = { S, c, pages, flow, paper: opt.white ? '#ffffff' : v.p, css: varsOf(v) };
    L.bg = sh.tint ? mix(opt.white ? '#8a8a8a' : v.a, L.paper, sh.tint) : L.paper;
    page = Math.min(page, pages.length - 1); show(); say(note);
  } catch (e) { console.error(e); if (me === seq) say('تعذّر ترتيب الملف. تحقق من الاتصال ثم أعد المحاولة.'); }
}
// خط الملف: ثمانية وأميري من مثابة، وسائر خطوط القراءة من Google
const extra = {};
async function family() {
  const f = FLIST.find((x) => x[0] === opt.font), own = { 'Thmanyah Serif Text': 'ml-serif', 'Thmanyah Sans': 'ml-sans' }[opt.font];
  if (own || !f) return own || 'ml-serif';
  if (!extra[f[0]]) {
    const g = await googleFont(f[0], f[3]), s = document.createElement('style'); s.textContent = g.css; document.head.append(s);
    extra[f[0]] = g.files;
  }
  return `'${f[0]}'`;
}
const rw = {}; // خطوط مصاحف الروايات من مرقوم، حين يكون في الملف رسم منها
function extraFonts(flow) {
  flow.querySelectorAll('[style*="rw-"]').forEach((e) => { const f = /rw-([\w-]+)/.exec(e.style.fontFamily); if (f) rw[f[0]] = { 400: [`/مرقوم/fonts/riwayat/${f[1]}.ttf`] }; });
}
function pageEl(i, withFlow) {
  const { S, pages, flow, bg, css } = L, p = pages[i], el = document.createElement('div');
  el.className = 'ml-pg'; el.style.cssText = `${css};width:${S.w}px;height:${S.h}px;background:${bg}`; el.innerHTML = chrome(doc, S, i, pages.length);
  if (withFlow) {
    const w = document.createElement('div'); w.style.cssText = `position:absolute;left:0;top:${S.my}px;width:${S.w}px;padding:0 ${S.mx}px;box-sizing:border-box;height:${p.y1 - p.y0}px;overflow:hidden`;
    const f = flow.cloneNode(true); f.style.marginTop = `${-p.y0}px`; w.append(f); el.append(w);
    f.querySelectorAll('[data-draw=logo]').forEach((x) => { x.style.background = `url(${KIT.logo}) center/contain no-repeat`; });
    f.querySelectorAll('[data-draw=qr]').forEach((x) => { x.innerHTML = KIT.qrURL(link()); });
  }
  return el;
}
const link = () => doc.url || KIT.urlOf(doc.ay);
function show() {
  if (!L) return;
  const box = $('.ml-pv'), w = Math.min(opt.size === 'a4' ? 400 : 300, innerWidth < 720 ? innerWidth * 0.62 : 400), z = w / L.S.w, el = pageEl(page, true);
  el.style.transform = `scale(${z})`; el.style.transformOrigin = '0 0';
  box.style.cssText = `width:${w}px;height:${L.S.h * z}px`; shade(box).append(el);
  $('.ml-nav span').textContent = `صفحة ${ar(page + 1)} من ${ar(L.pages.length)}`;
  dlg.querySelectorAll('[data-pg]').forEach((b) => { b.disabled = !L.pages[page + +b.dataset.pg]; });
}
async function logoJPEG(bg) {
  const im = new Image(); im.src = KIT.logo; await im.decode();
  const c = document.createElement('canvas'); c.width = c.height = 256; const x = c.getContext('2d'); x.fillStyle = bg; x.fillRect(0, 0, 256, 256);
  const k = 256 / Math.max(im.width || 1, im.height || 1), w = (im.width || 1) * k, h = (im.height || 1) * k; x.drawImage(im, (256 - w) / 2, (256 - h) / 2, w, h);
  return new Uint8Array(await (await new Promise((r) => c.toBlob(r, 'image/jpeg', 0.92))).arrayBuffer());
}
/** يصنع الملف مما رُتِّب في النافذة. */
export async function make() {
  const { S, c, pages, bg, paper } = L, jpeg = await logoJPEG(opt.shape === 5 ? bg : paper).catch(() => null), q = KIT.qrRects(link());
  const out = pages.map((p, i) => {
    const el = pageEl(i, false); host.shadowRoot.append(el); const ch = collect(el); ch.boxes.shift(); /* أرضية الصفحة تُرسم وحدها */ el.remove();
    const dx = S.mx, dy = S.my - p.y0, boxes = [];
    for (const b of c.boxes) { // خلفية تمتد على صفحتين تُقسم بينهما
      const thin = b.h < 6, a = Math.max(b.y, i ? p.y0 - (thin ? 4 : 10) : b.y), z = Math.min(b.y + b.h, i === pages.length - 1 ? 1e9 : p.y1 + 10);
      if (z > a && b.y < (pages[i + 1]?.y0 ?? 1e9) - (thin ? 4 : 0) && b.y + b.h > p.y0 - 4) boxes.push({ ...b, y: a, h: z - a });
    }
    return { w: S.w, h: S.h, bg: `rgb(${[1, 3, 5].map((k) => parseInt(bg.slice(k, k + 2), 16)).join(',')})`,
      parts: [{ ...ch, dx: 0, dy: 0 }, { words: p.rows.flatMap((r) => r.it.filter((x) => x.w).map((x) => x.w)), marks: p.rows.flatMap((r) => r.it.filter((x) => x.m).map((x) => x.m)), boxes, dx, dy }] };
  });
  return write(out, { title: doc.title || doc.src?.[0] || 'مثابة', families: { ...rw, ...extra }, link: link(), onStep: (n, t) => say(`يُصنع الملف… ${ar(n)} من ${ar(t)}`),
    draw: { logo: () => jpeg && { jpeg, pw: 256, ph: 256, link: true }, qr: () => ({ rects: q.rects, n: q.n, color: 'rgb(20,33,61)', link: true }) } });
}
const fileName = () => `${(doc.file || doc.title || (doc.ayt ? `${doc.ayt.surah} ${doc.ay.a}` : 'مثابة')).replace(/[\\/:*?"<>|\n]+/g, ' ').trim().slice(0, 80)}.pdf`;
async function go(kind) {
  if (!L) return;
  if (!L.pages.length) return;
  say('يُصنع الملف…'); const bs = dlg.querySelectorAll('.msh-go button'); bs.forEach((b) => { b.disabled = true; });
  try {
    const l = L; const blob = l.blob || (l.blob = await make()), f = new File([blob], fileName(), { type: 'application/pdf' });
    if (!dlg) return;
    const mb = `${ar((blob.size / 1048576).toFixed(1)).replace('.', '٫')} م.ب`;
    if (kind === 'share' && navigator.canShare?.({ files: [f] })) {
      try { await navigator.share({ files: [f], title: f.name }); say(''); return; } catch (e) {
        if (e.name === 'AbortError') { say(''); return; }
        if (e.name === 'NotAllowedError') { say('الملف جاهز. اضغط «مشاركة الملف» مرة أخرى.'); return; } // طال الصنع فانتهت مهلة الضغطة
      }
    }
    KIT.download(blob, f.name); say(`حُفظ الملف (${mb}).`);
  } catch (e) { console.error(e); say('تعذّر صنع الملف. تحقق من الاتصال ثم أعد المحاولة.'); } finally { bs.forEach((b) => { b.disabled = false; }); }
}
function click(e) {
  if (e.target === dlg) return close();
  const b = e.target.closest('button'); if (!b) return;
  if (b.classList.contains('msh-x')) return close();
  if (b.dataset.wd) pickWord(b.dataset.wd); else if (b.dataset.pg) { page += +b.dataset.pg; show(); } else if (b.dataset.o) { opt[b.dataset.o] = /^(fs|shape)$/.test(b.dataset.o) ? +b.dataset.v : b.dataset.v; marks(); relay(); } else if (b.dataset.c != null) { KIT.colour(+b.dataset.c); marks(); relay(); } else if (b.dataset.go) go(b.dataset.go);
}
function change(e) {
  const t = e.target, d = t.dataset;
  if (d.r) {
    const k = D.pick, n = Math.min(k.max, Math.max(k.min, Math.round(+t.value) || k.min)); k[d.r] = n;
    if (k.from > k.to) k[d.r === 'from' ? 'to' : 'from'] = n;
    dlg.querySelectorAll('[data-r]').forEach((i) => { i.value = k[i.dataset.r]; }); relay(true);
  } else if (d.it) { D.pick.items[+d.it].on = t.checked; relay(true); } else if (d.pt) { D.parts[+d.pt].on = t.checked; relay(); } else if ('white' in d) { opt.white = t.checked; marks(); relay(); }
}
