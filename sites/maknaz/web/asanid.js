// شجرة أسانيد القراء (#isnad و#isnad/<القارئ>[/<عقدة>]) من «النشر» لابن الجزري.
// البيانات مشتركة مع أعلام: /data/isnad.json (من data/isnad/nashr.json في مستودع مثابة).
// في الأعلى السلسلة من النبي ﷺ إلى الراويين، وتحتها الطرق إلى الكتب؛ والضغط على اسم يفتح بطاقته ويضيء طريقه.
const Asanid = (() => {
  let D = null;
  const E = s => String(s ?? '').replace(/[&<>"']/g, c => '&#' + c.charCodeAt(0) + ';');
  const N = n => String(n).replace(/\d/g, d => '٠١٢٣٤٥٦٧٨٩'[d]);
  const load = async () => D || (D = await fetch('/data/isnad.json').then(r => r.json()).catch(() => null));
  const node = x => `<button class="is-nd ${x.cl || ''}" data-i="${E(x.i)}">${E(x.n)}${x.sb ? ` <small>${E(x.sb)}</small>` : ''}${x.d ? ` <small>ت ${N(x.d)}هـ</small>` : ''}${x.c ? ` <span class="is-c">${N(x.c)}</span>` : ''}</button>`;
  function render(arg) {
    const box = $('#isnad');
    return load().then(d => {
      if (!d) { box.innerHTML = '<p class="none">تعذّر تحميل الأسانيد.</p>'; return; }
      const [qid, focus] = (arg || '').split('/');
      const q = d.qurra.find(x => x.id === qid) || d.qurra[0];
      document.title = `أسانيد ${q.name} — مكنز`;
      const P = {}, par = {};
      q.up.forEach((r, j) => r.forEach(x => { P[x.i] = x; x.row = j; }));
      const mark = x => { let on = !!x.sh; (x.k || []).forEach(y => { par[y.i] = x.i; if (mark(y)) on = true; }); x.shp = on; return on; };
      q.tree.forEach(t => { Object.assign(t, P[t.i], t); mark(t); });
      const br = x => {
        P[x.i] = P[x.i] ? Object.assign(P[x.i], x) : x; x = P[x.i];
        const bk = x.b ? `<div class="is-bk">${x.b.map(b => `<span class="${/التيسير|الشاطبية/.test(b) ? 'sb' : ''}">${E(b)}</span>`).join('')}</div>` : '';
        const nt = x.nt && !x.cl ? `<p class="is-nt">${E(x.nt)}</p>` : '';
        const li = `<li class="${x.shp ? 'on' : 'off'}" data-li="${E(x.i)}">`;
        if (!x.k) return `${li}${node(x)}${bk}${nt}</li>`;
        return `${li}<details open><summary>${node(x)}</summary>${nt}${bk}<ul>${x.k.map(br).join('')}</ul></details></li>`;
      };
      const tabs = d.qurra.length > 1 ? `<nav class="lst-tabs">${d.qurra.map(x => `<a href="#isnad/${encodeURIComponent(x.id)}" class="${x === q ? 'on' : ''}">${E(x.name)}</a>`).join('')}</nav>` : '';
      const ro = q.tree.map(t => P[t.i]);
      box.innerHTML = `${tabs}<h2>أسانيد ${E(q.name)} من «النشر»</h2>
        <p class="muted">من «${E(d.source.title)}» لابن الجزري (${E(q.pages)})، وهي طرق «طيبة النشر»: «${E(q.total_q)}»${d.total ? `، وجملة طرقه عن العشرة ${N(d.total)} طريقًا` : ''}. مسودة لم يراجعها مختص بعد.</p>
        <div class="is-tot">${ro.map((r, j) => `<div style="flex:${r.c}" class="${j ? 'b' : ''}">${E(r.n)} ${N(r.c)} طريقًا</div>`).join('')}</div>
        <div class="is-mode" role="group" aria-label="العرض"><button id="isAll" aria-pressed="true">كل طرق الطيبة</button><button id="isSh" aria-pressed="false">ميّز طريق الشاطبية والتيسير</button></div>
        <h3>من النبي ﷺ إلى الراويين</h3><p class="muted">اضغط اسمًا لتضيء شيوخه إلى النبي ﷺ، وتجد في بطاقته من قرأ عليهم.</p>
        <div class="is-chain">${q.up.map((r, j) => (j ? '<div class="is-l"></div>' : '') + `<div class="is-row">${r.map(node).join('')}</div>`).join('')}</div>
        <h3>الطرق من الراويين إلى الكتب</h3><p class="muted">الرقم عدد الطرق كما نصّ عليه ابن الجزري، وتحت كل طريق الكتب التي أُخذ منها.</p>
        <div class="is-tree"><ul>${q.tree.map(br).join('')}</ul></div>
        <div id="isCard" class="is-card" hidden></div>`;
      const card = $('#isCard');
      const path = i => { const s = new Set(); while (i) { s.add(i); i = par[i]; } return s; };
      const up = q.up.flat(), anc = (i, s = new Set()) => { const x = up.find(y => y.i === i); if (x && !s.has(i)) { s.add(i); (x.on || []).forEach(o => anc(o, s)); } return s; };
      const names = l => l.map(o => `<button class="is-go" data-i="${E(o.i)}">${E(o.n)}</button>`).join('، ');
      const show = i => {
        const x = P[i]; if (!x) return;
        const ps = path(i);
        box.querySelectorAll('[data-li]').forEach(li => li.classList.toggle('pth', ps.has(li.dataset.li)));
        const top = anc([...ps].pop());  // شيوخ العقدة (أو شيوخ راويها) إلى النبي ﷺ
        box.querySelectorAll('.is-chain .is-nd').forEach(b => b.classList.toggle('anc', top.has(b.dataset.i)));
        const sh = up.filter(y => (x.on || []).includes(y.i)), st = up.filter(y => (y.on || []).includes(i));
        const link = x.s ? `<a href="../${encodeURI('أعلام/' + x.s)}/">ترجمته في أعلام ←</a>` : '';
        const nashr = x.p ? `<a href="https://shamela.ws/book/${d.source.shamela}/${x.p + 8}" rel="noopener">«النشر» ج١ ص${N(x.p)}</a>` : '';
        card.innerHTML = `<button class="x" aria-label="إغلاق">×</button><h4>${E(x.n)}${x.d ? ` <small>ت ${N(x.d)}هـ</small>` : ''}</h4>`
          + (x.f ? `<p class="muted">${E(x.f)}</p>` : '') + (x.q ? `<p class="is-q">«${E(x.q)}»${x.qp ? ` <a href="https://shamela.ws/book/${d.source.shamela}/${x.qp + 8}" rel="noopener">(ص${N(x.qp)})</a>` : ''}</p>` : '') + (x.nt ? `<p class="muted">${E(x.nt)}</p>` : '')
          + (sh.length ? `<p>قرأ على: ${names(sh)}</p>` : '') + (st.length ? `<p>قرأ عليه: ${names(st)}</p>` : '')
          + (x.c ? `<p class="muted">عدد طرقه في «النشر»: ${N(x.c)}</p>` : '') + `<p>${nashr}${nashr && link ? ' · ' : ''}${link}</p>`;
        card.hidden = false; card.querySelector('.x').onclick = () => { card.hidden = true; };
      };
      box.onclick = e => { const g = e.target.closest('.is-go'); if (g) { show(g.dataset.i); box.querySelector(`.is-nd[data-i="${CSS.escape(g.dataset.i)}"]`)?.scrollIntoView({ block: 'center', behavior: 'smooth' }); return; }
        const b = e.target.closest('.is-nd'); if (!b) return; if (b.parentElement.tagName === 'SUMMARY') e.preventDefault(); show(b.dataset.i); };
      const setM = sh => { box.classList.toggle('is-shm', sh); $('#isAll').setAttribute('aria-pressed', !sh); $('#isSh').setAttribute('aria-pressed', sh);
        box.querySelectorAll('.is-tree details').forEach(dt => { dt.open = !sh || dt.parentElement.classList.contains('on'); }); };
      $('#isAll').onclick = () => setM(false); $('#isSh').onclick = () => setM(true);
      if (focus && P[focus]) { show(focus); box.querySelector(`[data-i="${CSS.escape(focus)}"]`)?.scrollIntoView({ block: 'center' }); }
    });
  }
  return { render, load };
})();
