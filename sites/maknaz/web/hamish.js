'use strict';
// مكنز: المصحف الجامع. صفحة المصحف بنص حفص، وعلى كلمات الفرش المتواتر علامة وعلى ما فيه قراءة شاذة علامة، يخفي القارئ أيهما شاء،
// وبجانبها (وتحتها على الجوال) قراءات الصفحة كلها على طريقة مصحف الكويت: القراءات (الفرش كلمة كلمة)، والأصول (جدول بالأبواب)، والشواهد، ثم الشاذ؛ على «الشاطبية والدرة» أو «الطيبة».
// البيانات من data/khilaf كسائر مكنز، ولا يُكتب «الباقون» إلا إذا اكتملت نسبة الرواة العشرين في الموضع.
const Hamish = (() => {
  const name = a => {
    const n = a.level === 'qari' && a.who === 'خلف' ? 'خلف العاشر' : a.who;
    return a.level === 'rawi' && ['الدوري', 'خلف'].includes(a.who) && a.qari ? `${n} عن ${QARI_GEN[a.qari] || a.qari}` : n;
  };
  // أسماء من نُسب إليهم الوجه: كل اسم مرة، ومعه الخلف أو الطريق إن كانت النسبة كلها من طريق بعينه
  function who(w) {
    const m = new Map();
    for (const a of [...w.attrs].sort((x, y) => x.o - y.o)) { const n = name(a); if (!m.has(n)) m.set(n, []); m.get(n).push(a); }
    return [...m].map(([n, as]) => {
      const tq = as.every(a => a.tariq) ? [...new Set(as.map(a => a.tariq))] : [];
      return `<b>${esc(n)}</b>${tq.length ? ` <small>من طريق ${esc(tq.join(' و'))}</small>` : as.some(a => a.khulf) ? ' <small>بخلف عنه</small>' : ''}`;
    }).join('، ');
  }
  const covers = (w, r) => w.attrs.some(a => a.rid === r.id || (a.level === 'qari' && a.who === r.qari));
  const full = ws => META.riwayat.every(r => ws.some(w => covers(w, r)));
  const inLens = sp => usulOk(sp, LENS());
  // أوجه الموضع على المرجع: غير وجه حفص أولًا، ثم وجه حفص، و«الباقون» إن اكتملت النسبة
  function lines(sp, text) {
    const L = lensSpan(sp, LENS()), ws = [...L.wujuh].sort((x, y) => !!x.hafs - !!y.hafs), hafs = ws.filter(w => w.hafs), rest = hafs.length === 1 && ws.length > 1 && full(ws);
    return ws.map(w => `<p class="${w.hafs ? 'hm-r' : ''}">${text ? `<span class="hm-q">${qtext(w.text)}</span> ` : ''}${w.desc ? esc(w.desc) + ': ' : ''}${w.hafs && rest ? 'الباقون' : who(w)}.</p>`).join('') +
      (L.other ? otherNote() : '');
  }
  const otherNote = () => `<p class="hm-r"><small>النسبة هنا من «${LENS() === 'sd' ? 'النشر' : 'البدور الزاهرة'}»؛ لم يُدخل الموضع من مصدر المرجع المختار بعد.</small></p>`;
  // علامة الإمالة لا يرسمها خط حفص في غير موضعها، فتُكتب الكلمة التي هي فيها بخط أميري القرآني
  const qtext = t => /\u06EA/.test(t) ? `<span class="hm-am">${esc(t)}</span>` : esc(t);
  const wbtn = (sp, t) => `<button type="button" class="hm-w" data-hk="${sp.keys.join(' ')}">${esc(t)}<small>${ar(ayahNo(sp.keys[0]))}</small></button>`;
  const ayahNo = k => k.split(':')[1];
  const wtext = sp => sp.keys.map(k => words.get(k)?.h || '').join(' ');

  const TABS = [['q', 'القراءات'], ['u', 'الأصول'], ['s', 'الشواهد'], ['x', 'الشاذ']];
  // تبويبات اللوح: أيقونة واسم على الجوال (كمصحف الكويت)، والاسم وحده على الشاشة العريضة، ومعها زر الإغلاق وزر تفصيل الكلمة المضغوطة
  const ICON = {q: 'M4 9v6h4l5 4V5L8 9zM16.5 9a4 4 0 0 1 0 6M19 6.5a8 8 0 0 1 0 11', u: 'M6 3h12v18H6zM9 8h6M9 12h6M9 16h4', s: 'M12 6c-2-1.6-5-2-9-2v14c4 0 7 .4 9 2 2-1.6 5-2 9-2V4c-4 0-7 .4-9 2zM12 6v14', x: 'M12 3l9 9-9 9-9-9zM12 8v5M12 16v.5', t: 'M12 5v14M5 12h14'};
  const tabsHTML = list => `<div class="hm-tabs" role="tablist">${list.map(([t, n]) => `<button type="button" role="tab" id="hmt-${t}" data-ht="${t}" aria-controls="hmp-${t}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="${ICON[t]}"/></svg>${n}</button>`).join('')}
    <button type="button" class="hm-x" data-mf-x aria-label="إغلاق">✕</button></div><button type="button" class="hm-more" hidden></button>`;
  const COUNT = ['', '', 'قراءتان', 'ثلاث قراءات', 'أربع قراءات', 'خمس قراءات', 'ست قراءات', 'سبع قراءات', 'ثماني قراءات', 'تسع قراءات', 'عشر قراءات'];
  let tab = localStorage.getItem('maknaz.hm');
  if (!TABS.some(([t]) => t === tab)) tab = 'q';

  // علامتا الوجه: الفرش المتواتر (rwd) وما فيه قراءة شاذة (shz). والأصول في جدولها. تُكتب العلامتان دائمًا ويخفيهما التنسيق
  // بصنف على #mushaf، فلا يعاد رسم الوجه؛ ويُحفظ ما أخفاه القارئ لا ما أظهره
  const MARKS = [['m', 'المتواتر'], ['x', 'الشاذ']], MK = 'maknaz.marks-off';
  const off = () => new Set((localStorage.getItem(MK) || '').split(',').filter(Boolean));
  const SHZ = new Set(), DONE = new Set();
  async function load(surahs) {
    await Promise.all([...surahs].filter(s => !DONE.has(s)).map(async s => {
      const d = await shadhOf(s); if (!d) return;
      for (const it of d.items) if (it.class === 'shadh') it.keys.forEach(k => SHZ.add(k));
      DONE.add(s);
    }));
  }
  function paintMarks() {
    const x = off(), el = $('#mushaf');
    for (const [m] of MARKS) el.classList.toggle(`mk-off-${m}`, x.has(m));
    document.querySelectorAll('[data-mark]').forEach(b => b.setAttribute('aria-pressed', String(!x.has(b.dataset.mark))));
  }
  const keyHTML = () => `<div class="mkeys" role="group" aria-label="علامات المصحف">${MARKS.map(([m, t]) =>
    `<button type="button" class="mkey mkey-${m}" data-mark="${m}" aria-pressed="${!off().has(m)}" title="أظهر علامة ${t} أو أخفها">${t}</button>`).join('')}<span class="mkey mkey-b">كلاهما</span></div>`;
  function bindKey(root) {
    root.querySelectorAll('[data-mark]').forEach(b => b.onclick = () => {
      const x = off(), m = b.dataset.mark; x.has(m) ? x.delete(m) : x.add(m);
      localStorage.setItem(MK, [...x].join(',')); paintMarks();
    });
    paintMarks();
  }
  const cls = k => [...((spansOf.get(k) || []).some(sp => isFarsh(sp) && lensSpan(sp, LENS()).wujuh.some(w => !w.hafs)) ? ['rwd'] : []), ...(SHZ.has(k) ? ['shz'] : [])];
  // القراءات الشاذة في الصفحة كلمة كلمة، بنص المعجم وتوجيهها كما في لوحة الكلمة
  async function shadhPage(bySurah, pos) {
    let h = '';
    for (const [s, ks] of bySurah) {
      const [d, td] = await Promise.all([shadhOf(s), tawjihOf(s)]), here = new Set(ks), g = new Map();
      (d?.items || []).forEach((it, i) => {
        if (it.class !== 'shadh' || !it.keys.some(k => here.has(k))) return;
        const id = it.keys.join(' '); if (!g.has(id)) g.set(id, []); g.get(id).push({...it, i});
      });
      if (g.size && bySurah.size > 1) h += `<h3>سورة ${esc(surahName(s))}</h3>`;
      const at = id => Math.min(...id.split(' ').map(k => pos.get(k) ?? Infinity));
      for (const [id, its] of [...g].sort((x, y) => at(x[0]) - at(y[0]))) {
        const ks2 = id.split(' '), t = ks2.map(k => words.get(k)?.h || '').join(' ');
        h += `<div class="hm-i" data-hk="${id}"><p>${word(t)} <small>الآية ${ar(ayahNo(ks2[0]))}</small></p>${its.map(it => shItem(it, d, {d: td, list: td?.entries || []})).join('')}</div>`;
      }
    }
    return h;
  }

  // مواضع الفرش المتفقة لفظًا وقراءة في الصفحة تُجمع في بند واحد. قراءة حفص أولًا، وما بعدها بالأزرق
  function farshItems(own) {
    const g = new Map();
    for (const sp of own) {
      const ws = [...lensSpan(sp, LENS()).wujuh].sort((x, y) => !!y.hafs - !!x.hafs), body = ws.map(w =>
        `<p class="${w.hafs ? 'hm-1' : 'hm-2'}"><span class="hm-q">${qtext(w.text)}</span> ${w.desc ? esc(w.desc) + ': ' : ''}${who(w)}.</p>`).join('');
      const id = wtext(sp) + body;
      if (!g.has(id)) g.set(id, {sp, sps: [], n: ws.length, body});
      g.get(id).sps.push(sp);
    }
    return [...g.values()].map(x => ({...x, note: lensSpan(x.sp, LENS()).other}));
  }
  const word = t => `<span class="hm-h">﴿${esc(t)}﴾</span>`;
  // الشواهد من متون المرجع: كل بيت مرة واحدة، وفوقه الكلمات التي يشهد لها (أو قواعد الأصول)
  function shawahid(list, lens = LENS()) {
    const srcs = (lens === 'tayyiba' ? ['tayyiba'] : ['shatibiyya', 'durra']).map(m => META.matn[m]), g = new Map();
    for (const {sp, d, label} of list) for (const w of lensSpan(sp, lens).wujuh) for (const v of w.shawahid) {
      const b = d.verses[v];
      if (!b || !srcs.includes(b.src)) continue;
      const id = `${b.src}:${b.no}`;
      // بيت ياءات الإضافة في آخر السورة يذكرها جملةً، ورموزه لغيرها
      const coll = w.bab === 'ياءات الإضافة' && META.sources[b.src]?.short === 'الشاطبية' && b.no >= 445;
      if (!g.has(id)) g.set(id, {b, coll: true, labels: new Set()});
      const x = g.get(id); x.labels.add(label); x.coll &&= coll;
    }
    return [...g.values()].map(({b, coll, labels}) => `<div class="hm-s">${[...labels].join(' ')}${baytHTML(b, coll)}</div>`).join('');
  }

  async function render(el, pd) {
    const keys = pd.l.flatMap(L => (L.k || []).map(w => w.k).filter(Boolean)), pos = new Map(keys.map((k, i) => [k, i]));
    await loadAyahWords(keys);
    const bySurah = new Map();
    for (const k of keys) { const s = surahOfKey(k); if (!bySurah.has(s)) bySurah.set(s, []); bySurah.get(s).push(k); }
    const at = sp => Math.min(...sp.keys.map(k => pos.get(k) ?? Infinity));
    let farsh = '', nf = 0; const abwab = new Map(), shF = [], shU = [];
    for (const [s, ks] of bySurah) {
      const {d, spans} = await spansFor(ks);
      const own = linkFarsh(spans).filter(sp => lensSpan(sp, LENS()).wujuh.length).sort((x, y) => at(x) - at(y));
      if (own.length && bySurah.size > 1) farsh += `<h3>سورة ${esc(surahName(s))}</h3>`;
      for (const {sp, sps, n, body, note} of farshItems(own)) {
        nf++;
        const ay = [...new Set(sps.map(x => ayahNo(x.keys[0])))].map(ar);
        farsh += `<div class="hm-i" data-hk="${sps.flatMap(x => x.keys).join(' ')}"><p>${word(wtext(sp))} <small>(${ar(nf)})${COUNT[n] ? ` فيها ${COUNT[n]}` : ''}، ${ay.length > 1 ? 'الآيات' : 'الآية'} ${ay.join('، ')}</small></p>${body}${note ? otherNote() : ''}</div>`;
      }
      for (const sp of own) shF.push({sp, d, label: word(wtext(sp))});
      for (const sp of spans.filter(sp => !isFarsh(sp) && inLens(sp) && lensSpan(sp, LENS()).wujuh.some(w => !w.hafs)).sort((x, y) => at(x) - at(y))) {
        const b = babOf(sp), t = (sp.rule != null && d.rules[sp.rule]?.title) || b;
        if (!abwab.has(b)) abwab.set(b, new Map());
        const id = sp.rule != null ? t : `s${sp.id}`, g = abwab.get(b);
        if (!g.has(id)) g.set(id, {t, sps: []});
        g.get(id).sps.push(sp);
        shU.push({sp, d, label: `<span class="hm-t">${esc(t)}</span>`, b});
      }
    }
    const order = b => { const i = META.abwab.indexOf(b); return i < 0 ? 99 : i; };
    const rows = [...abwab].sort((x, y) => order(x[0]) - order(y[0])).flatMap(([b, g]) => [...g.values()].map(({t, sps}) => {
      const one = sps.length === 1;
      return `<tr class="hm-i" data-hk="${sps.flatMap(sp => sp.keys).join(' ')}"><th scope="row">${esc(t)}${t !== b ? `<small>${esc(b)}</small>` : ''}</th><td><div class="hm-ws">${sps.map(sp => wbtn(sp, wtext(sp))).join('')}</div>${lines(sps[0], one && new Set(sps[0].wujuh.map(w => w.text)).size > 1)}</td></tr>`;
    })).join('');
    const amm = Abwab.page(keys), usul = amm.first + (rows ? `<table class="hm-tb">${rows}</table>` : '') + amm.last;
    shU.sort((x, y) => order(x.b) - order(y.b));
    const sf = shawahid(shF), su = shawahid(shU), none = t => `<p class="muted">${t}</p>`;
    const sx = await shadhPage(bySurah, pos);
    const body = {q: nf ? farsh : none('لا خلاف في الفرش في هذه الصفحة.'), u: usul || none('لا خلاف في الأصول في هذه الصفحة.'),
      s: (sf ? `<h3>شواهد الفرش</h3>${sf}` : '') + (su ? `<details${sf ? '' : ' open'}><summary>شواهد الأصول</summary>${su}</details>` : '') || none('لا شواهد مدخلة لهذه الصفحة.'),
      x: sx ? `${sx}<p class="src">من «معجم القراءات» لعبد اللطيف الخطيب. الشاذ: ما لم يرد في النشر والطيبة والشاطبية والدرة ولو نُسب إلى أحد العشرة.</p>` : none('لا قراءة شاذة مذكورة في هذه الصفحة.')};
    el.innerHTML = `${tabsHTML(TABS)}
      <div class="pmseg" role="radiogroup" aria-label="المرجع">${MARJA.map(([m, t]) =>
      `<button type="button" data-hpm="${m}" class="${LENS() === m ? 'on' : ''}" role="radio" aria-checked="${LENS() === m}">${t}</button>`).join('')}</div>
      ${TABS.map(([t]) => `<section role="tabpanel" id="hmp-${t}" aria-labelledby="hmt-${t}">${body[t]}</section>`).join('')}`;
    open(tab);
    el.querySelectorAll('[data-ht]').forEach(b => b.onclick = () => { open(b.dataset.ht); localStorage.setItem('maknaz.hm', tab); });
    el.querySelectorAll('[data-hpm]').forEach(b => b.onclick = () => { S.pm = b.dataset.hpm; localStorage.setItem('maknaz.pm', S.pm); applyLens(); });
    el.querySelectorAll('.hm-w').forEach(b => b.onclick = () => { const k = b.dataset.hk.split(' ')[0]; history.replaceState(null, '', `#w/${k}`); openWord(k); });
  }
  // تبويب «زيادات الطيبة» مع مصحف الراوي على الطيبة: ما زادته له في الصفحة على الشاطبية (أو الدرة) قاعدةً قاعدة، ثم شواهده من الطيبة
  async function tayPage(keys, r) {
    const g = new Map(), sh = [];
    for (const [s, ks] of Map.groupBy(keys, surahOfKey)) {
      const d = await khilafOf(s), seen = new Set();
      for (const k of ks) for (const {sp, add} of tayAdds(k)) {
        if (seen.has(sp.id)) continue;
        seen.add(sp.id);
        const f = isFarsh(sp), b = f ? 'الفرش' : babOf(sp), t = f ? wtext(sp) : (sp.rule != null && d.rules[sp.rule]?.title) || b;
        const all = wajhOf(sp, r).map(w => {
          const notes = [...new Set(w.attrs.filter(a => forRiwaya(a, r) && /طريق|رواية|الجمهور|وصل|وقف/.test(a.notes || '') && !/المطبوع/.test(a.notes)).map(a => a.notes))];
          return `<p class="${add.includes(w) ? 'hm-1 hm-z' : 'hm-r'}">${f ? `<span class="hm-q">${qtext(w.text)}</span> ` : ''}${esc(w.desc || (w.hafs ? 'كحفص' : ''))}${notes.length ? ` <small>${esc(notes.join('، '))}</small>` : ''}${add.includes(w) ? '' : ` <small>(في ${MATN[r.matn]} أيضًا)</small>`}</p>`;
        }).join('');
        const id = f ? `f${sp.id}` : t + all;
        if (!g.has(id)) g.set(id, {b, t, f, all, sps: []});
        g.get(id).sps.push(sp);
        sh.push({sp, d, label: f ? word(t) : `<span class="hm-t">${esc(t)}</span>`});
      }
    }
    const order = x => x.f ? -1 : META.abwab.indexOf(x.b) + (RW_PLAIN.has(x.b) ? 100 : 0);  // ما لا يُعلَّم في الوجه آخرًا
    const rows = [...g.values()].sort((x, y) => order(x) - order(y)).map(({b, t, f, all, sps}) =>
      `<tr class="hm-i" data-hk="${sps.flatMap(sp => sp.keys).join(' ')}"><th scope="row">${f ? 'الفرش' : esc(t)}${!f && t !== b ? `<small>${esc(b)}</small>` : ''}</th><td><div class="hm-ws">${sps.map(sp => wbtn(sp, wtext(sp))).join('')}</div>${all}</td></tr>`).join('');
    const ver = shawahid(sh);
    return `<div class="hm-ty">
      <p class="hm-key"><span class="w rwt">أزرق</span>: زادت فيه الطيبة وجهًا. ${r.rawi === 'حفص' ? '' : '<span class="w rwd">أخضر</span>: يخالف فيه حفصًا على المرجعين.'} وما زادته في المد والوقف في الجدول وحده.</p>
      ${rows ? `<table class="hm-tb">${rows}</table>` : `<p class="muted">لا زيادة له في الطيبة على ${MATN[r.matn]} في هذه الصفحة.</p>`}
      ${ver ? `<details><summary>الشواهد من طيبة النشر</summary>${ver}</details>` : ''}</div>`;
  }
  // بجانب مصحف الراوي (وتحته على الجوال) بيانات روايته في الصفحة: ما خالف فيه حفصًا من الفرش كلمة كلمة، ومن الأصول قاعدة قاعدة، وشواهدهما،
  // ومعها على الطيبة ما زادته له. ورواية حفص هي نص الصفحة، فيُذكر له الفرش كله ومن وافقه فيه
  const RTABS = [['q', 'الفرش'], ['u', 'الأصول'], ['s', 'الشواهد'], ['t', 'زيادات الطيبة']];
  async function rawi(el, pd) {
    const h0 = META.riwayat.find(x => x.rawi === 'حفص'), r = SEL()[0] || {...h0, m: h0.matn}, tay = r.m === 'tayyiba', lens = tay ? 'tayyiba' : 'sd', hafs = r.id === h0.id;
    const keys = pd.l.flatMap(L => (L.k || []).map(w => w.k).filter(Boolean)), pos = new Map(keys.map((k, i) => [k, i]));
    await loadAyahWords(keys);
    const at = sp => Math.min(...sp.keys.map(k => pos.get(k) ?? Infinity)), mine = sp => wajhOf(sp, r), diff = sp => mine(sp).some(w => !w.hafs);
    const farsh = new Map(), usul = new Map(), shF = [], shU = [];
    const khulf = w => { const as = w.attrs.filter(a => forRiwaya(a, r)); return as.length && as.every(a => a.khulf) ? ' <small>بخلف عنه</small>' : ''; };
    for (const [, ks] of Map.groupBy(keys, surahOfKey)) {
      const {d, spans} = await spansFor(ks);
      for (const sp of linkFarsh(spans).filter(sp => hafs ? mine(sp).length : diff(sp)).sort((x, y) => at(x) - at(y))) {
        const ws = lensSpan(sp, lens).wujuh, his = mine(sp), own = ws.filter(w => his.some(m => m.text === w.text && m.desc === w.desc)), h = ws.find(w => w.hafs);
        const body = own.map(w => `<p class="hm-2"><span class="hm-q">${qtext(w.text)}</span> ${w.desc ? esc(w.desc) + ': ' : ''}${who(w)}.</p>`).join('') +
          (!hafs && h && !own.includes(h) ? `<p class="hm-r">وحفص: <span class="hm-q">${qtext(h.text)}</span>${h.desc ? ' ' + esc(h.desc) : ''}.</p>` : '');
        const id = wtext(sp) + body;
        if (!farsh.has(id)) farsh.set(id, {sp, body, sps: []});
        farsh.get(id).sps.push(sp); shF.push({sp, d, label: word(wtext(sp))});
      }
      for (const sp of spans.filter(sp => !isFarsh(sp) && diff(sp)).sort((x, y) => at(x) - at(y))) {
        const b = babOf(sp), t = (sp.rule != null && d.rules[sp.rule]?.title) || b;
        const all = [...new Set(mine(sp).map(w => `<p>${esc(w.desc || (w.hafs ? 'كحفص' : w.text))}${khulf(w)}</p>`))].join('');
        const id = b + t + all;
        if (!usul.has(id)) usul.set(id, {b, t, all, sps: []});
        usul.get(id).sps.push(sp); shU.push({sp, d, label: `<span class="hm-t">${esc(t)}</span>`});
      }
    }
    const order = b => { const i = META.abwab.indexOf(b); return i < 0 ? 99 : i; };
    const fh = [...farsh.values()].map(({sp, body, sps}) => { const ay = [...new Set(sps.map(x => ayahNo(x.keys[0])))].map(ar);
      return `<div class="hm-i" data-hk="${sps.flatMap(x => x.keys).join(' ')}"><p>${word(wtext(sp))} <small>${ay.length > 1 ? 'الآيات' : 'الآية'} ${ay.join('، ')}</small></p>${body}</div>`; }).join('');
    const uh = [...usul.values()].sort((x, y) => order(x.b) - order(y.b)).map(({b, t, all, sps}) =>
      `<tr class="hm-i" data-hk="${sps.flatMap(sp => sp.keys).join(' ')}"><th scope="row">${esc(t)}${t !== b ? `<small>${esc(b)}</small>` : ''}</th><td><div class="hm-ws">${sps.map(sp => wbtn(sp, wtext(sp))).join('')}</div>${all}</td></tr>`).join('');
    const sf = shawahid(shF, lens), su = shawahid(shU, lens), none = t => `<p class="muted">${t}</p>`;
    const nm = rwName({...r, qari: QARI_GEN[r.qari] || (r.qari === 'خلف' ? 'خلف العاشر' : r.qari)});
    const body = {
      q: fh || none(hafs ? 'لا خلاف في الفرش في هذه الصفحة.' : 'لا يخالف حفصًا في فرش هذه الصفحة.'),
      u: uh ? `<table class="hm-tb">${uh}</table>` : none(hafs ? 'نص الصفحة على رواية حفص.' : 'لا يخالف حفصًا في أصول هذه الصفحة.'),
      s: (sf ? `<h3>شواهد الفرش</h3>${sf}` : '') + (su ? `<details${sf ? '' : ' open'}><summary>شواهد الأصول</summary>${su}</details>` : '') || none('لا شواهد مدخلة لهذه الصفحة.'),
      t: tay ? await tayPage(keys, r) : ''};
    const tabs = RTABS.filter(([t]) => t !== 't' || tay);
    el.innerHTML = `${tabsHTML(tabs)}
      <h2 class="hm-nm">${esc(nm)}${tay ? '، من الطيبة' : ''}${hafs ? '' : ' <small>ما خالف فيه حفصًا في الصفحة</small>'}</h2>
      ${tabs.map(([t]) => `<section role="tabpanel" id="hmp-${t}" aria-labelledby="hmt-${t}">${body[t]}</section>`).join('')}`;
    open(tabs.some(([t]) => t === tab) ? tab : 'q');
    el.querySelectorAll('[data-ht]').forEach(b => b.onclick = () => open(b.dataset.ht));
    el.querySelectorAll('.hm-w').forEach(b => b.onclick = () => { const k = b.dataset.hk.split(' ')[0]; history.replaceState(null, '', `#w/${k}`); openWord(k); });
  }
  function open(t) {
    tab = t;
    document.querySelectorAll('.hm [data-ht]').forEach(b => b.setAttribute('aria-selected', b.dataset.ht === t));
    document.querySelectorAll('.hm [role=tabpanel]').forEach(p => p.hidden = p.id !== `hmp-${t}`);
  }

  // الضغط على كلمة في الوجه يُبرز ما لها في القسم المفتوح (وإلا فقسمها) وينتقل إلى أوله؛ وما ليس له فيه شيء تُفتح لوحته
  function show(k) {
    const full = window.mathabaFull?.on();
    if (innerWidth <= 900 && !full) return false;  // الهامش تحت الوجه: لوحة الكلمة أقرب من النزول إليه، إلا في ملء الشاشة فهو لوح في النصف الأسفل
    const has = e => e.dataset.hk.split(' ').includes(k), hits = [...document.querySelectorAll('.hm .hm-i')].filter(has);
    document.querySelectorAll('#mushaf .on:not(.pmseg .on)').forEach(e => e.classList.remove('on'));
    if (!hits.length) return false;
    closePanel();
    if (full) window.mathabaFull.sheet();
    const more = document.querySelector('.hm-more');
    more.hidden = false; more.innerHTML = `كل ما في مكنز عن <span class="hm-q">${esc(words.get(k)?.h || '')}</span> ←`; more.onclick = () => { history.replaceState(null, '', `#w/${k}`); openWord(k); };
    if (!hits.some(e => e.closest('[role=tabpanel]').id === `hmp-${tab}`)) open(['q', 'x', 'u', 't', 's'].find(t => hits.some(e => e.closest('[role=tabpanel]').id === `hmp-${t}`)));  // ما عليه علامة في الوجه أولًا
    document.querySelectorAll(`#mushaf .w[data-k="${k}"]`).forEach(e => e.classList.add('on'));
    hits.forEach(e => { e.classList.add('on'); e.closest('details')?.setAttribute('open', ''); e.querySelectorAll('.hm-w').forEach(b => b.classList.toggle('on', has(b))); });
    const h = hits.find(e => e.getClientRects().length), smooth = matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth';
    (h.querySelector('td') || h).append(more);
    if (full) { const b = h.closest('.hm'); b.scrollTo({top: b.scrollTop + h.getBoundingClientRect().top - b.getBoundingClientRect().top - b.querySelector('.hm-tabs').offsetHeight - 6, behavior: smooth}); }
    else h.scrollIntoView({block: 'center', behavior: smooth});
    return true;
  }
  return {cls, load, keyHTML, bindKey, render, rawi, show};
})();
