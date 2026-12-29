// الإعراب الجامع: أوجه الإعراب من الكتب الأربعة مجموعة على الكلمة ثم على الجملة، مطوية يفتح القارئ ما يريد.
// يُعرض في صفحة الآية في فسر (components/Jami.astro) وفي لوحة الكلمة (levels.js). البيانات: sites/fasr/content/jami.
// اللون للحكم وحده، والحكم مكتوب معه؛ ولفظ القرآن بخط المصحف ولون واحد. ويُطفأ التلوين من الإعدادات أو من زر «بلا ألوان».
const esc = (s) => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');
const ar = (n) => String(n).replace(/\d/g, (d) => '٠١٢٣٤٥٦٧٨٩'[d]);
const KEY = 'mathaba-irab-color';
const HUKM = { r: 'رفع', n: 'نصب', j: 'جر', z: 'جزم', l: 'لا محل لها' };
const BOOK = { j: 'الجدول', d: 'الدرويش', s: 'الدعاس', t: 'التفصيل' };
const NUM = ['', '', '', 'ثلاثة', 'أربعة', 'خمسة', 'ستة', 'سبعة', 'ثمانية', 'تسعة', 'عشرة'];
const count = (n) => (n === 1 ? 'وجه واحد' : n === 2 ? 'وجهان' : n < 11 ? `${NUM[n]} أوجه` : `${ar(n)} وجهًا`);
const ORD = ['أولًا', 'ثانيًا', 'ثالثًا', 'رابعًا'];

/** d: ملف السورة، W: من مفتاح الكلمة «س:آ:ك» إلى نصها، key: كلمة تُفتح وحدها (للوحة الكلمة) */
export function jamiHtml(d, s, a, W, key) {
  const x = d?.a?.[a];
  if (!x) return '';
  const q = (aa, from, to, ss = s) => { const t = []; for (let i = from; i <= to; i++) { const k = `${ss}:${aa}:${i}`; t.push(d.x?.[k] ?? W(k)); } return `<span class="ij-q">${esc(t.join(' '))}</span>`; };
  const txt = (t) => esc(t).replace(/\{(?:(?:(\d+):)?(\d+):)?(\d+)(?:-(\d+))?\}/g, (_, ss, aa, f, to) => q(aa || a, +f, +(to || f), ss));
  const cite = (b) => [...b].map((k) => { const [v, f, l] = x.p[k]; return `${BOOK[k]} ${v ? `ج${ar(v)} ` : ''}ص${ar(f)}${l > f ? `–${ar(l)}` : ''}`; }).join('، ');
  const badge = (h, r) => (h === 'l' && !x.j.includes(r) ? '<span class="ij-h">لا محل له</span>' : h ? `<span class="ij-h">${HUKM[h]}</span>` : '');
  const body = (y) => `<p>${txt(y.t)}</p>${y.n ? `<p class="ij-nt">${txt(y.n)}</p>` : ''}<p class="ij-c">${cite(y.b)}</p>`;
  const row = (r) => {
    const n = r.y.length, one = n === 1 && !r.y[0].q;
    let g = '', gi = 0;
    const ys = one ? `<div class="ij-y ij-${r.y[0].h || 'o'}">${badge(r.y[0].h, r)}${body(r.y[0])}</div>` : r.y.map((y, i) => {
      const head = y.g && y.g !== g ? `<h5>${ORD[gi++]}: ${esc(g = y.g)}</h5>` : '';
      return `${head}<details class="ij-y ij-${y.h || 'o'}"><summary><i>${ar(i + 1)}</i><b>${y.q ? esc(y.q) : `<small>${[...y.b].map((k) => BOOK[k]).join('، ')}</small>`}</b>${badge(y.h, r)}</summary>${body(y)}</details>`;
    }).join('');
    const hs = [...new Set(r.y.map((y) => y.h || 'o'))].map((h) => `<i class="ij-d ij-${h}"></i>`).join('');
    const open = key && r.k.some((k) => key === `${s}:${a}:${k}`);
    return `<details class="ij-w"${open ? ' open' : ''}><summary>${r.pre ? `<span class="ij-p">(${esc(r.pre)})</span> ` : ''}${q(a, r.k[0], r.k[r.k.length - 1])}<span class="ij-m">${hs}${count(n)}</span></summary><div class="ij-b">${ys}</div></details>`;
  };
  const used = new Set([...x.w, ...x.j].flatMap((r) => r.y.map((y) => y.h || 'o')));
  const key2 = Object.entries({ ...HUKM, o: 'لم يُنص على محله' }).filter(([k]) => used.has(k)).map(([k, t]) => `<span><i class="ij-d ij-${k}"></i>${t}</span>`).join('');
  return `<div class="ij"><style>${CSS}</style><div class="ij-t" role="tablist"><button type="button" role="tab" data-ij="0" aria-selected="true">المفردات</button><button type="button" role="tab" data-ij="1" aria-selected="false">الجمل</button></div>` +
    `<p class="ij-k">${key2}<button type="button" data-ij-c><span class="ij-on">بلا ألوان</span><span class="ij-off">بالألوان</span></button></p>` +
    `<div class="ij-pane">${x.w.map(row).join('')}</div><div class="ij-pane" hidden>${x.j.length ? x.j.map(row).join('') : '<p class="ij-nt">لا كلام على الجمل في هذه الآية في الكتب الأربعة.</p>'}</div></div>`;
}

const CSS = `.ij{--r:#2f6f4f;--n:#b8411f;--l:#2b5c9e;--o:#6f7a88;--b:#fff;font-size:16px;line-height:1.8}
[data-theme=dark] .ij{--r:#7cc9a0;--n:#ff9a7a;--l:#9cc2f5;--o:#b6c1cf;--b:#14263f}
.ij p{margin:2px 0}.ij summary{cursor:pointer;list-style:none;display:flex;align-items:center;gap:8px;min-height:44px}.ij summary::-webkit-details-marker{display:none}
.ij summary::after{content:"+";font-size:22px;line-height:1;width:18px;text-align:center;flex:none;opacity:.7}.ij details[open]>summary::after{content:"−"}
.ij-t{display:flex;border-bottom:1px solid currentColor}.ij-t button{flex:1;min-height:44px;border:0;background:none;color:inherit;font:inherit;opacity:.7;cursor:pointer;border-radius:0}
.ij-t [aria-selected=true]{opacity:1;font-weight:700;box-shadow:inset 0 -4px currentColor}
.ij .ij-k{display:flex;flex-wrap:wrap;align-items:center;gap:4px 14px;font-size:13px;margin:8px 0 0}.ij-k span{display:inline-flex;align-items:center;gap:5px}
.ij-k button{margin-inline-start:auto;min-height:36px;padding:0 12px;border:1px solid currentColor;border-radius:99px;background:none;color:inherit;font:inherit;cursor:pointer}
.ij-q{font-family:"KFGQPC Hafs",hafs,"Amiri Quran",serif;font-size:1.3em;line-height:1.9;font-weight:400}
.ij-w{border-bottom:1px solid color-mix(in srgb,currentColor 18%,transparent)}.ij-w>summary{padding:4px 0}.ij-w>summary .ij-q{font-size:26px;line-height:2}
.ij-m{margin-inline-start:auto;font-size:14px;white-space:nowrap;display:inline-flex;align-items:center;gap:4px;opacity:.85}.ij-p{font-size:15px}
.ij-r{--c:var(--r)}.ij-n{--c:var(--n)}.ij-l{--c:var(--l)}.ij-j,.ij-z,.ij-o{--c:var(--o)}
.ij-d{width:9px;height:9px;border-radius:50%;background:var(--c);display:inline-block}
.ij-b{padding:0 0 10px}.ij-b h5{margin:10px 0 4px;font-size:15px}
.ij-y{position:relative;border:1px solid color-mix(in srgb,currentColor 18%,transparent);border-inline-start:4px solid var(--c);border-radius:10px;padding:2px 12px;margin:6px 0}
.ij-y[open],div.ij-y{padding-bottom:8px}div.ij-y{padding-top:8px}
.ij-y summary b{flex:1}.ij-y>p{font-family:var(--font-naql,inherit);font-size:18px}.ij-y summary i{font-style:normal;opacity:.7}.ij-y summary small{font-size:15px;font-weight:600}
.ij-h{margin-inline-start:auto;flex:none;border-radius:99px;padding:1px 12px;font-size:13px;font-weight:700;background:var(--c);color:var(--b)}div.ij-y .ij-h{float:left}
.ij .ij-c,.ij p.ij-nt{font-size:16px;opacity:.8}.ij .ij-c{font-size:13px;font-family:inherit}
.ij-plain .ij{--r:currentColor;--n:currentColor;--l:currentColor;--o:currentColor}.ij-plain .ij-h{background:none;color:inherit;border:1px solid}.ij-plain .ij-d{display:none}.ij-plain .ij-k>span,.ij-plain .ij-on,html:not(.ij-plain) .ij-off{display:none!important}.ij-plain .ij-y{border-inline-start-width:1px}`.replace(/\n/g, '');

if (typeof document !== 'undefined') {
  const root = document.documentElement;
  const paint = () => {
    let off = false; try { off = localStorage.getItem(KEY) === '0'; } catch {}
    root.classList.toggle('ij-plain', off);
  };
  paint();
  addEventListener('storage', (e) => e.key === KEY && paint());
  document.addEventListener('click', (e) => {
    const t = e.target.closest?.('[data-ij],[data-ij-c]');
    if (!t) return;
    if (t.dataset.ij) {
      const box = t.closest('.ij');
      box.querySelectorAll('[data-ij]').forEach((b) => b.setAttribute('aria-selected', String(b === t)));
      box.querySelectorAll('.ij-pane').forEach((p, i) => (p.hidden = i !== +t.dataset.ij));
    } else {
      try { localStorage.setItem(KEY, root.classList.contains('ij-plain') ? '1' : '0'); } catch {}
      paint();
    }
  });
}
