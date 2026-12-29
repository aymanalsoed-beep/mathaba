/* مرقوم · علامات الضبط في المصاحف السبعة (data/dabt_masahif.json) */
'use strict';
(() => {
  const $ = s => document.querySelector(s);
  const ar = n => Number(n).toLocaleString('ar-EG');
  const esc = s => String(s).replace(/[&<>"]/g, c => ({'&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;'}[c]));
  const RW = [[1, 'حفص', 'hafs'], [6, 'شعبة', 'shubah'], [2, 'قالون', 'qalun'], [5, 'ورش', 'warsh'], [3, 'البزي', 'bazzi'], [4, 'الدوري', 'duri'], [7, 'السوسي', 'susi']];
  const NAME = Object.fromEntries(RW.map(r => [r[0], r[1]])), FONT = Object.fromEntries(RW.map(r => [r[0], r[2]]));
  const KIND = {istilah: ['اختلاف اصطلاح', 'r'], riwaya: ['تابع للرواية', 'g'], ittifaq: ['متفق عليه', 'm']};
  const S = {rw: new Set(RW.map(r => r[0])), kind: '', topic: ''};
  let D, HS, SURAH;

  drawLogo(); initTheme();
  const st = document.createElement('style');
  st.textContent = RW.map(r => `@font-face{font-family:"rw-${r[2]}";src:url(fonts/riwayat/${r[2]}.ttf);font-display:swap}`).join('');
  document.head.appendChild(st);

  // مجموعات المسألة في المصاحف المختارة وحدها
  const groups = it => it.groups.map(g => ({...g, rw: g.rw.filter(r => S.rw.has(r))})).filter(g => g.rw.length);
  function shown() {
    return D.items.filter(it => (!S.kind || it.kind === S.kind) && (!S.topic || it.topic === S.topic)
      // عند المقارنة بين بعض المصاحف تُخفى المسائل المختلفة التي لا يظهر خلافها بين المختار منها
      && (it.kind === 'ittifaq' || S.rw.size === 1 || groups(it).length > 1));
  }
  const btn = (k, v, on, t, c = '') => `<button type="button" class="${c}" data-${k}="${v}" aria-pressed="${on}">${t}</button>`;
  function filters() {
    const all = S.rw.size === RW.length;
    $('#flt').innerHTML = `<div class="db-r" role="group" aria-label="المصاحف"><b>المصاحف</b>${RW.map(r => btn('rw', r[0], S.rw.has(r[0]), r[1])).join('')}${all ? '' : '<button type="button" class="lk" data-all>السبعة كلها</button>'}</div>
      <div class="db-r" role="group" aria-label="نوع المسألة"><b>النوع</b>${btn('kind', '', !S.kind, 'الكل')}${Object.entries(KIND).map(([k, v]) => btn('kind', k, S.kind === k, v[0])).join('')}</div>
      <div class="db-r"><b><label for="topic">الباب</label></b><select id="topic"><option value="">كل الأبواب</option>${D.topics.map(t => `<option${S.topic === t ? ' selected' : ''}>${esc(t)}</option>`).join('')}</select></div>`;
  }
  const word = (e, r) => `<figure><span class="q" style="font-family:'rw-${FONT[r]}'">${esc(e.t[r])}</span>${e.n ? `<figcaption>${esc(e.n)}</figcaption>` : ''}</figure>`;
  const quote = (l, t, c) => t ? `<div class="${c}"><b>${l}</b><p>«${esc(t)}»</p></div>` : '';
  function tawjih(it) {
    const L = (it.hsn || []).map(n => HS && HS.by[n]).filter(Boolean);
    if (!L.length) return '';
    return `<details><summary>شرحها وتوجيهها</summary>${L.map(m => `${L.length > 1 ? `<h4>${esc(m.name)}</h4>` : ''}
      ${quote('محل الاتفاق', m.ittifaq, 'hs-i')}${quote('النص', m.nass, 'hs-i')}
      ${m.sharq || m.gharb ? `<div class="hs-g">${quote('المشارقة', m.sharq, 'hs-s')}${quote('المغاربة', m.gharb, 'hs-m')}</div>` : ''}
      ${m.wajh_sharq || m.wajh_gharb ? `<div class="hs-g">${quote('توجيه المشارقة', m.wajh_sharq, 'hs-s')}${quote('توجيه المغاربة', m.wajh_gharb, 'hs-m')}</div>` : ''}
      ${quote('التوجيه', m.wajh, 'hs-i')}`).join('')}<p class="muted">${esc(HS.book)}، ${esc(HS.author)}، ${esc(L[0].loc)}.</p></details>`;
  }
  function card(it) {
    const k = KIND[it.kind], e = it.ex[0];
    const first = [...S.rw][0] || 1;
    return `<section class="db-i" id="${it.id}"><div class="db-h"><h3>${esc(it.name)}</h3><span class="tag ${k[1]}">${k[0]}</span></div>
      <div class="db-g">${groups(it).map(g => `<div class="db-k"><div class="db-w">${it.ex.map(x => word(x, g.rw[0])).join('')}</div>
        <p>${esc(g.see)}</p><div class="who">${g.rw.length === RW.length ? 'المصاحف السبعة' : g.rw.map(r => NAME[r]).join('، ')}</div></div>`).join('')}</div>
      ${it.note ? `<p class="db-n">${esc(it.note)}</p>` : ''}
      <div class="db-m">${tawjih(it)}<details><summary>مواضعها في المصحف</summary>
        <p class="db-n">المثال من ${esc(SURAH[e.s - 1])} ${ar(e.a)}. ${it.n === 1 ? 'موضع واحد.' : `${ar(it.n)} ${esc(it.nl || 'كلمة')}${it.n > it.places.length ? '، وهذه أولها' : ''}:`}</p>
        <div class="db-p">${it.places.map(p => `<a href="./#v2/${p[2]}/${first}/w${p[3]}"><span class="q">${esc(p[4])}</span><small>${esc(SURAH[p[0] - 1])} ${ar(p[1])}</small></a>`).join('')}</div></details></div></section>`;
  }
  function draw() {
    filters();
    const L = shown();
    const only = S.rw.size < RW.length && S.rw.size > 1;
    $('#cnt').textContent = `${ar(L.length)} مسألة${only ? `. أُخفي من المختلف فيه ما لا يختلف فيه ${RW.filter(r => S.rw.has(r[0])).map(r => r[1]).join(' و')}` : ''}.`;
    $('#out').innerHTML = D.topics.map(t => {
      const x = L.filter(it => it.topic === t);
      return x.length ? `<h2 class="db-t">${esc(t)}</h2>${x.map(card).join('')}` : '';
    }).join('') || '<p class="muted">لا مسائل بهذا الاختيار.</p>';
    if (!$('#src')) $('#main').insertAdjacentHTML('beforeend', `<p class="db-n" id="src">وصف ما يُرى في كل خانة مأخوذ من نصوص مجمع الملك فهد الرقمية للروايات السبع وخطوطها، وقد تخالفها طبعة ورقية في بعض العلامات. وأعداد الكلمات محسوبة من هذه النصوص. والتوجيه بنص الباحث المذكور معه.</p>`);
  }
  $('#flt').addEventListener('click', e => {
    const b = e.target.closest('button'); if (!b) return;
    let sel;
    if (b.dataset.rw) {
      const r = +b.dataset.rw;
      // والسبعة كلها مختارة: الضغط على مصحف يبدأ اختيارًا جديدًا به
      if (S.rw.size === RW.length) S.rw = new Set([r]); else if (S.rw.has(r) && S.rw.size > 1) S.rw.delete(r); else S.rw.add(r);
      sel = `[data-rw="${r}"]`;
    } else if ('all' in b.dataset) { S.rw = new Set(RW.map(r => r[0])); sel = '[data-rw]'; }
    else { S.kind = b.dataset.kind; sel = `[data-kind="${S.kind}"]`; }
    draw(); $('#flt').querySelector(sel).focus({preventScroll: true});
  });
  $('#flt').addEventListener('change', e => { if (e.target.id === 'topic') { S.topic = e.target.value; draw(); $('#topic').focus({preventScroll: true}); } });

  const J = u => fetch(u).then(r => { if (!r.ok) throw new Error(r.status); return r.json(); });
  Promise.all([J('data/dabt_masahif.json'), J('data/meta.json'), J('data/dabt_hasanin.json').catch(() => null)]).then(([d, m, h]) => {
    D = d; SURAH = m.surahs.map(s => s.name.replace(/[\u0640\u064b-\u065f\u0670\u06d6-\u06ed]/g, '').replace(/^ال عمران$/, 'آل عمران'));
    if (h) HS = {book: h.book, author: h.author, by: Object.fromEntries(h.items.map(x => [x.name, x]))};
    $('#flt').hidden = false; draw();
    const id = decodeURIComponent(location.hash.slice(1)), el = id && document.getElementById(id);
    if (el) document.fonts.ready.then(() => { el.scrollIntoView(); });
  }).catch(() => { $('#out').innerHTML = '<p class="muted">تعذّر التحميل. أعد فتح الصفحة.</p>'; });
})();
