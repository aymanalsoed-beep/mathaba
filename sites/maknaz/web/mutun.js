// مكتبة المتون: #m فهرس المتون، #m/<id> المتن بأبوابه وأبياته، وتحت كل بيت شروحه، و#m/<id>/<n> بيت بعينه.
// البيانات من data/mutun/ (يولّدها scripts/build_site.py).
const Mutun = (() => {
  const SCI = {tajwid: 'متون التجويد', qiraat: 'متون القراءات'};
  const KIND = {sharh: 'شرح', hashiya: 'حاشية'};
  const load = k => { try { return JSON.parse(localStorage.getItem(k) || '{}') || {}; } catch { return {}; } };
  // الشروح الظاهرة لكل متن، وطريقة العرض، وشروح المقارنة، والشرح الواحد
  const st = {shown: load('mutun.shown'), cmp: load('mutun.cmp'), one: load('mutun.one'), view: localStorage.getItem('mutun.view') || 'a'};
  const who = s => s.author ? `${esc(s.author)}${s.death ? ` (ت ${ar(s.death)}هـ)` : ''}` : '';
  const para = t => esc(t).split('\n').map(l => `<p>${l}</p>`).join('');

  const SCI_ORDER = ['qiraat', 'tajwid'];
  const plural = (n, one, many) => `${ar(n)} ${n === 1 ? one : many}`;

  async function renderIndex() {
    const idx = await getJSON('data/mutun/index.json') || [];
    document.title = 'المتون — مكنز';
    const scis = SCI_ORDER.filter(sci => idx.some(m => m.science === sci));
    let h = `<div class="mt-wrap"><header class="mt-hero"><h1 class="mt-h">المتون وشروحها</h1>
      <p class="muted">كل بيت مربوط بشروحه وحواشيه. النصوص بحروفها من مصادرها.</p>
      <p class="mt-hz-p"><a class="btn" href="../تعاهد/#متون">احفظ المتن في تعاهد</a> <span class="muted">خطة يومية للحفظ والربط والمراجعة، ومتابعتها.</span></p></header>
      <nav class="mt-jump">${scis.map(sci => `<a href="#m" data-j="${sci}">${SCI[sci]} <small>${ar(idx.filter(m => m.science === sci).length)}</small></a>`).join('')}</nav>`;
    for (const sci of scis) {
      const ms = idx.filter(m => m.science === sci);
      h += `<section class="mt-grp" id="mt-${sci}"><h2 class="mt-sci">${SCI[sci]}<small>${plural(ms.length, 'متن', 'متون')}</small></h2><div class="mt-cards">`;
      for (const m of ms) {
        const withText = m.shuruh.filter(s => s.segs).length, cat = m.shuruh.length - withText;
        h += `<article class="mt-ent"><a class="mt-ent-a" href="#m/${m.id}"><b>${esc(m.title)}</b><span class="muted">${who(m)}</span></a>
          <div class="mt-stats"><span><b>${ar(m.verses)}</b> بيتًا</span>${withText ? `<span><b>${ar(withText)}</b> ${withText > 1 ? 'شروح' : 'شرح'} بنصها</span>` : ''}${cat ? `<span><b>${ar(cat)}</b> في الفهرس</span>` : ''}</div>
          <div class="mt-acts"><a class="btn" href="#m/${m.id}">اقرأ المتن</a><a class="btn o" href="../تعاهد/#متون/mk${m.id}">احفظه في تعاهد</a></div></article>`;
      }
      h += '</div></section>';
    }
    $('#mutun').innerHTML = h + '</div>';
    $('#mutun').querySelectorAll('[data-j]').forEach(a => a.onclick = e => { e.preventDefault(); document.getElementById(`mt-${a.dataset.j}`)?.scrollIntoView({behavior: 'smooth', block: 'start'}); });
  }

  // صفحة المتن: بلا بيت محدد تعرض الأبواب قوالب؛ واختيار باب (أو بيت) يعرض أبيات ذلك الباب وحده مبتدئًا بأول بيت منه.
  async function renderMatn(id, at) {
    const [idx, d] = await Promise.all([getJSON('data/mutun/index.json'), getJSON(`data/mutun/${id}.json`)]);
    const m = idx?.find(x => x.id === id);
    if (!m || !d) { $('#mutun').innerHTML = '<div class="loading">لم يوجد المتن.</div>'; return; }
    document.title = `${m.short} — مكنز`;
    const src = Object.fromEntries(m.shuruh.map(s => [s.id, s]));
    const withText = m.shuruh.filter(s => s.segs > (s.on || 0));  // والحاشية على شرح تظهر تحته
    const shown = new Set(st.shown[id] || withText.map(s => s.id));
    const secs = d.sections.filter(s => !s.p);
    const nIn = s => d.verses.filter(v => v.n >= s.f && v.n <= s.to).length;
    const si = at ? secs.findIndex(s => at >= s.f && at <= s.to) : -1;
    const sec = secs[si];
    if (d.split && sec) d.segs = await getJSON(`data/mutun/${id}/${sec.f}.json`) || [];  // شروح الباب وحده
    const kids = {};
    for (const g of d.segs) if (g.par) (kids[g.par] ||= []).push(g);
    bodyOf = g => {  // نص الشرح وفيه أرقام حواشيه في مواضعها، ثم الحواشي مطويةً كل محشٍّ على حدة
      const ks = kids[g.id] || [], at = [];
      if (!ks.length) return para(g.x);
      ks.forEach((k, i) => { const l = k.l?.startsWith('= ') ? k.l.slice(2) : '', p = l ? g.x.indexOf(l) : -1; if (p >= 0) at.push([p + l.length, i]); });
      let t = '', from = 0;
      for (const [p, i] of at.sort((x, y) => x[0] - y[0] || x[1] - y[1])) { t += g.x.slice(from, p) + `\u0001${i}\u0002`; from = p; }
      t = para(t + g.x.slice(from)).replace(/\u0001(\d+)\u0002/g, (_, i) => `<button class="mt-fn" data-fn="${ks[i].id}" aria-label="الحاشية ${ar(+i + 1)}">${ar(+i + 1)}</button>`);
      const by = {};
      ks.forEach((k, i) => (by[k.src] ||= []).push([k, i]));
      return t + Object.entries(by).map(([s, xs]) => `<details class="mt-hash"><summary><b>${esc(src[s]?.short || '')}</b> (${ar(xs.length)})</summary>${
        src[s]?.author ? `<div class="muted">${who(src[s])}، «${esc(src[s].title)}»</div>` : ''}${xs.map(([k, i]) =>
        `<div class="mt-note" data-note="${k.id}"><span class="mt-note-i">${ar(i + 1)}</span>${k.l ? `<b class="mt-note-l">${esc(lafzTail(k.l))}:</b>` : ''}${para(k.x)}<div class="mt-pg">${pgTxt(k.pg)}</div></div>`).join('')}</details>`).join('');
    };

    let h = `<div class="mt-wrap"><div class="crumb"><a href="#m">المتون</a><span>·</span><span>${SCI[m.science] || ''}</span>${sec ? `<span>·</span><a href="#m/${id}">${esc(m.short)}</a>` : ''}</div>`;
    if (!sec) {
      h += `<h1 class="mt-h">${esc(m.title)}</h1><div class="muted">${who(m)}${m.notes ? ` — ${esc(m.notes)}` : ''}</div>
        <p><a class="btn" href="../تعاهد/#متون/mk${m.id}">احفظ هذا المتن في تعاهد</a></p>`;
      const cat = m.shuruh.filter(s => !s.segs);
      if (cat.length) h += `<details class="mt-cat"><summary>شروح وحواش في الفهرس لم يُدخل نصها (${ar(cat.length)})</summary><ul>${cat.map(s =>
        `<li><b>${esc(s.title)}</b>${s.author ? ' — ' + who(s) : ''} <span class="tag">${KIND[s.kind] || ''}${s.parent && src[s.parent] ? ' على ' + esc(src[s.parent].short) : ''}</span>${s.url ? ` <a href="${esc(s.url)}" target="_blank" rel="noopener">المصوّرة</a>` : ''}${s.notes ? `<div class="muted">${esc(s.notes)}</div>` : ''}</li>`).join('')}</ul></details>`;
    }
    if (secs.length && !sec) {  // الأبواب قوالب
      h += `<h2 class="mt-sci">الأبواب<small>${plural(secs.length, 'بابًا', 'بابًا')}</small></h2><div class="mt-abwab">${secs.map((s, i) => {
        const n = nIn(s);
        return `<a class="mt-bab" href="#m/${id}/${s.f}"><span class="mt-bab-i">${ar(i + 1)}</span><b>${esc(s.t)}</b><span class="muted">${s.f === s.to ? `البيت ${ar(s.f)}` : `الأبيات ${ar(s.f)}–${ar(s.to)}`}${n && n !== s.to - s.f + 1 ? ` · ${ar(n)} مدخلة` : ''}</span></a>`;
      }).join('')}</div></div>`;
      $('#mutun').innerHTML = h;
      return;
    }
    const nav = () => sec ? `<nav class="mt-pn">${si > 0 ? `<a class="btn o" href="#m/${id}/${secs[si - 1].f}">→ ${esc(secs[si - 1].t)}</a>` : '<span></span>'}<a class="btn o" href="#m/${id}">كل الأبواب</a>${secs[si + 1] ? `<a class="btn o" href="#m/${id}/${secs[si + 1].f}">${esc(secs[si + 1].t)} ←</a>` : '<span></span>'}</nav>` : '';
    if (sec) h += `<h1 class="mt-h mt-h-bab">${esc(sec.t)}</h1><div class="muted">${esc(m.title)} · ${sec.f === sec.to ? `البيت ${ar(sec.f)}` : `الأبيات ${ar(sec.f)}–${ar(sec.to)}`}</div>
      <p><button class="btn o" data-malaf>صدّر الأبيات وشروحها ملف PDF</button></p>`;
    if (!withText.length) {  // متن بلا شروح منصوصة: الأبيات وحدها
      h += '<div class="mt-verses">' + versesOf(d, sec, secs, at, id).map(x => x.h).join('') + '</div>';
      $('#mutun').innerHTML = h + nav() + '</div>';
      malafBtn(m, d, sec, at, withText);
      return afterRender(at, sec);
    }
    // الشروح مرتبة بوفاة مؤلفيها، الأقدم فالأقدم
    const byDeath = [...withText].sort((x, y) => (x.death ?? 1e4) - (y.death ?? 1e4) || x.id - y.id);
    const view = VIEWS.some(v => v.k === st.view) ? st.view : 'a';
    const cmp = (st.cmp[id] || byDeath.slice(0, 2).map(s => s.id)).filter(x => src[x]);
    const one = src[st.one[id]] ? st.one[id] : byDeath[0].id;
    const vis = view === 'c' ? new Set(cmp) : view === 'd' ? new Set([one]) : shown;
    const order = byDeath.filter(s => vis.has(s.id));

    h += `<div class="mt-views" role="tablist" aria-label="طريقة عرض الشروح">${VIEWS.map(v =>
      `<button role="tab" aria-selected="${v.k === view}" data-view="${v.k}" title="${v.d}">${v.t}</button>`).join('')}</div>`;
    if ('abe'.includes(view)) h += `<div class="mt-shs"><span>الشروح الظاهرة:</span>${byDeath.map(s =>
      `<label class="chip"><input type="checkbox" data-s="${s.id}"${shown.has(s.id) ? ' checked' : ''}> ${esc(s.short)}</label>`).join('')}</div>`;
    if (view === 'c') h += `<div class="mt-cmp-bar"><span>قارن بين:</span>${byDeath.map(s =>
      `<label class="chip"><input type="checkbox" data-c="${s.id}"${cmp.includes(s.id) ? ' checked' : ''}> ${esc(s.short)} <small>${s.death ? `ت ${ar(s.death)}` : ''}</small></label>`).join('')}
      <span class="mt-cmp-q"><button class="btn o" data-cq="2">أول شرحين</button><button class="btn o" data-cq="3">ثلاثة</button><button class="btn o" data-cq="all">الكل</button></span></div>`;
    if (view === 'd') h += `<div class="mt-one-bar"><label>اقرأ الباب بشرح: <select data-one>${byDeath.map(s =>
      `<option value="${s.id}"${s.id === one ? ' selected' : ''}>${esc(s.short)}${s.death ? ` (ت ${ar(s.death)}هـ)` : ''}</option>`).join('')}</select></label></div>`;

    // الأبيات كتلًا: لا تنقطع الكتلة وسط مقطع شرح يعم أكثر من بيت
    const isHead = g => g.l === 'عنوان الباب';
    const segs = d.segs.filter(g => !g.par && vis.has(g.src));
    const heads = {};
    for (const g of segs) if (isHead(g)) (heads[g.f] ||= []).push(g);
    const rank = Object.fromEntries(order.map((s, i) => [s.id, i]));
    const groupBySrc = gs => order.map(s => [s, gs.filter(g => g.src === s.id)]).filter(([, x]) => x.length);
    const vrows = versesOf(d, sec, secs, at, id);
    const blocks = [];
    let cur = null;
    for (const r of vrows) {
      if (r.gap || r.head) { blocks.push(r); cur = null; continue; }
      if (!cur) blocks.push(cur = {vs: []});
      cur.vs.push(r);
      if (!segs.some(g => !isHead(g) && g.f <= r.n && g.t > r.n)) cur = null;
    }
    let bi = 0;
    if (view === 'e') mathabaJami.clear();
    const body = blocks.map(b => {
      if (!b.vs) return b.h + (b.head && heads[b.n] ? headHTML(groupBySrc(heads[b.n]), src) : '');
      const ns = b.vs.map(r => r.n), lo = ns[0], hi = ns[ns.length - 1];
      const pre = heads[lo] && !b.vs[0].secHead ? headHTML(groupBySrc(heads[lo]), src) : '';
      const gs = segs.filter(g => !isHead(g) && g.t >= lo && g.t <= hi).sort((x, y) => rank[x.src] - rank[y.src] || x.f - y.f);
      const per = groupBySrc(gs), verses = b.vs.map(r => r.h).join(''), k = bi++;
      const label = (g) => (g.f !== lo || g.t !== hi) ? `<div class="mt-onb">${g.f === g.t ? `على البيت ${ar(g.f)}` : `على الأبيات ${ar(g.f)}–${ar(g.t)}`}</div>` : '';
      const txt = list => list.map(g => label(g) + bodyOf(g) + `<div class="mt-pg">${pgTxt(g.pg)}</div>`).join('');
      if (view === 'e') return pre + mathabaJami.block({open: ns.includes(at || sec?.f),
        verses: b.vs.map(r => ({n: r.n, s: r.v.s, a: r.v.a, href: `#m/${id}/${r.n}`, on: at === r.n && at !== sec?.f})),
        items: per.map(([s, x]) => ({id: s.id, short: s.short, who: who(s), html: () => txt(x), segs: x.map(g => ({f: g.f, t: g.t, x: g.x, pg: pgTxt(g.pg)}))}))});
      if (view === 'a') return pre + `<div class="mt-blk mt-va"><div class="mt-vv">${verses}</div><aside class="mt-list" aria-label="شروح ${lo === hi ? 'البيت' : 'الأبيات'}">${
          per.length ? per.map(([s]) => `<button data-blk="${k}" data-s="${s.id}"><b>${esc(s.short)}</b><small>${s.death ? `ت ${ar(s.death)}هـ` : ''}</small></button>`).join('') : '<span class="muted">لا شرح هنا</span>'}</aside></div>
        <div class="mt-open" id="mo${k}">${per.map(([s, x]) => `<section class="mt-col" data-s="${s.id}" hidden><h4>${esc(s.short)} <small>${who(s)}</small></h4>${txt(x)}</section>`).join('')}</div>`;
      if (view === 'b') return pre + `<div class="mt-blk">${verses}</div>${per.length ? `<ol class="mt-tl">${per.map(([s, x]) =>
          `<li><details${at && ns.includes(at) && at !== sec?.f && per.length === 1 ? ' open' : ''}><summary><span class="mt-yr">${s.death ? `ت ${ar(s.death)}هـ` : '—'}</span><b>${esc(s.short)}</b><span class="mt-pv">${esc(first(x[0].x))}</span></summary>${txt(x)}</details></li>`).join('')}</ol>` : ''}`;
      if (view === 'c') return pre + `<div class="mt-blk">${verses}</div>${per.length ? `<div class="mt-cols" style="--n:${Math.min(per.length, 3)}">${per.map(([s, x]) =>
          `<section class="mt-col"><h4>${esc(s.short)} <small>${s.death ? `ت ${ar(s.death)}هـ` : ''}</small></h4>${txt(x)}</section>`).join('')}</div>` : ''}`;
      return pre + `<div class="mt-blk">${verses}</div>${per.length ? `<div class="mt-read">${txt(per[0][1])}</div>` : ''}`;  // د: شرح واحد متصل
    }).join('');
    h += `<div class="mt-verses mt-view-${view}">${body}</div>`;
    $('#mutun').innerHTML = h + nav() + '</div>';
    malafBtn(m, d, sec, at, order.length ? order : byDeath.slice(0, 1), byDeath);
    if (view === 'e') mathabaJami.bind($('#mutun'));
    const re = () => renderMatn(id, at);
    $('#mutun').querySelectorAll('[data-view]').forEach(bt => bt.onclick = () => { st.view = bt.dataset.view; localStorage.setItem('mutun.view', st.view); re(); });
    $('#mutun').querySelectorAll('.mt-shs input').forEach(c => c.onchange = () => {
      st.shown[id] = [...$('#mutun').querySelectorAll('.mt-shs input:checked')].map(x => +x.dataset.s);
      save('mutun.shown', st.shown); re();
    });
    $('#mutun').querySelectorAll('[data-c]').forEach(c => c.onchange = () => {
      st.cmp[id] = [...$('#mutun').querySelectorAll('[data-c]:checked')].map(x => +x.dataset.c);
      save('mutun.cmp', st.cmp); re();
    });
    $('#mutun').querySelectorAll('[data-cq]').forEach(bt => bt.onclick = () => {
      const q = bt.dataset.cq;
      st.cmp[id] = (q === 'all' ? byDeath : byDeath.slice(0, +q)).map(s => s.id);
      save('mutun.cmp', st.cmp); re();
    });
    const sel = $('#mutun').querySelector('[data-one]');
    if (sel) sel.onchange = () => { st.one[id] = +sel.value; save('mutun.one', st.one); re(); };
    $('#mutun').querySelectorAll('.mt-fn').forEach(bt => bt.onclick = () => {  // رقم الحاشية يفتحها
      const n = $('#mutun').querySelector(`[data-note="${bt.dataset.fn}"]`);
      n.closest('details').open = true;
      $('#mutun').querySelectorAll('.mt-note.on').forEach(x => x.classList.remove('on'));
      n.classList.add('on'); n.scrollIntoView({block: 'center'});
    });
    $('#mutun').querySelectorAll('.mt-list button').forEach(bt => bt.onclick = () => {  // أ: كل اسم يفتح شرحه أو يطويه، وما فُتح منها يتجاور للمقارنة
      const box = document.getElementById(`mo${bt.dataset.blk}`), col = box.querySelector(`.mt-col[data-s="${bt.dataset.s}"]`);
      col.hidden = !col.hidden; bt.classList.toggle('on', !col.hidden);
      box.style.setProperty('--n', Math.min(3, box.querySelectorAll('.mt-col:not([hidden])').length) || 1);
    });
    afterRender(at, sec);
  }

  // ملف PDF لأبيات يختار القارئ أولها وآخرها، ومعها ما يختاره من شروحها كاملًا (public/malaf/malaf.js)
  function malafBtn(m, d, sec, at, shown, all = shown) {
    const bt = $('#mutun').querySelector('[data-malaf]');
    if (!bt) return;
    if (!window.mathabaMalaf) return void (bt.hidden = true);
    const secs = d.sections.filter(s => !s.p), src = Object.fromEntries(m.shuruh.map(s => [s.id, s]));
    const one = at && at !== sec.f;  // فتح بيتًا بعينه: الملف له وحده
    const notes = m.shuruh.filter(s => s.on && all.some(x => x.id === s.id || x.id === s.parent));
    bt.onclick = () => {
      // المختار ابتداءً ما فتحه القارئ أو قارن به أو يقرأ به، وإلا فأول شرح وحده، لأن شروح الباب كلها مئات الصفحات
      const ids = [...$('#mutun').querySelectorAll('.mt-open .mt-col:not([hidden])')].map(x => +x.dataset.s);
      const on = 'cd'.includes(st.view) ? shown : ids.length ? all.filter(s => ids.includes(s.id)) : shown.slice(0, 1);
      window.mathabaMalaf({
      title: m.short, src: [], parts: [],
      pick: {from: one ? at : sec.f, to: one ? at : sec.to, min: 1, max: Math.max(...d.verses.map(v => v.n)), unit: 'الأبيات', label: 'الشروح',
        items: [...all.map(s => ({id: s.id, name: s.short, note: s.death ? `ت ${ar(s.death)}هـ` : '', on: on.includes(s)})),
          ...(notes.length ? [{id: 'fn', name: 'الحواشي على الشروح المختارة', on: false}] : [])]},
      build: async pk => {
        const ids = pk.items.filter(x => x.on && x.id !== 'fn').map(x => x.id), fn = pk.items.some(x => x.on && x.id === 'fn');
        const hit = secs.filter(s => s.f <= pk.to && s.to >= pk.from);
        const segs = d.split ? (await Promise.all(hit.map(s => getJSON(`data/mutun/${m.id}/${s.f}.json`)))).flatMap(x => x || []) : d.segs;
        const main = segs.filter(g => !g.par && g.l !== 'عنوان الباب' && ids.includes(g.src) && g.f <= pk.to && g.t >= pk.from);
        const rank = Object.fromEntries(ids.map((s, i) => [s, i])), vs = d.verses.filter(v => v.n >= pk.from && v.n <= pk.to), used = new Set();
        const secAt = Object.fromEntries(d.sections.map(s => [s.f, s]));
        const note = g => fn ? segs.filter(k => k.par === g.id).map((k, i) => { used.add(k.src);
          return `<p class="muted">(${ar(i + 1)}) ${k.l ? `<b>${esc(lafzTail(k.l))}:</b> ` : ''}${esc(k.x)} — ${esc(src[k.src]?.short || '')}${k.pg ? `، ${pgTxt(k.pg)}` : ''}</p>`; }).join('') : '';
        let html = '', blk = [];
        const flush = () => {
          if (!blk.length) return;
          const lo = blk[0].n, hi = blk[blk.length - 1].n;
          html += `<div data-vv>${blk.map(v => `<div class="mt-b"><span>${ar(v.n)}. ${esc(v.s)}</span><span>${esc(v.a)}</span></div>`).join('')}</div>`;
          let was = 0;
          for (const g of main.filter(g => g.t >= lo && g.t <= hi || (g.t > hi && hi === pk.to && g.f <= hi)).sort((x, y) => rank[x.src] - rank[y.src] || x.f - y.f)) {
            used.add(g.src);
            const s = src[g.src], more = g.f !== lo || g.t !== hi ? `<small>${g.f === g.t ? `على البيت ${ar(g.f)}` : `على الأبيات ${ar(g.f)}–${ar(g.t)}`}</small>` : '';
            if (g.src !== was || more) html += `<h4>${esc(s.short)} ${more}</h4>`;
            was = g.src;
            html += para(g.x) + (g.pg ? `<p class="muted">${esc(s.short)}، ${pgTxt(g.pg)}</p>` : '') + note(g);
          }
          blk = [];
        };
        for (const v of vs) {
          if (secAt[v.n] && (v.n !== pk.from || hit.length > 1)) { flush(); html += `<h3>${esc(secAt[v.n].t)}</h3>`; }
          blk.push(v);
          if (!main.some(g => g.f <= v.n && g.t > v.n)) flush();  // لا تنقطع الأبيات وسط مقطع يعمّها
        }
        flush();
        const rng = pk.from === pk.to ? `البيت ${ar(pk.from)}` : `الأبيات ${ar(pk.from)}–${ar(pk.to)}`;
        const line = s => `${esc(s.title)}${s.author ? `، ${s.author}${s.death ? ` (ت ${ar(s.death)}هـ)` : ''}` : ''}`;
        return {title: hit.length === 1 ? hit[0].t : m.title, sub: `${m.title}، ${m.author || ''}${m.death ? ` (ت ${ar(m.death)}هـ)` : ''}. ${rng}`, file: `${m.short} ${rng}`,
          url: `${location.origin}/مكنز/#m/${m.id}/${pk.from}`, parts: [{html}],
          src: [`المتن: ${line(m)}`, ...m.shuruh.filter(s => used.has(s.id)).map(line)]};
      }});
    };
  }

  const VIEWS = [
    {k: 'a', t: 'قائمة بجانب البيت', d: 'بجانب كل بيت أسماء شروحه، واضغط اسمًا لتقرأ شرحه، وافتح أكثر من شرح لتتجاور'},
    {k: 'b', t: 'خط زمني', d: 'تحت كل بيت شروحه على خط الزمن، الأقدم وفاة فالأقدم'},
    {k: 'c', t: 'قارن بين الشروح', d: 'اختر شرحين أو ثلاثة أو الكل لتتجاور تحت كل بيت'},
    {k: 'd', t: 'اقرأ بشرح واحد', d: 'الباب متصلًا بشرح واحد تختاره'},
    ...(window.mathabaJami ? [{k: 'e', t: 'الجامع', d: 'كلام الشراح كلهم على البيت في موضع واحد، مرتبًا على مطالبه، واضغط لفظًا من البيت لتقرأ ما قالوه فيه'}] : []),
  ];
  const save = (k, v) => localStorage.setItem(k, JSON.stringify(v));
  const first = t => { const l = t.split('\n')[0]; return l.length > 90 ? l.slice(0, 90) + '…' : l; };
  // الصفحة: «45» أو «1/283» أو «1/220-1/221» → ص٤٥، ج١ ص٢٨٣، ج١ ص٢٢٠–٢٢١
  function pgTxt(pg) {
    if (!pg) return '';
    if (/^حاشية /.test(pg)) return pg.replace(/^حاشية (\S+) (\d+)$/, (_, v, n) => `حاشية ${ar(n)}، ${v}`);
    const [a, b] = String(pg).split('-').map(x => x.split('/'));
    const one = p => p.length > 1 ? `ج${ar(p[0])} ص${ar(p[1])}` : `ص${ar(p[0])}`;
    if (!b) return one(a);
    return a.length > 1 && b.length > 1 && a[0] === b[0] ? `${one(a)}–${ar(b[1])}` : `${one(a)}–${b.length > 1 ? one(b) : ar(b[0])}`;
  }
  let bodyOf = g => para(g.x);
  // الموضع المحشّى عليه: آخر كلماته تكفي للدلالة عليه
  const lafzTail = l => { const w = l.replace(/^[=~] /, '').replace(/[\s.،:؛]+$/, '').split(/\s+/); return w.length > 5 ? '…' + w.slice(-4).join(' ') : w.join(' '); };
  function headHTML(per, src) {  // كلام الشراح على عنوان الباب، مطويًّا
    return `<details class="mt-headsh"><summary>كلام الشراح على عنوان الباب (${ar(per.length)})</summary>${per.map(([s, x]) =>
      `<section><h4>${esc(s.short)} <small>${who(s)}</small></h4>${x.map(g => bodyOf(g) + `<div class="mt-pg">${pgTxt(g.pg)}</div>`).join('')}</section>`).join('')}</details>`;
  }
  // أبيات الباب (أو المتن) صفوفًا: عنوان باب فرعي، أو فجوة، أو بيت
  function versesOf(d, sec, secs, at, id) {
    const rows = [], secAt = Object.fromEntries(d.sections.map(s => [s.f, s]));
    let prev = 0;
    for (const v of d.verses) {
      if (sec && (v.n < sec.f || v.n > sec.to)) continue;
      if (secAt[v.n] && (!sec || v.n !== sec.f)) rows.push({head: true, n: v.n, h: `<h3 class="mt-sec">${esc(secAt[v.n].t)}</h3>`});
      else if (!secs.length && prev && v.n !== prev + 1) rows.push({gap: true, h: '<div class="mt-gap">…</div>'});
      prev = v.n;
      rows.push({n: v.n, v, secHead: !!(secAt[v.n] && (!sec || v.n !== sec.f)), h: `<div class="mt-v${at === v.n && at !== sec?.f ? ' on' : ''}" id="mv${v.n}"><a class="mt-n" href="#m/${id}/${v.n}">${ar(v.n)}</a><div class="mt-b"><span>${esc(v.s)}</span><span>${esc(v.a)}</span></div></div>`});
    }
    return rows;
  }
  function afterRender(at, sec) {
    if (at && (!sec || at !== sec.f)) document.getElementById(`mv${at}`)?.scrollIntoView({block: 'start'});
    else scrollTo(0, 0);  // أول الباب: أعلى الصفحة
  }

  async function render(path) {  // path: '' أو '<id>' أو '<id>/<n>'، والمعرّف قد يكون اسم المتن المختصر (من البحث الموحد في مثابة)
    const [p0, p1] = path.split('/').filter(Boolean);
    let id = Number(p0);
    if (p0 && !id) { const idx = await getJSON('data/mutun/index.json') || []; id = idx.find(m => m.short === p0 || m.title === p0)?.id; }
    return id ? renderMatn(id, Number(p1) || undefined) : renderIndex();
  }
  return {render};
})();
