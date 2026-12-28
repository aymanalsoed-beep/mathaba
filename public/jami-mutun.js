/* العرض الجامع لشروح المتون (مكنز ومرقوم): كلام الشراح كلهم على البيت في موضع واحد، مرتبًا على مطالبه
   (القراءات، اللغة، الإعراب…)، وكل لفظ في البيت يجمع ما قالوه فيه. لا يغيّر حرفًا من كلامهم:
   يقسمه جملًا، ويضع كل جملة في مطلبها بأماراتها («مبتدأ»، «مشتق من»، «ولو قال»…)، وما لا أمارة فيه يتبع ما قبله.
   window.mathabaJami = {block, bind}. الأنماط في jami-mutun.css. */
(function () {
  'use strict';
  const esc = s => String(s ?? '').replace(/[&<>"]/g, c => ({'&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;'}[c]));
  const ar = n => Number(n).toLocaleString('ar-EG', {useGrouping: false});
  const MARKS = /[\u0610-\u061A\u064B-\u065F\u06D6-\u06ED\u0640\u08D3-\u08FF]/g;
  const norm = t => t.replace(/\u0670/g, 'ا').replace(MARKS, '').replace(/[أإآٱ]/g, 'ا').replace(/ى/g, 'ي').replace(/ة/g, 'ه');

  // المطالب بترتيب عرضها، وأماراتها بعد التطبيع. الأمارة القوية (٣) عنوان صريح أو اصطلاح لا يشترك فيه غيره.
  const W = s => new RegExp(`(?<![ء-ي])(?:[وف]?(?:ال)?(?:${s}))(?![ء-ي])`, 'g');
  const TOPICS = [
    {k: 'q', t: 'القراءات والرموز', r: [[W('قرا|قرءا|قراا|قرءوا|قرؤوا|قراه|قراها|يقرا|الباقون|باقون|للباقين|المشار اليهم|المشار اليهما|المشار اليه|رمز|رموز|الرمز|قراءه الباقين'), 2],
      [W('الكسائي|عاصم|حمزه|نافع|ابن كثير|ابو عمرو|ابن عامر|قنبل|البزي|ورش|قالون|السوسي|الدوري|هشام|ابن ذكوان|خلف|خلاد|حفص|شعبه|يعقوب|ابو جعفر'), .6], [W('الكوفيون|الحرميان|نافعا|حمزه والكسائي'), 1]]},
    {k: 'm', t: 'رسم المصاحف', r: [[W('مرسوم|مرسومه|رسمت|رسموا|رسم|المصاحف|مصاحف|الامام|كتبت|كتبوا|المقنع|في الخط|الرسم'), 1.3], [W('بغير الف|بالف|بحذف الالف|حذف الالف|اثبات الالف|حذفت|محذوفه|نصير|الغازي|ابي داود|التنزيل'), 1.1, 'rasm']]},
    {k: 'l', t: 'اللغة ومعاني الألفاظ', r: [[W('مشتق|مشتقه|اشتقاقه|لغه|في اللغه|لغات|لغتان|الجوهري|الصحاح|القاموس|من قولهم'), 1.4], [W('بمعني|مصدر|يقال'), .9], [W('جمع|واحده|مفرده'), .4], [/^\W*(?:اللغه|لغه|ب)\s*:/g, 6]]},
    {k: 'i', t: 'الإعراب', r: [[W('مبتدا|خبره|مفعول|مفعوله|مفعول به|معطوف|معطوفه|تمييز|منصوب|منصوبه|مرفوع|مجرور|جار ومجرور|متعلق|متعلقه|يتعلق|مضاف اليه|جواب الشرط|في موضع نصب|في موضع الحال|الاعراب|اسميه|امريه|ماضويه'), 1.4], [W('خبر|فاعل|عطف|حال|ظرف|صفه|بدل|مضاف|الجمله|جمله|نصب'), .6], [/^\W*(?:الاعراب|ح)\s*:/g, 6]]},
    {k: 't', t: 'التوجيه والحجة', r: [[W('حجه|حجته|حجتهم|وجهه|الوجه|عله|علته|احتج|تعليل|توجيه|للاختصار|اختصارا|تخفيفا|للتخفيف|كراهه|استثقالا'), 1.2], [W('وجه|لان|لانه|لانها|لانهما'), .55], [W('وجه من قرا|حجه من قرا|وجه قراءه|والحجه لمن|الحجه في|علل القراءه|وجه المد|وجه القصر|وجه الادغام|وجه الاظهار|وجه الفتح|وجه الاماله'), 4]]},
    {k: 'n', t: 'تنبيهات واستدراكات', r: [[W('تنبيه|تنبيهات|فائده|فوائد|ولو قال|لو قال|لكان اولي|لكان احسن|لكان اوضح|واعترض|اعترض|يرد عليه|فان قيل|فان قلت|والجواب|اجيب|واجيب|استدرك|ينبغي ان|زيادات القصيد|لم يذكر الناظم|اهمل الناظم'), 2.2]]},
    {k: 's', t: 'المعنى والشرح', r: [[/^\W*(?:المعني|ص)\s*:/g, 4], [W('اي|يعني|يريد|المعني|معناه|اخبر|امر|ذكر|اراد|المراد'), .7]]},
  ];
  const STOP = new Set('من في فى عن على علي الى الي ما لا لم لن ان إن او أو أم ثم قد كل هو هي هم مع عند لدى لدي بل ذا ذي له لها به بها فيه فيها وفي وفى ومن وعن وما ولا قل وقل قال وقال هذا ذلك حيث بعد قبل بين كما لكن الذي التي معا غير كان جا اذا اذ حتي حتى وان'.split(' ').map(norm));
  // صور الكلمة بلا سوابقها: «والسراط» ← سراط
  const forms = w => {
    const f = new Set([w]);
    const add = x => { if (x.length > 2) f.add(x); };
    for (const x of [...f]) if (/^[وف]/.test(x)) add(x.slice(1));
    for (const x of [...f]) if (/^لل/.test(x)) add(x.slice(2)); else if (/^[بلك]/.test(x)) add(x.slice(1));
    for (const x of [...f]) if (/^ال/.test(x)) add(x.slice(2));
    return f;
  };
  const stem = w => [...forms(w)].sort((a, b) => a.length - b.length)[0];

  // الكلام جملًا: عند النقطة والسؤال، وعند انتقال الشارح إلى لفظ آخر («وقوله…»)، ولا يُقطع داخل آية ولا قوس
  function sentences(p) {
    const out = [];
    let from = 0, dep = 0;
    for (let i = 0; i < p.length; i++) {
      const c = p[i];
      if ('﴿«([{'.includes(c)) dep++;
      else if ('﴾»)]}'.includes(c)) dep = Math.max(0, dep - 1);
      if (i - from > 1200) dep = 0;  // قوس لم يُغلق في المطبوع
      if (dep) continue;
      const stop = /[.؟!]/.test(c) && /\s/.test(p[i + 1] || ' ') && i - from > 25;
      const turn = c === ' ' && i - from > 60 && /^ (?:وقوله|ثم قال|ثم أخبر|ثم أمر|تنبيه|ولو قال|فإن قيل|فإن قلت)(?=[\s:،(«])/.test(p.slice(i, i + 14));
      if (stop || turn) { out.push(p.slice(from, i + 1)); from = i + 1; }
    }
    if (p.slice(from).trim()) out.push(p.slice(from));
    return out;
  }
  function topicOf(n, rasm) {
    if (/ \.\.\. | … /.test(n) && n.length < 140) return null;  // شطرا شعر: يتبع ما قبله
    let best = null, top = 0;
    for (const t of TOPICS) {
      let s = 0;
      for (const [re, w, only] of t.r) if (!only || rasm) s += Math.min(3, (n.match(re) || []).length) * w;
      if (s > top) { top = s; best = t.k; }
    }
    return top >= 1 ? best : null;
  }
  const words = x => new Set(norm(x).split(/[^ء-ي]+/).filter(w => w.length > 2).flatMap(w => [...forms(w)]));
  // عند اختيار لفظ: من أول جملة ورد فيها إلى آخرها، وما قبلها وما بعدها في «شرحه كاملًا»
  function around(p, w) {
    const at = p.ss.map(s => words(s).has(w)), a = at.indexOf(true), b = at.lastIndexOf(true);
    return a < 0 ? p.x : (a ? '… ' : '') + p.ss.slice(a, b + 1).join('').trim() + (b < at.length - 1 ? ' …' : '');
  }
  // قطع الشارح: ما تتابع من جمله في مطلب واحد قطعة واحدة
  function pieces(x, rasm) {
    const out = [];
    let last = null, tail = '';
    for (const p of x.split('\n')) {
      let cur = null;
      for (const s of sentences(p)) {
        const k = (/:\s*$/.test(tail) && last) || topicOf(norm(s), rasm) || last || 's';  // ما بعد النقطتين تابع لما قبلهما
        if (cur && cur.k === k) { cur.x += s; cur.ss.push(s); }
        else out.push(cur = {k, x: s, ss: [s]});
        last = k; tail = s;
      }
    }
    for (const c of out) c.w = words(c.x);
    return out;
  }

  const DATA = new Map();
  let seq = 0;
  /* block({verses: [{n, s, a, href, on}], items: [{id, short, who, segs: [{f, t, x, pg}], html}], open, rasm})
     items مرتبة بوفاة أصحابها، وpg نص الموضع جاهزًا، وhtml شرحه كاملًا بحواشيه، وrasm لمتون الرسم والضبط. */
  function block(o) {
    const id = `mj${seq++}`;
    DATA.set(id, o);
    const word = w => {
      const c = norm(w).replace(/[^ء-ي]/g, '');
      return c.length < 3 || STOP.has(c) ? esc(w) : `<button type="button" class="mj-w" data-w="${stem(c)}" aria-pressed="false">${esc(w)}</button>`;
    };
    const half = t => t.split(/\s+/).map(w => word(w)).join(' ');
    return `<section class="mj" id="${id}">${o.verses.map(v => `<div class="mt-v${v.on ? ' on' : ''}" id="mv${v.n}"><a class="mt-n" href="${esc(v.href)}">${ar(v.n)}</a><div class="mt-b"><span>${half(v.s)}</span><span>${half(v.a)}</span></div></div>`).join('')}
      ${o.items.length ? `<div class="mj-bar"></div><div class="mj-out"></div>` : ''}</section>`;
  }

  function prep(o) {
    if (o.ps) return;
    o.ps = [];
    for (const it of o.items) for (const g of it.segs) pieces(g.x, o.rasm).forEach((p, i) => o.ps.push({...p, it, g, i}));
  }
  const paint = (x, w) => {  // إبراز اللفظ المختار، والآيات
    const h = esc(x).replace(/﴿([^﴾]*)﴾/g, '<span class="ay">﴿$1﴾</span>');
    if (!w) return h;
    return h.replace(/(<[^>]*>)|([\u0621-\u065F\u0670-\u06D3\u06D6-\u06ED]+)/g, (m, tag, t) => {
      if (tag) return tag;
      const c = norm(t);
      return c.length > 2 && forms(c).has(w) ? `<mark>${t}</mark>` : t;
    });
  };
  const LONG = 420;
  function draw(el) {
    const o = DATA.get(el.id), bar = el.querySelector('.mj-bar'), out = el.querySelector('.mj-out');
    if (!bar) return;
    const {k, w} = o;
    if (!o.open) {
      bar.innerHTML = `<button type="button" class="mj-go">اجمع كلام الشراح <small>${o.items.length > 2 ? `${ar(o.items.length)} شروح` : o.items.length === 2 ? 'شرحان' : 'شرح'}</small></button>`;
      out.innerHTML = '';
      return;
    }
    prep(o);
    const ws = w ? o.ps.filter(p => p.w.has(w)) : o.ps;
    const n = t => new Set(ws.filter(p => p.k === t).map(p => p.it.id)).size;
    const ts = TOPICS.filter(t => n(t.k)), kk = ts.some(t => t.k === k) ? k : ts[0]?.k;
    bar.innerHTML = (w ? `<div class="mj-sel">ما قالوه في «<b>${esc(o.wt)}</b>» <button type="button" data-w="">كل البيت ×</button></div>` : '')
      + `<div class="mj-ts" role="tablist">${ts.map(t => `<button type="button" role="tab" aria-selected="${t.k === kk}" data-k="${t.k}">${t.t} <small>${ar(n(t.k))}</small></button>`).join('')}<button type="button" class="mj-x" aria-label="اطوِ">اطوِ</button></div>`;
    if (!ts.length) { out.innerHTML = '<p class="mj-no">لم يرد هذا اللفظ بعينه في كلام الشراح على البيت.</p>'; return; }
    const by = new Map();
    for (const p of ws) if (p.k === kk) (by.get(p.it) || by.set(p.it, []).get(p.it)).push(p);
    const lo = o.verses[0].n, hi = o.verses[o.verses.length - 1].n;
    out.innerHTML = [...by].map(([it, ps]) => {
      const xs = new Map(ps.map(p => [p, w ? around(p, w) : p.x.trim()])), len = [...xs.values()].reduce((a, x) => a + x.length, 0);
      let prev = null;
      const body = ps.map(p => {
        const gap = prev && (prev.g !== p.g || p.i !== prev.i + 1) ? '<span class="mj-gap">…</span>' : '';
        prev = p;
        return `${gap}<p>${paint(xs.get(p), w)}</p>`;
      }).join('');
      const gs = [...new Set(ps.map(p => p.g))];
      return `<article class="mj-a${len > LONG ? ' cut' : ''}"><header><b>${esc(it.short)}</b> <small>${esc(it.who)}</small></header><div class="mj-t" data-no-more>${body}</div>
        <footer>${len > LONG ? '<button type="button" class="mj-more">بقية كلامه</button>' : ''}<button type="button" class="mj-ctx" data-i="${esc(it.id)}">شرحه كاملًا</button><span>${gs.map(g => (g.f !== lo || g.t !== hi ? `البيت ${ar(g.f)}${g.t > g.f ? `–${ar(g.t)}` : ''}، ` : '') + esc(g.pg)).join(' · ')}</span></footer></article>`;
    }).join('') + '<p class="mj-by">التقسيم على المطالب آلي بأمارات الكلام، والنص بحروفه. وللنص متصلًا اضغط «شرحه كاملًا».</p>';
  }

  function bind(root) {
    root.querySelectorAll('.mj').forEach(el => {
      draw(el);
      el.onclick = e => {
        const b = e.target.closest('button');
        if (!b) return;
        if (b.classList.contains('mt-fn')) {  // رقم الحاشية يفتحها، كما في سائر طرق العرض
          const n = el.querySelector(`[data-note="${b.dataset.fn}"]`);
          if (n) { n.closest('details').open = true; el.querySelectorAll('.mt-note.on').forEach(x => x.classList.remove('on')); n.classList.add('on'); n.scrollIntoView({block: 'center'}); }
          return;
        }
        const o = DATA.get(el.id);
        if (b.classList.contains('mj-go')) o.open = true;
        else if (b.classList.contains('mj-x')) { o.open = false; o.w = ''; }
        else if (b.dataset.k) o.k = b.dataset.k;
        else if (b.dataset.w != null) { o.w = o.w === b.dataset.w ? '' : b.dataset.w; o.wt = b.textContent; o.open = true; }
        else if (b.classList.contains('mj-more')) { b.closest('.mj-a').classList.remove('cut'); b.remove(); return; }
        else if (b.classList.contains('mj-ctx')) {
          const a = b.closest('.mj-a'), it = o.items.find(x => String(x.id) === b.dataset.i);
          a.classList.remove('cut');
          a.querySelector('.mj-t').innerHTML = it.html();
          a.querySelector('.mj-more')?.remove(); b.remove();
          return;
        } else return;
        el.querySelectorAll('.mj-w').forEach(x => x.setAttribute('aria-pressed', String(!!o.w && x.dataset.w === o.w)));
        draw(el);
      };
    });
  }
  window.mathabaJami = {block, bind, clear: () => DATA.clear(), pieces, TOPICS};
})();
