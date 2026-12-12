'use strict';
// مكنز: خطة حفظ المتون وإتقانها.
// يختار الطالب المتن ونطاق الأبيات والمقدار اليومي وأيام الحفظ ومقدار الربط والمراجعة، فيُولَّد جدول يومي بأرقام الأبيات،
// يُطبع (أو يُحفظ PDF من نافذة الطباعة) ويُصدَّر صورًا بهوية مكنز. الإعداد في المتصفح، ويُرسل رابطًا: #h/c<إعداد مرمّز>
// والدخول من قائمة المتون: #h/<المتن> (المعرّف المختصر أدناه، أو رقم المتن في data/mutun/index.json).
// تعتمد على app.js ($ وar وesc وgetJSON).

const Hifz = (() => {
  // المتون المعروفة وعدد أبياتها (يُعدَّل آخر بيت في النطاق إن اختلفت النسخ)؛ ويُضاف إليها ما في data/mutun/index.json
  const CAT = [
    {k: 'tuhfa', t: 'تحفة الأطفال والغلمان', a: 'سليمان الجمزوري', n: 61, sci: 'tajwid', re: /تحفة/},
    {k: 'jazariyya', t: 'المقدمة الجزرية', a: 'ابن الجزري', n: 107, sci: 'tajwid', re: /الجزرية|المقدمة فيما/},
    {k: 'shatibiyya', t: 'حرز الأماني ووجه التهاني (الشاطبية)', a: 'الشاطبي', n: 1173, sci: 'qiraat', re: /حرز|الشاطبية/},
    {k: 'durra', t: 'الدرة المضية', a: 'ابن الجزري', n: 240, sci: 'qiraat', re: /الدرة/},
    {k: 'tayyiba', t: 'طيبة النشر', a: 'ابن الجزري', n: 1014, sci: 'qiraat', re: /طيبة/},
  ];
  const SCI = {tajwid: 'متون التجويد', qiraat: 'متون القراءات'};
  const DAYS = ['الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'];
  const MODE = {hifz: {t: 'حفظ', nw: 'الحفظ الجديد', d: 'يحفظ كل يوم أبياتًا جديدة، ويربطها بما قبلها، ويراجع ما مضى.'},
    itqan: {t: 'إتقان', nw: 'التثبيت', d: 'لمن حفظ المتن: يثبّت كل يوم مقداره بالتكرار والتسميع، ويربطه بما قبله، ويراجع ما مضى.'}};
  const K = {cur: 'maknaz.hifz', done: 'maknaz.hifz.done'};
  const H = {cfg: null, idx: null, text: {}, plan: null, tx: null, note: ''};

  const today = () => { const d = new Date(); return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`; };
  const def = () => ({m: 'tuhfa', a: 1, b: 61, n: 3, days: [1, 1, 1, 1, 1, 0, 1], start: today(), mode: 'hifz',
    rk: 2, ru: 'd', rv: 10, fin: 0, off: 'rest', who: '', ct: '', cn: 100, pv: ''});
  const load = (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch (e) { return d; } };
  const save = (k, v) => localStorage.setItem(k, JSON.stringify(v));
  const enc = s => { let x = ''; for (const c of new TextEncoder().encode(s)) x += String.fromCharCode(c); return btoa(x).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, ''); };
  const dec = s => new TextDecoder().decode(Uint8Array.from(atob(s.replace(/-/g, '+').replace(/_/g, '/')), c => c.charCodeAt(0)));
  const clamp = (x, a, b) => Math.min(Math.max(a, Math.round(+x || 0)), b);

  // المتون: المعروفة، وما في مكتبة المتون بالموقع (فيربط بنص أبياتها وأبوابها)
  async function mutun() {
    if (H.idx) return H.idx;
    const idx = await getJSON('data/mutun/index.json') || [];
    const list = CAT.map(c => ({...c}));
    for (const m of idx) {
      const c = list.find(x => x.re && x.re.test(m.title));
      if (c) Object.assign(c, {id: m.id, n: Math.max(c.n, m.verses || 0)});
      else list.push({k: String(m.id), id: m.id, t: m.title, a: m.author || '', n: m.verses, sci: m.science});
    }
    list.push({k: 'custom', t: 'متن آخر', a: '', n: 0, sci: 'other'});
    return (H.idx = list);
  }
  const matn = c => H.idx.find(x => x.k === c.m) || H.idx[0];
  const total = c => c.m === 'custom' ? clamp(c.cn, 1, 5000) : matn(c).n;
  async function verses(m) {  // نص الأبيات وأبوابها إن كان المتن في مكتبة الموقع
    if (!m.id) return null;
    if (!(m.id in H.text)) {
      const d = await getJSON(`data/mutun/${m.id}.json`);
      H.text[m.id] = d && {v: Object.fromEntries((d.verses || []).map(x => [x.n, x])), sec: d.sections || []};
    }
    return H.text[m.id];
  }

  function fix(c) {
    c = {...def(), ...c};
    if (!H.idx.some(x => x.k === c.m)) c.m = 'tuhfa';
    const N = total(c);
    c.a = clamp(c.a, 1, N); c.b = clamp(c.b, c.a, N);
    c.n = clamp(c.n, 1, 200); c.rk = clamp(c.rk, 0, 500); c.rv = clamp(c.rv, 0, 2000); c.fin = clamp(c.fin, 0, 2000);
    if (!Array.isArray(c.days) || c.days.length !== 7) c.days = def().days;
    if (!c.days.some(Boolean)) c.days[0] = 1;
    if (!/^\d{4}-\d\d-\d\d$/.test(c.start)) c.start = today();
    if (!MODE[c.mode]) c.mode = 'hifz';
    if (!['d', 'v'].includes(c.ru)) c.ru = 'd';
    if (!['rest', 'review'].includes(c.off)) c.off = 'rest';
    c.pv = String(c.pv || '').slice(0, 300);
    return c;
  }

  // ——— المحفوظ السابق: نص مثل «١-٤٠، ٦٠-٧٥» يُحوَّل إلى مقاطع مرتبة مدمجة ———
  const latin = t => String(t || '').replace(/[٠-٩]/g, d => '٠١٢٣٤٥٦٧٨٩'.indexOf(d)).replace(/[۰-۹]/g, d => '۰۱۲۳۴۵۶۷۸۹'.indexOf(d));
  function ranges(t, N) {
    const out = [];
    for (const part of latin(t).split(/[,،؛;\s]+/)) {
      const m = part.match(/^(\d+)(?:[-–—إلى]+(\d+))?$/);
      if (!m) continue;
      let x = +m[1], y = +(m[2] || m[1]); if (x > y) [x, y] = [y, x];
      x = Math.max(1, x); y = Math.min(N, y);
      if (x <= y) out.push([x, y]);
    }
    return merge(out);
  }
  function merge(rs) {
    const o = [];
    for (const r of rs.filter(r => r && r[0] <= r[1]).map(r => [...r]).sort((p, q) => p[0] - q[0])) {
      const l = o[o.length - 1];
      if (l && r[0] <= l[1] + 1) l[1] = Math.max(l[1], r[1]); else o.push(r);
    }
    return o;
  }
  const minus = (rs, cut) => { if (!cut) return rs; const o = []; for (const [x, y] of rs) { if (y < cut[0] || x > cut[1]) o.push([x, y]); else { if (x < cut[0]) o.push([x, cut[0] - 1]); if (y > cut[1]) o.push([cut[1] + 1, y]); } } return o; };
  const inR = (rs, v) => rs.some(([x, y]) => v >= x && v <= y);
  const size = rs => rs.reduce((t, [x, y]) => t + y - x + 1, 0);
  // يأخذ من المقاطع rs مقدار amount بيتًا بدءًا من أول بيت >= from (ويعود إلى أولها إن جاوز آخرها)؛ يرجع [المقاطع المأخوذة، البيت التالي]
  function take(rs, from, amount) {
    if (!rs.length || !amount) return [null, from];
    let i = rs.findIndex(([, y]) => y >= from);
    if (i < 0) { i = 0; from = rs[0][0]; }
    let v = Math.max(from, rs[i][0]), left = amount;
    const got = [];
    while (left > 0 && i < rs.length) {
      const y = Math.min(rs[i][1], v + left - 1);
      got.push([v, y]); left -= y - v + 1;
      if (y < rs[i][1]) { v = y + 1; break; }
      i++; v = i < rs.length ? rs[i][0] : Infinity;
    }
    return [got, v];
  }

  // ——— توليد الخطة ———
  // الجديد: من حيث انتهى بالأمس بمقدار اليوم. الربط: ما قبل الجديد مباشرة مما حُفظ (آخر كذا يومًا أو كذا بيتًا)، ويشمل المحفوظ السابق المتصل به.
  // المراجعة: المحفوظ كله (السابق، ولو خارج نطاق الخطة، وما حُفظ في الخطة) عدا الربط وجديد اليوم، بمقدارها كل يوم، تدور عليه دورًا بعد دور.
  // الأيام المستثناة: راحة، أو مراجعة وحدها. وبعد الإتمام ختمة تثبيت للمحفوظ كله إن طُلبت.
  function build(c) {
    const rows = [], lessons = [], pv = ranges(c.pv, total(c));
    let mem = c.a - 1, rp = 1, fp = 1, d = new Date(c.start + 'T12:00:00'), guard = 0, lesson = 0;
    // المحفوظ إلى الآن: السابق مع ما حُفظ في الخطة
    const memo = () => merge([...pv, mem >= c.a ? [c.a, mem] : null]);
    const rev = (pool, amount) => { const [r, nx] = take(pool, rp, amount); rp = nx; return r; };
    while (guard++ < 4000) {
      while (mem < c.b && inR(pv, mem + 1)) mem++;  // ما حُفظ سابقًا داخل النطاق يُتخطّى
      const study = !!c.days[d.getDay()], date = new Date(d);
      d.setDate(d.getDate() + 1);
      if (mem < c.b) {
        if (!study) {
          if (c.off === 'review') { const r = rev(memo(), c.rv || c.n * 3); if (r) rows.push({date, rest: true, rev: r}); }
          continue;
        }
        const from = mem + 1;  // الجديد لا يدخل فيه محفوظ سابق: يقف قبله
        let to = from;
        while (to < c.b && to - from + 1 < c.n && !inR(pv, to + 1)) to++;
        const nw = [from, to], M = memo();
        let rb = null;
        if (c.rk) {  // الربط: يرجع من قبل الجديد ما دام محفوظًا متصلًا، بمقدار الربط
          const want = c.ru === 'v' ? c.rk : lessons.slice(-c.rk).reduce((t, l) => t + l[1] - l[0] + 1, 0) + Math.max(0, c.rk - lessons.length) * c.n;
          let x = from - 1, k2 = 0;
          while (x >= 1 && inR(M, x) && k2 < want) { x--; k2++; }
          if (k2) rb = [x + 1, from - 1];
        }
        const r = rev(minus(minus(M, rb), nw), c.rv);
        rows.push({date, lesson: ++lesson, nw, rb, rev: r});
        lessons.push(nw); mem = to;
        continue;
      }
      if (!c.fin) break;
      if (!study) continue;
      const all = merge([...pv, [c.a, c.b]]);
      if (fp > all[all.length - 1][1]) break;
      const [f, nx] = take(all, fp, c.fin);
      rows.push({date, fin: f}); fp = nx;
      if (nx === Infinity || nx <= f[0][0]) break;
    }
    const study = rows.filter(r => r.nw).length;
    return {rows, study, end: rows.length ? rows[rows.length - 1].date : null, cap: guard >= 4000, pv};
  }

  // ——— التاريخ ———
  const fmtH = new Intl.DateTimeFormat('ar-SA-u-ca-islamic-umalqura-nu-arab', {day: 'numeric', month: 'long'});
  const fmtHY = new Intl.DateTimeFormat('ar-SA-u-ca-islamic-umalqura-nu-arab', {day: 'numeric', month: 'long', year: 'numeric'});
  const fmtG = new Intl.DateTimeFormat('ar-u-nu-arab', {day: 'numeric', month: 'numeric'});
  const fmtGY = new Intl.DateTimeFormat('ar-u-nu-arab', {day: 'numeric', month: 'long', year: 'numeric'});
  const dayOf = d => DAYS[d.getDay()];
  const rng = r => !r || !r.length ? '—' : Array.isArray(r[0]) ? r.map(rng).join('، ') : r[0] === r[1] ? ar(r[0]) : `${ar(r[0])} – ${ar(r[1])}`;
  const cnt = r => r ? r[1] - r[0] + 1 : 0;
  const hash = s => { let h = 0; for (const ch of s) h = (h * 31 + ch.charCodeAt(0)) | 0; return (h >>> 0).toString(36); };
  const planKey = c => hash(JSON.stringify({...c, who: ''}));
  // العدد ومعدوده: ١ يوم، ٢ يومان، ٣–١٠ أيام، ١١+ يومًا
  const cn = (n, w) => n === 1 ? w[0] : n === 2 ? w[1] : `${ar(n)} ${n % 100 >= 3 && n % 100 <= 10 ? w[2] : w[3]}`;
  const YAWM = ['يوم واحد', 'يومان', 'أيام', 'يومًا'], BAYT = ['بيت واحد', 'بيتان', 'أبيات', 'بيتًا'];
  const title = c => c.m === 'custom' ? (c.ct || 'متن') : matn(c).t;

  // ——— الواجهة ———
  const seg = (name, opts, cur) => `<div class="tseg sm" data-f="${name}">${Object.entries(opts).map(([k, v]) =>
    `<button type="button" data-v="${k}" class="${String(cur) === k ? 'on' : ''}">${v}</button>`).join('')}</div>`;
  const num = (name, v, min, max, extra = '') => `<input class="hz-n" type="number" inputmode="numeric" data-f="${name}" value="${v}" min="${min}" max="${max}"${extra}>`;

  function formHTML(c) {
    const N = total(c), m = matn(c);
    const groups = {};
    for (const x of H.idx) (groups[x.sci] ||= []).push(x);
    const opts = Object.entries(groups).map(([s, xs]) => `<optgroup label="${SCI[s] || 'غيرها'}">${xs.map(x =>
      `<option value="${x.k}"${x.k === c.m ? ' selected' : ''}>${esc(x.t)}${x.n ? ` (${ar(x.n)} بيتًا)` : ''}</option>`).join('')}</optgroup>`).join('');
    return `<h1>خطة ${MODE[c.mode].t} المتن</h1>
    <div class="tcard"><h3><span class="n">١</span>المتن والغرض</h3>
      ${seg('mode', {hifz: 'أحفظه', itqan: 'أتقنه'}, c.mode)}
      <p class="muted hz-d">${MODE[c.mode].d}</p>
      <label class="hz-l">المتن<select data-f="m">${opts}</select></label>
      ${c.m === 'custom' ? `<label class="hz-l">اسم المتن<input data-f="ct" value="${esc(c.ct)}" placeholder="مثلًا: السلسبيل الشافي"></label>
        <label class="hz-l">عدد أبياته${num('cn', c.cn, 1, 5000)}</label>` : `<p class="muted">${esc(m.a)}${m.id ? ' · نص أبياته في مكتبة المتون' : ''}</p>`}
    </div>
    <div class="tcard"><h3><span class="n">٢</span>النطاق</h3>
      <div class="hz-row"><label>من البيت ${num('a', c.a, 1, N)}</label><label>إلى البيت ${num('b', c.b, 1, N)}</label></div>
      <div class="tpre"><button type="button" data-all>المتن كله (${ar(N)})</button></div>
      <label class="hz-l">المحفوظ السابق <span class="muted">(اختياري) أرقام الأبيات المحفوظة من قبل، مثل: ١-٤٠، ٦٠-٧٥</span>
        <input data-f="pv" value="${esc(c.pv)}" placeholder="لا شيء"></label>
      ${c.pv ? `<p class="muted hz-d">${(() => { const r = ranges(c.pv, N); return r.length ? `محفوظ: ${rng(r)} (${cn(size(r), BAYT)})، يدخل في المراجعة والربط، وما وقع منه في النطاق لا يُحفظ من جديد.` : 'لم تُفهم الأرقام.'; })()}</p>
        <div class="tpre"><button type="button" data-after>ابدأ الخطة بعد المحفوظ</button></div>` : ''}
    </div>
    <div class="tcard"><h3><span class="n">٣</span>المقدار اليومي والأيام</h3>
      <label class="hz-l">${MODE[c.mode].nw} كل يوم ${num('n', c.n, 1, 200)} <span class="muted">بيتًا</span></label>
      <div class="hz-days">${DAYS.map((d, i) => `<label class="chip${c.days[i] ? ' on' : ''}"><input type="checkbox" data-day="${i}"${c.days[i] ? ' checked' : ''}> ${d}</label>`).join('')}</div>
      <div class="tpre"><button type="button" data-days="1111111">كل الأيام</button><button type="button" data-days="1111101">إلا الجمعة</button><button type="button" data-days="1111100">إلا الجمعة والسبت</button></div>
      <label class="hz-l">الأيام المستثناة${seg('off', {rest: 'راحة', review: 'مراجعة فقط'}, c.off)}</label>
      <label class="hz-l">يبدأ يوم<input type="date" data-f="start" value="${c.start}"></label>
    </div>
    <div class="tcard"><h3><span class="n">٤</span>الربط</h3>
      <p class="muted">ربط القديم بالجديد: يقرأ قبل جديد اليوم ما حفظه قبله مباشرة، فيتصل المحفوظ.</p>
      <div class="hz-row"><label>آخر ${num('rk', c.rk, 0, 500)}</label>${seg('ru', {d: 'أيام', v: 'أبيات'}, c.ru)}</div>
    </div>
    <div class="tcard"><h3><span class="n">٥</span>المراجعة</h3>
      <p class="muted">على المحفوظ كله (السابق وما حُفظ في الخطة) عدا الربط، تدور عليه كل يوم بمقدارها حتى تستوفيه ثم تعود إلى أوله.</p>
      <label class="hz-l">كل يوم ${num('rv', c.rv, 0, 2000)} <span class="muted">بيتًا (٠ = بلا مراجعة)</span></label>
      <label class="hz-l">ختمة تثبيت بعد الإتمام ${num('fin', c.fin, 0, 2000)} <span class="muted">بيتًا كل يوم (٠ = بلا ختمة)</span></label>
    </div>
    <div class="tcard"><h3><span class="n">٦</span>للطباعة</h3>
      <label class="hz-l">اسم الطالب<input data-f="who" value="${esc(c.who)}" placeholder="اختياري"></label>
    </div>`;
  }

  function summary(c, p) {
    const days = c.days.map((x, i) => x ? null : DAYS[i]).filter(Boolean);
    const pv = p.pv || [];
    return (pv.length ? `المحفوظ السابق: ${rng(pv)} · ` : '') + `${MODE[c.mode].nw}: ${rng([c.a, c.b])}، ${cn(c.n, BAYT)} كل يوم` +
      ` · ${days.length ? 'إلا ' + days.join(' و') : 'كل الأيام'}` +
      (c.rk ? ` · الربط: ${c.ru === 'd' ? 'ما حُفظ في آخر ' + cn(c.rk, YAWM).replace('يومان', 'يومين').replace('يوم واحد', 'يوم') : 'آخر ' + cn(c.rk, BAYT).replace('بيتان', 'بيتين')}` : ' · بلا ربط') +
      (c.rv ? ` · المراجعة: ${cn(c.rv, BAYT)} كل يوم` : ' · بلا مراجعة') +
      (c.fin ? ` · ختمة تثبيت: ${cn(c.fin, BAYT)} كل يوم` : '') +
      (p.end ? ` · من ${fmtHY.format(new Date(c.start + 'T12:00:00'))} إلى ${fmtHY.format(p.end)} (${cn(p.study, YAWM)} ${c.mode === 'hifz' ? 'للحفظ' : 'للتثبيت'})` : '');
  }

  function sheetHTML(c, p, tx, done) {
    const secAt = tx ? Object.fromEntries(tx.sec.map(s => [s.f, s.t])) : {};
    const secIn = r => { if (!r) return ''; const t = []; for (const [x, y] of Array.isArray(r[0]) ? r : [r]) for (let i = x; i <= y; i++) if (secAt[i]) t.push(secAt[i]); return t.length ? `<div class="hz-sec">${t.map(esc).join(' · ')}</div>` : ''; };
    const first = r => tx && r && tx.v[r[0]] ? `<div class="hz-v">${esc(tx.v[r[0]].s)}</div>` : '';
    let h = `<div class="hz-sheet" id="hzSheet">
      <header class="hz-hd"><img src="brand/maknaz-lockup.svg" alt="مكنز"><div><h2>خطة ${MODE[c.mode].t} «${esc(title(c))}»</h2>
        ${c.who ? `<div class="hz-who">للطالب: <b>${esc(c.who)}</b></div>` : ''}<p class="muted">${summary(c, p)}</p></div></header>
      <table class="hz-t"><thead><tr><th>#</th><th>اليوم</th><th>${MODE[c.mode].nw}</th><th>الربط</th><th>المراجعة</th><th class="hz-ck">تم</th></tr></thead><tbody>`;
    let i = 0;
    for (const r of p.rows) {
      const k = r.date.toISOString().slice(0, 10), on = done.has(k);
      const day = `<b>${dayOf(r.date)}</b> <span class="muted">${fmtH.format(r.date)} · ${fmtG.format(r.date)}</span>`;
      if (r.rest) h += `<tr class="hz-rest${on ? ' done' : ''}"><td></td><td>${day}</td><td class="muted" colspan="2">مراجعة فقط</td><td>${rng(r.rev)}</td>`;
      else if (r.fin) h += `<tr class="hz-fin${on ? ' done' : ''}"><td>${ar(++i)}</td><td>${day}</td><td colspan="3"><b>ختمة التثبيت:</b> ${rng(r.fin)}${secIn(r.fin)}</td>`;
      else h += `<tr${on ? ' class="done"' : ''}><td>${ar(++i)}</td><td>${day}</td><td><b class="hz-new">${rng(r.nw)}</b>${secIn(r.nw)}${first(r.nw)}</td><td>${rng(r.rb)}</td><td>${rng(r.rev)}</td>`;
      h += `<td class="hz-ck"><input type="checkbox" data-done="${k}"${on ? ' checked' : ''} aria-label="تم"></td></tr>`;
    }
    h += `</tbody></table><footer class="hz-ft"><img src="brand/maknaz-favicon.svg" alt=""><span>مَكْنَز — القرآن كما تُلُقّي</span><span class="muted">aymanalsoed-beep.github.io/maknaz</span></footer></div>`;
    return h;
  }

  async function render(path) {
    await mutun();
    let c = load(K.cur, null);
    const p0 = (path || '').split('/').filter(Boolean)[0];
    if (p0 && p0[0] === 'c') { try { c = JSON.parse(dec(p0.slice(1))); } catch (e) { /* رابط تالف */ } }
    else if (p0) {
      const m = H.idx.find(x => x.k === p0 || String(x.id) === p0);
      if (m && (!c || c.m !== m.k)) c = {...(c || {}), m: m.k, a: 1, b: m.n || 100};
    }
    H.cfg = fix(c || {});
    save(K.cur, H.cfg);
    document.title = `خطة ${MODE[H.cfg.mode].t} المتن — مكنز`;
    $('#hifz').innerHTML = `<div class="tah hz"><form class="tah-form noprint" id="hzForm" onsubmit="return false"></form><div class="hz-out" id="hzOut"></div></div>`;
    draw();
  }

  async function draw(formToo = true) {
    const c = H.cfg;
    if (formToo) { $('#hzForm').innerHTML = formHTML(c); bindForm(); }
    const p = H.plan = build(c), tx = c.m === 'custom' ? null : await verses(matn(c));
    const done = new Set(load(K.done, {})[planKey(c)] || []);
    const n = p.rows.filter(r => r.nw || r.fin).length;
    // شريط الأدوات ثابت لا يُعاد رسمه، كي لا يضيع الضغط عليه إذا أعاد تغييرُ حقلٍ (عند خروج المؤشر منه) رسمَ الجدول
    if (!$('#hzTools')) {
      $('#hzOut').innerHTML = `<div class="hz-tools noprint" id="hzTools">
        <button class="btn" id="hzPrint">طباعة / حفظ PDF</button>
        <button class="btn o" id="hzImg">تصدير صورة</button>
        <button class="btn o" id="hzLink">نسخ رابط الخطة</button>
        <span class="muted" id="hzNote"></span></div><div id="hzSheetW"></div>`;
      $('#hzPrint').onclick = () => print();
      $('#hzImg').onclick = () => exportPNG(H.cfg, H.plan, H.tx).catch(e => alertNote('تعذر التصدير: ' + e.message));
      $('#hzLink').onclick = async () => {
        const url = location.href.split('#')[0] + '#h/c' + enc(JSON.stringify(H.cfg));
        try { await navigator.clipboard.writeText(url); alertNote('نُسخ الرابط'); } catch (e) { prompt('رابط الخطة', url); }
      };
    }
    H.tx = tx;
    H.note = `${cn(n, YAWM)}${p.cap ? ' (قُطعت الخطة لطولها: كبّر المقدار اليومي)' : ''}${done.size ? ` · أُنجز ${ar(done.size)}` : ''}`;
    $('#hzNote').textContent = H.note;
    $('#hzSheetW').innerHTML = sheetHTML(c, p, tx, done);
    $('#hzOut').querySelectorAll('[data-done]').forEach(x => x.onchange = () => {
      const all = load(K.done, {}), key = planKey(c), s = new Set(all[key] || []);
      x.checked ? s.add(x.dataset.done) : s.delete(x.dataset.done);
      all[key] = [...s]; save(K.done, all);
      x.closest('tr').classList.toggle('done', x.checked);
    });
  }
  function alertNote(t) {
    const b = $('#hzNote');
    if (!b) return;
    b.textContent = t; setTimeout(() => { b.textContent = H.note; }, 2200);
  }

  function bindForm() {
    const f = $('#hzForm'), set = (k, v, full = false) => { H.cfg = fix({...H.cfg, [k]: v}); save(K.cur, H.cfg); draw(full); };
    f.querySelectorAll('.tseg[data-f] button').forEach(b => b.onclick = () => set(b.closest('.tseg').dataset.f, b.dataset.v, true));
    f.querySelectorAll('select[data-f]').forEach(s => s.onchange = () => {
      const m = H.idx.find(x => x.k === s.value);
      H.cfg = fix({...H.cfg, m: s.value, a: 1, b: m.n || H.cfg.cn}); save(K.cur, H.cfg); draw(true);
    });
    f.querySelectorAll('input[data-f]').forEach(i => i.onchange = () => {
      const v = i.type === 'number' ? +i.value : i.value;
      if (i.dataset.f === 'pv') {  // يُعاد رسم النموذج لتظهر قراءة المحفوظ؛ وإن وقع أول النطاق فيه نُقل إلى ما بعده
        const r = ranges(v, total(H.cfg)); let a = H.cfg.a;
        for (const [x, y] of r) if (a >= x && a <= y) a = y + 1;
        H.cfg = fix({...H.cfg, pv: v, a: Math.min(a, H.cfg.b)}); save(K.cur, H.cfg); draw(true); return;
      }
      set(i.dataset.f, v, false);
      // لا يُعاد رسم النموذج (فيضيع ضغطٌ على زر بعد الكتابة)، وإنما تُصحَّح القيم في الحقول
      const N = total(H.cfg);
      f.querySelectorAll('input[data-f]').forEach(x => { if (x.dataset.f in H.cfg && x.type !== 'date') x.value = H.cfg[x.dataset.f]; });
      f.querySelectorAll('input[data-f=a],input[data-f=b]').forEach(x => { x.max = N; });
      const all = f.querySelector('[data-all]'); if (all) all.textContent = `المتن كله (${ar(N)})`;
    });
    f.querySelectorAll('[data-day]').forEach(i => i.onchange = () => { const d = [...H.cfg.days]; d[+i.dataset.day] = i.checked ? 1 : 0; set('days', d, true); });
    f.querySelectorAll('[data-days]').forEach(b => b.onclick = () => set('days', [...b.dataset.days].map(Number), true));
    const af = f.querySelector('[data-after]');
    if (af) af.onclick = () => { const r = ranges(H.cfg.pv, total(H.cfg)); if (r.length) { H.cfg = fix({...H.cfg, a: Math.min(r[r.length - 1][1] + 1, total(H.cfg)), b: total(H.cfg)}); save(K.cur, H.cfg); draw(true); } };
    f.querySelector('[data-all]').onclick = () => { H.cfg = fix({...H.cfg, a: 1, b: total(H.cfg)}); save(K.cur, H.cfg); draw(true); };
  }

  // ——— التصدير صورة: صفحات بمقاس A4 (١٢٤٠×١٧٥٤)، يُرسم كل شيء بخط زين وشعار مكنز ———
  const img = src => new Promise((ok, no) => { const i = new Image(); i.onload = () => ok(i); i.onerror = () => no(new Error('الشعار')); i.src = src; });
  async function exportPNG(c, p, tx) {
    await Promise.all(['400 24px Zain', '700 24px Zain', '800 24px Zain'].map(f => document.fonts.load(f)));
    const logo = await img('brand/maknaz-lockup-on-dark.svg');
    const W = 1240, PH = 1754, M = 64, RH = 46, HEAD = 340, FOOT = 90;
    const per = Math.floor((PH - HEAD - FOOT - RH) / RH);
    const rows = p.rows, pages = Math.max(1, Math.ceil(rows.length / per));
    const C = {nili: '#23284F', fay: '#3FB8AB', fayl: '#A8E6DE', paper: '#F6F7F2', ink: '#1B1F3B', muted: '#6B7088', line: '#DDE0E6'};
    // الأعمدة من اليمين: # · اليوم · الجديد · الربط · المراجعة · تم
    const cols = [70, 300, 300, 190, 190, 62];
    const xs = []; let x = W - M; for (const w of cols) { xs.push([x - w, x]); x -= w; }
    const sum = summary(c, p).replace(/<[^>]+>/g, '');
    let i = 0;
    for (let pg = 0; pg < pages; pg++) {
      const cv = document.createElement('canvas'); cv.width = W; cv.height = PH;
      const g = cv.getContext('2d'); g.direction = 'rtl'; g.textBaseline = 'middle';
      g.fillStyle = '#fff'; g.fillRect(0, 0, W, PH);
      // الرأس
      g.fillStyle = C.nili; g.fillRect(0, 0, W, 170);
      const lh = 120, lw = logo.width * lh / logo.height; g.drawImage(logo, M, 25, lw, lh);
      g.fillStyle = '#fff'; g.textAlign = 'right'; g.font = '800 44px Zain';
      g.fillText(`خطة ${MODE[c.mode].t} «${title(c)}»`, W - M, 70, W - 2 * M - lw - 20);
      g.fillStyle = C.fayl; g.font = '400 26px Zain';
      g.fillText(c.who ? `للطالب: ${c.who}` : 'مَكْنَز — القرآن كما تُلُقّي', W - M, 122, W - 2 * M - lw - 20);
      g.fillStyle = C.fay; g.fillRect(0, 170, W, 6);
      g.fillStyle = C.ink; g.font = '400 22px Zain';
      wrap(g, sum, W - M, 212, W - 2 * M, 32, 3);
      // رأس الجدول
      let y = HEAD - RH;
      g.fillStyle = C.nili; roundRect(g, M, y, W - 2 * M, RH, 10); g.fill();
      g.fillStyle = '#fff'; g.font = '700 23px Zain'; g.textAlign = 'center';
      ['#', 'اليوم', MODE[c.mode].nw, 'الربط', 'المراجعة', 'تم'].forEach((t, j) => g.fillText(t, (xs[j][0] + xs[j][1]) / 2, y + RH / 2 + 2));
      y += RH;
      for (const r of rows.slice(pg * per, (pg + 1) * per)) {
        g.fillStyle = r.fin ? 'rgba(63,184,171,.12)' : r.rest ? '#FAFAF6' : ((i % 2) ? C.paper : '#fff'); g.fillRect(M, y, W - 2 * M, RH);
        g.strokeStyle = C.line; g.lineWidth = 1; g.beginPath(); g.moveTo(M, y + RH); g.lineTo(W - M, y + RH); g.stroke();
        const mid = y + RH / 2 + 2, cell = (j, t, font, col) => { g.font = font; g.fillStyle = col; g.fillText(t, (xs[j][0] + xs[j][1]) / 2, mid, xs[j][1] - xs[j][0] - 10); };
        g.textAlign = 'center';
        if (!r.rest) cell(0, ar(++i), '700 22px Zain', C.muted);
        g.textAlign = 'right'; g.font = '700 22px Zain'; g.fillStyle = C.ink;
        const dn = dayOf(r.date); g.fillText(dn, xs[1][1] - 10, mid);
        const dw = g.measureText(dn + ' ').width;
        g.font = '400 18px Zain'; g.fillStyle = C.muted; g.fillText(`${fmtH.format(r.date)} · ${fmtG.format(r.date)}`, xs[1][1] - 14 - dw, mid, xs[1][1] - xs[1][0] - dw - 20);
        g.textAlign = 'center';
        if (r.fin) { g.font = '700 22px Zain'; g.fillStyle = C.nili; g.fillText(`ختمة التثبيت: ${rng(r.fin)}`, (xs[2][0] + xs[4][1]) / 2, mid); }
        else if (r.rest) { cell(2, 'مراجعة فقط', '400 20px Zain', C.muted); cell(4, rng(r.rev), '400 22px Zain', C.ink); }
        else { cell(2, rng(r.nw), '700 25px Zain', C.nili); cell(3, rng(r.rb), '400 22px Zain', C.ink); cell(4, rng(r.rev), '400 22px Zain', C.ink); }
        g.strokeStyle = C.fay; g.lineWidth = 2; roundRect(g, (xs[5][0] + xs[5][1]) / 2 - 12, y + RH / 2 - 12, 24, 24, 5); g.stroke();
        y += RH;
      }
      // التذييل
      g.fillStyle = C.nili; g.fillRect(0, PH - FOOT + 30, W, FOOT - 30);
      g.textAlign = 'right'; g.fillStyle = '#fff'; g.font = '700 22px Zain'; g.fillText('مَكْنَز — القرآن كما تُلُقّي', W - M, PH - 30);
      g.textAlign = 'left'; g.fillStyle = C.fayl; g.font = '400 20px Zain';
      g.fillText(pages > 1 ? `aymanalsoed-beep.github.io/maknaz · ${ar(pg + 1)} / ${ar(pages)}` : 'aymanalsoed-beep.github.io/maknaz', M, PH - 30);
      const a = document.createElement('a');
      a.download = `خطة-${title(c).replace(/[\\/:*?"<>|()]/g, '').trim()}${pages > 1 ? '-' + (pg + 1) : ''}.png`;
      a.href = cv.toDataURL('image/png'); a.click();
      await new Promise(r => setTimeout(r, 350));
    }
  }
  function roundRect(g, x, y, w, h, r) { g.beginPath(); g.moveTo(x + r, y); g.arcTo(x + w, y, x + w, y + h, r); g.arcTo(x + w, y + h, x, y + h, r); g.arcTo(x, y + h, x, y, r); g.arcTo(x, y, x + w, y, r); g.closePath(); }
  function wrap(g, t, x, y, w, lh, max) {
    const words = t.split(' '); let line = '', n = 0;
    for (const wd of words) {
      const test = line ? line + ' ' + wd : wd;
      if (g.measureText(test).width > w && line) { g.fillText(line, x, y); y += lh; line = wd; if (++n >= max - 1) break; }
      else line = test;
    }
    if (line) g.fillText(line, x, y);
  }

  return {render, build, fix: c => fix(c), CAT};
})();
