'use strict';
// مكنز: منصة التحضير للقراءة على الشيوخ (إفرادًا وجمعًا، أصولًا وفرشًا).
// تعتمد على app.js (META، وpageHTML، وfit، وbaytHTML، وsrcIds، وlensSpan…) وعلى ملفات الخلاف نفسها.
// الإعداد كله في كائن واحد يُحفظ في المتصفح، ويُرسل رابطًا (وضع المعلم): #t/<إعداد مرمّز>

const REF = {
  sh: {name: 'الشاطبية', m: r => r.matn === 'shatibiyya' ? 'shatibiyya' : null},
  shd: {name: 'الشاطبية والدرة', m: r => r.matn},
  ty: {name: 'الطيبة', m: () => 'tayyiba'},
};
const SEGK = {ayat: 'آيات', page: 'صفحات', rub: 'ربع', hizb: 'حزب', juz: 'جزء'};
const JAM = {waqf: 'بالوقف', kalima: 'بالكلمة', murakkab: 'المركّب'};
const JAM_NOTE = {
  waqf: 'يقرأ الأول في ترتيبك الآية إلى الوقف، ثم يُعاد المقطع لمن خالفه بترتيبهم، ويندرج مع كل واحد من وافقه في الآية كلها.',
  kalima: 'يُستوفى الخلاف عند كل كلمة بترتيب الرواة قبل المضي، ويندرج مع كل وجه من قرأ به.',
  murakkab: 'يُجمع بالوقف، ويُستوفى الخلاف القصير عند كلمته؛ فيُعرض ترتيب الوقف للآية ثم أوجه كل موضع بترتيبها.',
};
// كتب التحريرات المعتمدة في الخلاصة؛ قيودها تُدخل لاحقًا في tahrir_constraints، فتُخفى الأوجه الممتنعة بحسب المختار
const TAHRIR = {
  izmiri_umda: 'عمدة العرفان في تحرير أوجه القرآن — الإزميري (ت ١١٥٦هـ)',
  izmiri_ithaf: 'تحرير النشر (إتحاف البررة بما سكت عنه نشر العشرة) — الإزميري',
  mutawalli: 'الروض النضير في تحرير أوجه الكتاب المنير — المتولي (ت ١٣١٣هـ)',
  jamzuri: 'الفتح الرحماني شرح كنز المعاني — الجمزوري (ت ١٢٠٩هـ)',
};
const T = {cfg: null, quiz: false, open: new Set(), lesson: null, seq: 0, res: null};
const TK = {cur: 'maknaz.tahdir', saved: 'maknaz.tahdir.saved', khatma: 'maknaz.khatma'};
const tdef = () => ({t: 'ifrad', ref: 'sh', r: [1], tq: null, seg: {k: 'rub', a: 1, b: 1}, m: 'waqf', f: 1, u: 1, ab: null, all: 0, pm: 1, n: {}, title: '', msg: '', th: 0, thb: null});

// ——— ترميز الإعداد في الرابط ———
const b64e = s => { const b = new TextEncoder().encode(s); let x = ''; for (const c of b) x += String.fromCharCode(c); return btoa(x).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, ''); };
const b64d = s => new TextDecoder().decode(Uint8Array.from(atob(s.replace(/-/g, '+').replace(/_/g, '/')), c => c.charCodeAt(0)));
const tLoad = (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch (e) { return d; } };
const tSave = (k, v) => localStorage.setItem(k, JSON.stringify(v));
function tFix(c) {
  c = {...tdef(), ...c};
  if (!REF[c.ref]) c.ref = 'sh';
  const ok = new Set(tRiwayat(c.ref).map(r => r.id));
  c.r = (c.r || []).filter(i => ok.has(i));
  if (!c.r.length) c.r = [tRiwayat(c.ref)[0].id];
  if (c.t === 'ifrad') c.r = c.r.slice(0, 1);
  return c;
}

// ——— الرواة والمراجع ———
const tRiwayat = ref => META.riwayat.filter(r => REF[ref].m(r));
const tSel = c => c.r.map(i => META.riwayat.find(r => r.id === i)).filter(Boolean).map(r => ({...r, m: REF[c.ref].m(r)}));
const tOneTariq = c => c.ref === 'ty' && c.r.length === 1 && c.tq;
function tLine(rid, id) { const t = META.turuq[rid] || [], out = []; let x = t.find(y => y.id === id); while (x) { out.push(x.id); x = t.find(y => y.id === x.parent); } return out; }
const tMatch = (a, r, c) => (a.rid === r.id || (a.level === 'qari' && a.who === r.qari)) &&
  (!(tOneTariq(c) && a.tid) || tLine(r.id, c.tq).includes(a.tid) || tLine(r.id, a.tid).includes(c.tq));
// أوجه الراوي في الموضع: من مصدر مرجعه («البدور» للشاطبية والدرة، «النشر» للطيبة)، فإن لم يُدخل الموضع منه فمن غيره
function tWujuh(sp, r, c) {
  const ids = srcIds(r.m), entered = !lensSpan(sp, r.m).other;
  return sp.wujuh.filter(w => w.attrs.some(a => tMatch(a, r, c) && (!entered || ids.includes(a.src))));
}
const tAttr = (w, r, c) => w.attrs.find(a => tMatch(a, r, c));
const tKind = sp => { const w = sp.wujuh.find(x => x.kind === 'farsh') || sp.wujuh[0]; return {kind: w.kind, bab: w.kind === 'farsh' ? null : w.bab}; };
const GEN = {'أبو عمرو': 'أبي عمرو', 'أبو جعفر': 'أبي جعفر'};  // القارئ مجرورًا بعد «عن»
const rwShort = (r, c) => c.r.length > 1 && META.riwayat.filter(x => x.rawi === r.rawi).length > 1 ? `${r.rawi} عن ${GEN[r.qari] || r.qari}` : r.rawi;

// ——— المقطع: من كلمة إلى ما قبل كلمة ———
const kv = k => k.split(':').map(Number);
const kcmp = (a, b) => a[0] - b[0] || a[1] - b[1] || a[2] - b[2];
async function tRange(seg) {
  const D = META.div || {};
  if (seg.k === 'ayat') {
    const [s1, a1] = seg.a, [s2, a2] = seg.b;
    const A1 = (await ayatOf(s1))?.a.find(x => x.n === a1), A2 = (await ayatOf(s2))?.a.find(x => x.n === a2);
    return {from: [s1, a1, 0], to: [s2, a2 + 1, 0], p1: A1?.p || 1, p2: A2 ? (A2.q || A2.p) : (A1?.p || 1)};
  }
  if (seg.k === 'page') {
    const p1 = Math.max(1, Math.min(seg.a, 604)), p2 = Math.max(p1, Math.min(seg.b, 604));
    const first = async p => { const d = await pageData(p); for (const L of d?.l || []) for (const w of L.k || []) if (w.k) return kv(w.k); return null; };
    return {from: await first(p1) || [1, 1, 1], to: p2 < 604 ? await first(p2 + 1) : null, p1, p2};
  }
  const L = D[seg.k] || [], a = Math.max(1, Math.min(seg.a, L.length)), b = Math.max(a, Math.min(seg.b, L.length));
  const st = L[a - 1], nx = L[b];
  return {from: kv(st[0]), to: nx ? kv(nx[0]) : null, p1: st[1], p2: nx ? nx[1] : 604};
}
const inR = (k, R) => { const x = kv(k); return kcmp(x, R.from) >= 0 && (!R.to || kcmp(x, R.to) < 0); };
function segLabel(c) {
  const s = c.seg;
  if (s.k === 'ayat') return s.a[0] === s.b[0] ? `سورة ${surahName(s.a[0])} من الآية ${ar(s.a[1])} إلى ${ar(s.b[1])}`
    : `من ${surahName(s.a[0])} ${ar(s.a[1])} إلى ${surahName(s.b[0])} ${ar(s.b[1])}`;
  const u = SEGK[s.k];
  if (s.k === 'page') return s.a === s.b ? `الصفحة ${ar(s.a)}` : `الصفحات ${ar(s.a)}–${ar(s.b)}`;
  return s.a === s.b ? `ال${u} ${ar(s.a)}` : `من ال${u} ${ar(s.a)} إلى ${ar(s.b)}`;
}
function divLabel(k, n) {
  const e = (META.div[k] || [])[n - 1];
  if (!e) return ar(n);
  const [s, a] = kv(e[0]);
  return `${ar(n)}: ${surahName(s)} ${ar(a)}`;
}
function selLabelT(c) {
  const sel = tSel(c), out = [];
  for (const r of sel) {
    const both = META.riwayat.filter(x => x.qari === r.qari && REF[c.ref].m(x));
    if (both.length > 1 && both.every(x => c.r.includes(x.id)) && c.r.indexOf(both[0].id) + 1 === c.r.indexOf(both[1].id)) { if (!out.includes(r.qari)) out.push(r.qari); }
    else out.push(rwShort(r, c));
  }
  let t = out.join('، ');
  if (tOneTariq(c)) { const x = (META.turuq[c.r[0]] || []).find(y => y.id === c.tq); if (x) t += ` من طريق ${x.name}`; }
  return t;
}

// ——— الحساب: مواضع المقطع وأوجه المختارين وترتيب الأداء ———
async function tCompute(c) {
  const R = await tRange(c.seg), sel = tSel(c);
  const s1 = R.from[0], s2 = R.to ? (R.to[1] === 0 && R.to[2] === 0 ? R.to[0] : R.to[0]) : 114;
  const surahs = META.khilaf_surahs.filter(s => s >= s1 && s <= s2);
  const ds = {}, words = new Map();
  for (const s of surahs) {
    ds[s] = await khilafOf(s);
    const ay = await ayatOf(s);
    for (const x of ay?.a || []) for (const w of x.w) words.set(w[0], w[1]);
  }
  const mawadi = [], abwabHere = new Set();
  for (const s of surahs) {
    for (const sp of ds[s]?.spans || []) {
      if (!sp.keys.some(k => inR(k, R))) continue;
      const kd = tKind(sp);
      abwabHere.add(kd.kind === 'farsh' ? 'فرش' : kd.bab);
      if (kd.kind === 'farsh' ? !c.f : !(c.u && (!c.ab || c.ab.includes(kd.bab)))) continue;
      const read = sel.map(r => ({r, ws: tWujuh(sp, r, c)}));
      const keys = new Set(read.filter(x => x.ws.length).map(x => x.ws.map(w => w.id).join(',')));
      const offHafs = read.some(x => x.ws.some(w => !w.hafs));
      const missing = read.filter(x => !x.ws.length).map(x => x.r);
      if (!(c.all || offHafs || keys.size > 1)) continue;
      // الأوجه بترتيب الأداء: الوجه الذي يقرأ به أسبق الرواة في ترتيب الشيخ أولًا
      const order = [];
      for (const x of read) for (const w of x.ws) if (!order.includes(w)) order.push(w);
      const groups = order.map(w => ({w, rs: read.filter(x => x.ws.includes(w)).map(x => ({r: x.r, khulf: x.ws.length > 1 || !!tAttr(w, x.r, c)?.khulf}))}));
      const [ss, aa] = kv(sp.keys[0]);
      mawadi.push({sp, d: ds[s], s: ss, a: aa, kind: kd, groups, read, missing, text: sp.keys.map(k => words.get(k) || k).join(' ')});
    }
  }
  mawadi.sort((x, y) => kcmp(kv(x.sp.keys[0]), kv(y.sp.keys[0])));
  // الجمع بالوقف: في كل آية يُقسم الرواة بقراءتهم للآية كلها، ويتقدم من سبق في ترتيب الشيخ
  const ayat = [];
  for (const md of mawadi) {
    let A = ayat[ayat.length - 1];
    if (!A || A.s !== md.s || A.a !== md.a) ayat.push(A = {s: md.s, a: md.a, mds: []});
    A.mds.push(md);
  }
  for (const A of ayat) {
    const rounds = [];
    for (const r of sel) {
      const vec = A.mds.map(md => md.read.find(x => x.r.id === r.id).ws.map(w => w.id).join('|')).join(';');
      let g = rounds.find(x => x.vec === vec);
      if (!g) rounds.push(g = {vec, rs: [], ws: A.mds.map(md => md.read.find(x => x.r.id === r.id).ws)});
      g.rs.push(r);
    }
    A.rounds = rounds;
  }
  return {R, sel, mawadi, ayat, abwabHere};
}

// ——— الواجهة ———
function tFormHTML(c) {
  const rs = tRiwayat(c.ref), qurra = [];
  for (const r of rs) { let q = qurra.find(x => x.name === r.qari); if (!q) qurra.push(q = {name: r.qari, rs: []}); q.rs.push(r); }
  const sel = tSel(c);
  let h = `<div class="tcard"><h3><span class="n">١</span>النوع</h3><div class="tseg">
      <button data-t="ifrad" class="${c.t === 'ifrad' ? 'on' : ''}">إفراد<small>رواية واحدة أو طريق</small></button>
      <button data-t="jam" class="${c.t === 'jam' ? 'on' : ''}">جمع<small>روايتان فأكثر، قراءة، السبع، العشر</small></button></div></div>
    <div class="tcard"><h3><span class="n">٢</span>المرجع</h3><div class="tseg">${Object.entries(REF).map(([k, v]) =>
      `<button data-ref="${k}" class="${c.ref === k ? 'on' : ''}">${v.name}</button>`).join('')}</div>
      <p class="note">${c.ref === 'ty' ? 'الأوجه من «النشر»، وما لم يُدخل منه بعدُ يُعرض من «البدور الزاهرة» مع التنبيه.' : 'الأوجه من «البدور الزاهرة» للقاضي، والشاهد من ' + (c.ref === 'sh' ? 'الشاطبية' : 'الشاطبية والدرة') + '.'}</p></div>
    <div class="tcard"><h3><span class="n">٣</span>${c.t === 'ifrad' ? 'الرواية' : 'الرواة'}</h3>
      ${c.t === 'jam' ? `<div class="tpre"><span class="muted">اختيار سريع:</span>
        <button data-pre="7">السبع</button>${c.ref !== 'sh' ? '<button data-pre="10">العشر</button>' : ''}<button data-pre="0">إلغاء الكل</button></div>` : ''}
      <div class="pick tpick">${qurra.map(q => `<div class="pq">${c.t === 'jam' ? `<button type="button" class="qb${q.rs.every(r => c.r.includes(r.id)) ? ' on' : q.rs.some(r => c.r.includes(r.id)) ? ' half' : ''}" data-tq="${esc(q.name)}">${esc(q.name)}</button>` : `<span class="qn">${esc(q.name)}</span>`}${q.rs.map(r =>
        `<button type="button" class="rb${c.r.includes(r.id) ? ' on' : ''}" data-tr="${r.id}">${esc(r.rawi)}</button>`).join('')}</div>`).join('')}</div>
      ${c.ref === 'ty' && c.r.length === 1 ? `<label class="tfl">الطريق<select id="tTq">${turuqOptions(c.r[0])}</select></label>` : ''}
      ${c.ref !== 'ty' ? `<p class="note">${c.ref === 'sh' ? 'طريق الشاطبية (التيسير للداني)' : 'طريق الشاطبية (التيسير)، وللثلاثة طريق الدرة (تحبير التيسير)'}؛ ولورش فيها طريق الأزرق.</p>` : ''}
    </div>`;
  if (c.t === 'jam') {
    h += `<div class="tcard"><h3><span class="n">٤</span>طريقة الجمع وترتيب الرواة</h3>
      <div class="tseg">${Object.entries(JAM).map(([k, v]) => `<button data-m="${k}" class="${c.m === k ? 'on' : ''}">${v}</button>`).join('')}</div>
      <p class="note">${JAM_NOTE[c.m]}</p>
      <p class="muted" style="margin:10px 0 4px">رتّب الرواة كما يقدّمهم شيخك:</p>
      <ol class="tord">${sel.map((r, i) => `<li><span>${esc(rwShort(r, {r: [1, 2]}))}</span><button data-up="${i}" ${i ? '' : 'disabled'} aria-label="قدّم">▲</button><button data-dn="${i}" ${i < sel.length - 1 ? '' : 'disabled'} aria-label="أخّر">▼</button><button data-rm="${r.id}" aria-label="احذف">×</button></li>`).join('')}</ol>
      <button class="lnk" data-reset>الترتيب المعهود (ترتيب الشاطبية والدرة)</button></div>`;
  }
  const s = c.seg, n = c.t === 'jam' ? '٥' : '٤';
  const opts = (k) => (META.div[k] || []).map((_, i) => `<option value="${i + 1}">${esc(divLabel(k, i + 1))}</option>`).join('');
  const sOpts = META.surahs.map(x => `<option value="${x.n}">${ar(x.n)}. ${esc(x.name)}</option>`).join('');
  h += `<div class="tcard"><h3><span class="n">${n}</span>المقطع</h3>
    <div class="tseg sm">${Object.entries(SEGK).map(([k, v]) => `<button data-sk="${k}" class="${s.k === k ? 'on' : ''}">${v}</button>`).join('')}</div>
    <div class="trow">${s.k === 'ayat'
      ? `<label class="tfl">من سورة<select id="tS1">${sOpts}</select></label><label class="tfl">الآية<input id="tA1" type="number" min="1" value="${s.a[1]}"></label>
         <label class="tfl">إلى سورة<select id="tS2">${sOpts}</select></label><label class="tfl">الآية<input id="tA2" type="number" min="1" value="${s.b[1]}"></label>`
      : s.k === 'page'
      ? `<label class="tfl">من الصفحة<input id="tP1" type="number" min="1" max="604" value="${s.a}"></label><label class="tfl">إلى الصفحة<input id="tP2" type="number" min="1" max="604" value="${s.b}"></label>`
      : `<label class="tfl">من ال${SEGK[s.k]}<select id="tD1">${opts(s.k)}</select></label><label class="tfl">إلى ال${SEGK[s.k]}<select id="tD2">${opts(s.k)}</select></label>`}</div></div>`;
  const ab = META.abwab || [];
  h += `<div class="tcard"><h3><span class="n">${c.t === 'jam' ? '٦' : '٥'}</span>ما يُعرض</h3>
    <div class="tchk"><label><input type="checkbox" id="tF" ${c.f ? 'checked' : ''}> الفرش</label>
    <label><input type="checkbox" id="tU" ${c.u ? 'checked' : ''}> الأصول</label>
    <label><input type="checkbox" id="tAll" ${c.all ? 'checked' : ''}> وما وافق فيه المختارون حفصًا</label></div>
    ${c.u ? `<details class="tab"><summary>أبواب الأصول (${c.ab ? ar(c.ab.length) + ' مختارة' : 'كلها'})</summary><div class="tchk">${ab.map(b =>
      `<label class="${T.res && !T.res.abwabHere.has(b) ? 'dim' : ''}"><input type="checkbox" data-ab="${esc(b)}" ${!c.ab || c.ab.includes(b) ? 'checked' : ''}> ${esc(b)}</label>`).join('')}</div>
      <p class="note">الباهت ما لا مواضع له في المقطع بعدُ. المُدخل من الأصول حتى الآن: ميم الجمع في القرآن كله، وياءات الإضافة والزوائد والصراط في الفاتحة والبقرة؛ وأبواب المد والإدغام والإمالة وغيرها لم تُدخل بعد.</p></details>` : ''}
  </div>
  <div class="tcard"><h3><span class="n">${c.t === 'jam' ? '٧' : '٦'}</span>القراءة بالتحريرات</h3>
    <div class="tseg sm"><button data-th="0" class="${c.th ? '' : 'on'}">بلا تحرير</button><button data-th="1" class="${c.th ? 'on' : ''}">بالتحريرات</button></div>
    ${c.th ? `<label class="tfl">التحرير<select id="tThb"><option value="">اختر التحرير…</option>${Object.entries(TAHRIR).map(([k, v]) =>
      `<option value="${k}"${c.thb === k ? ' selected' : ''}>${esc(v)}</option>`).join('')}</select></label>
      <p class="note">لم تُدخل قيود التحريرات بعد؛ فتُعرض الأوجه كلها الآن، وحين تُدخل يُخفى الممتنع على التحرير المختار مع سببه ومصدره.</p>` : ''}
  </div>`;
  return h;
}
function tBind(root, c) {
  const set = (fn, form = true) => { fn(); T.cfg = tFix(T.cfg); tPersist(); tRun(form); };
  root.querySelectorAll('[data-t]').forEach(b => b.onclick = () => set(() => { c.t = b.dataset.t; }));
  root.querySelectorAll('[data-ref]').forEach(b => b.onclick = () => set(() => { c.ref = b.dataset.ref; c.tq = null; }));
  root.querySelectorAll('[data-tr]').forEach(b => b.onclick = () => set(() => {
    const id = +b.dataset.tr; c.tq = null;
    if (c.t === 'ifrad') c.r = [id]; else c.r = c.r.includes(id) ? c.r.filter(x => x !== id) : [...c.r, id];
  }));
  root.querySelectorAll('[data-tq]').forEach(b => b.onclick = () => set(() => {
    const ids = tRiwayat(c.ref).filter(r => r.qari === b.dataset.tq).map(r => r.id), all = ids.every(i => c.r.includes(i));
    c.r = all ? c.r.filter(i => !ids.includes(i)) : [...c.r, ...ids.filter(i => !c.r.includes(i))]; c.tq = null;
  }));
  root.querySelectorAll('[data-pre]').forEach(b => b.onclick = () => set(() => {
    const n = +b.dataset.pre; c.tq = null;
    c.r = n === 0 ? [] : tRiwayat(c.ref).filter(r => n === 10 || r.matn === 'shatibiyya').map(r => r.id);
  }));
  const tq = root.querySelector('#tTq');
  if (tq) { tq.value = c.tq || ''; tq.onchange = () => set(() => { c.tq = tq.value ? +tq.value : null; }); }
  root.querySelectorAll('[data-m]').forEach(b => b.onclick = () => set(() => { c.m = b.dataset.m; }));
  const mv = (i, d) => { const r = [...c.r]; [r[i], r[i + d]] = [r[i + d], r[i]]; c.r = r; };
  root.querySelectorAll('[data-up]').forEach(b => b.onclick = () => set(() => mv(+b.dataset.up, -1)));
  root.querySelectorAll('[data-dn]').forEach(b => b.onclick = () => set(() => mv(+b.dataset.dn, 1)));
  root.querySelectorAll('[data-rm]').forEach(b => b.onclick = () => set(() => { c.r = c.r.filter(x => x !== +b.dataset.rm); }));
  root.querySelectorAll('[data-reset]').forEach(b => b.onclick = () => set(() => { const o = META.riwayat.map(r => r.id); c.r = [...c.r].sort((x, y) => o.indexOf(x) - o.indexOf(y)); }));
  root.querySelectorAll('[data-sk]').forEach(b => b.onclick = () => set(() => {
    const k = b.dataset.sk; if (k === c.seg.k) return;
    c.seg = k === 'ayat' ? {k, a: [2, 1], b: [2, 5]} : k === 'page' ? {k, a: 2, b: 2} : {k, a: 1, b: 1};
  }));
  const s = c.seg, v = id => root.querySelector(id);
  if (s.k === 'ayat') {
    v('#tS1').value = s.a[0]; v('#tS2').value = s.b[0];
    const upd = () => set(() => {
      let s1 = +v('#tS1').value, s2 = +v('#tS2').value; if (s2 < s1) s2 = s1;
      const cl = (s, a) => Math.max(1, Math.min(+a || 1, META.surahs[s - 1].ayat));
      let a1 = cl(s1, v('#tA1').value), a2 = cl(s2, v('#tA2').value);
      if (s1 === s2 && a2 < a1) a2 = a1;
      if (s1 !== s.a[0]) { a1 = 1; if (s2 === s1) a2 = Math.min(META.surahs[s1 - 1].ayat, 5); }
      if (s2 !== s.b[0] && s2 !== s1) a2 = META.surahs[s2 - 1].ayat;
      c.seg = {k: 'ayat', a: [s1, a1], b: [s2, a2]};
    });
    ['#tS1', '#tS2', '#tA1', '#tA2'].forEach(id => v(id).onchange = upd);
  } else if (s.k === 'page') {
    const upd = () => set(() => { const a = Math.max(1, Math.min(604, +v('#tP1').value || 1)); c.seg = {k: 'page', a, b: Math.max(a, Math.min(604, +v('#tP2').value || a, a + 19))}; });
    v('#tP1').onchange = upd; v('#tP2').onchange = upd;
  } else {
    v('#tD1').value = s.a; v('#tD2').value = s.b;
    const upd = () => set(() => { const a = +v('#tD1').value; c.seg = {k: s.k, a, b: Math.max(a, +v('#tD2').value)}; });
    v('#tD1').onchange = upd; v('#tD2').onchange = upd;
  }
  root.querySelectorAll('[data-th]').forEach(b => b.onclick = () => set(() => { c.th = +b.dataset.th; if (!c.th) c.thb = null; }));
  const thb = root.querySelector('#tThb');
  if (thb) thb.onchange = () => set(() => { c.thb = thb.value || null; });
  v('#tF').onchange = e => set(() => { c.f = e.target.checked ? 1 : 0; });
  v('#tU').onchange = e => set(() => { c.u = e.target.checked ? 1 : 0; });
  v('#tAll').onchange = e => set(() => { c.all = e.target.checked ? 1 : 0; });
  root.querySelectorAll('[data-ab]').forEach(b => b.onchange = () => set(() => {
    const on = [...root.querySelectorAll('[data-ab]')].filter(x => x.checked).map(x => x.dataset.ab);
    c.ab = on.length === (META.abwab || []).length ? null : on;
  }));
}
function tPersist() { tSave(TK.cur, T.cfg); }

// الأوجه في الموضع بترتيب الأداء، ومع كل وجه من يقرأ به من المختارين وحدهم
function groupsHTML(md, c) {
  const jam = c.r.length > 1;
  return `<ol class="twj${jam ? '' : ' one'}">${md.groups.map(g => `<li class="${g.w.hafs ? 'hafs' : ''}">
    <span class="qt">${esc(g.w.text)}</span>${g.w.desc ? `<span class="ds">${esc(g.w.desc)}</span>` : ''}
    <span class="who">${g.rs.map(x => `<span class="p">${esc(rwShort(x.r, c))}${x.khulf ? ' <small>بخلف</small>' : ''}</span>`).join('')}</span>
    ${g.w.hafs && !jam ? '' : g.w.hafs ? '<span class="tag">حفص</span>' : ''}</li>`).join('')}</ol>`;
}
function mawdiHTML(md, i, c) {
  const k = md.sp.keys[0], [s, a] = kv(k), kd = md.kind;
  const sel = tSel(c), msrc = [...new Set(sel.map(r => META.matn[r.m]))];
  const vs = [...new Set(md.groups.flatMap(g => g.w.shawahid))].map(v => md.d.verses[v]).filter(b => b && msrc.includes(b.src));
  const texts = new Set();
  for (const g of md.groups) for (const x of g.rs) for (const at of g.w.attrs) if (tMatch(at, x.r, c) && at.text) texts.add(at.text);
  const hid = T.quiz && !T.open.has(md.sp.id);
  let h = `<article class="tmd" id="md-${md.sp.id}">
    <header><span class="no">${ar(i + 1)}</span><a class="loc" href="#w/${k}">«${esc(md.text)}»</a>
      <span class="muted">${esc(surahName(s))} ${ar(a)}</span>
      <span class="tag ${kd.kind === 'farsh' ? 'f' : 'u'}">${kd.kind === 'farsh' ? 'فرش' : 'أصل: ' + esc(kd.bab || '')}</span>
      ${md.groups.some(g => g.w.status === 'draft') ? '<span class="tag draft" title="لم يراجعه مختص بعد">مسودة</span>' : ''}</header>`;
  if (hid) h += `<button class="btn o reveal" data-rv="${md.sp.id}">اكشف الأوجه</button>`;
  else {
    if (c.t === 'ifrad') {
      const mine = md.groups.filter(g => g.rs.length), hafs = md.sp.wujuh.find(w => w.hafs);
      h += groupsHTML({...md, groups: mine}, c);
      if (hafs && !mine.some(g => g.w.id === hafs.id)) h += `<p class="note">وحفص: <span class="qt sm">${esc(hafs.text)}</span>${hafs.desc ? ' (' + esc(hafs.desc) + ')' : ''}</p>`;
    } else h += groupsHTML(md, c);
    if (md.missing.length) h += `<p class="note">لم يُدخل بعدُ وجه ${md.missing.map(r => esc(rwShort(r, c))).join(' ولا ')} في هذا الموضع.</p>`;
    if (c.ref === 'ty' && lensSpan(md.sp, 'tayyiba').other) h += `<p class="note">لم يُدخل هذا الموضع من «النشر» بعد؛ المعروض من «البدور الزاهرة».</p>`;
    if (vs.length) h += `<details class="ibara" open><summary>الشاهد</summary>${vs.map(baytHTML).join('')}</details>`;
    for (const t of texts) {
      const x = md.d.texts[t], src = x && META.sources[x.src];
      if (x) h += `<details class="ibara"><summary>عبارة ${esc(src ? src.short || src.title : '')} ${x.vol ? 'ج' + arS(x.vol) + '/' : ''}ص${arS(x.page || '')}</summary><p>${esc(x.text)}</p></details>`;
    }
  }
  h += `<textarea class="tnote" data-n="${md.sp.id}" rows="1" placeholder="ملاحظتك أو ملاحظة الشيخ">${esc(c.n[md.sp.id] || '')}</textarea></article>`;
  return h;
}
function roundsHTML(A, c) {
  if (A.rounds.length < 2 && c.r.length > 1) return `<p class="note">يندرج المختارون كلهم في هذه الآية بقراءة واحدة.</p>`;
  if (c.r.length < 2) return '';
  if (T.quiz && !A.mds.every(md => T.open.has(md.sp.id))) return `<p class="note">ترتيب الأداء بالوقف: ${ar(A.rounds.length)} مرات. اكشف المواضع لتراه.</p>`;
  return `<ol class="trnd">${A.rounds.map(g => `<li><b>${g.rs.map(r => esc(rwShort(r, c))).join('، ')}</b>: ${A.mds.map((md, j) =>
    `«${esc(g.ws[j].map(w => w.text).join(' / ') || '—')}»`).join('، ')}</li>`).join('')}</ol>`;
}
function tResultHTML(c, res) {
  const lesson = T.lesson ? `<div class="tlesson"><b>درس من شيخك${c.title ? ': ' + esc(c.title) : ''}</b>${c.msg ? `<p>${esc(c.msg)}</p>` : ''}</div>` : '';
  let h = `${lesson}<div class="tsum"><h2>${c.t === 'ifrad' ? 'إفراد' : 'جمع ' + JAM[c.m]} ${esc(selLabelT(c))}</h2>
    <p class="muted">${esc(REF[c.ref].name)} · ${esc(segLabel(c))} · ${[c.f && 'الفرش', c.u && (c.ab ? 'الأصول (' + c.ab.join('، ') + ')' : 'الأصول')].filter(Boolean).join(' و') || 'لا شيء'}</p>
    ${c.th ? `<p class="muted">${c.thb ? 'بتحرير ' + esc(TAHRIR[c.thb]) + ' (لم تُدخل قيوده بعد)' : 'بالتحريرات: لم يُختر تحرير بعد'}</p>` : ''}
    ${c.t === 'jam' ? `<p class="muted">ترتيب الأداء: ${tSel(c).map((r, i) => ar(i + 1) + '. ' + esc(rwShort(r, c))).join(' ')}</p>` : ''}</div>
    <div class="ttools">
      <button class="btn${T.quiz ? '' : ' o'}" id="tQuiz">${T.quiz ? 'أظهر كل الأوجه' : 'اختبرني'}</button>
      <button class="btn o" id="tPrint">طباعة أو PDF</button>
      <span class="tsave"><input id="tName" placeholder="اسم التحضير" value="${esc(c.title || '')}"><button class="btn o" id="tSaveB">حفظ</button></span>
      <button class="btn o" id="tTeach">وضع المعلم: رابط الدرس</button>
      <button class="btn o" id="tDone">سجّلته مقروءًا</button>
      <label class="tchk pm"><input type="checkbox" id="tPm" ${c.pm ? 'checked' : ''}> المصحف في الطباعة</label>
    </div>
    <div id="tTeachBox" class="tteach" hidden>
      <p class="muted">يرسل المعلم المقطع وترتيب الجمع وملاحظاته لطلابه برابط واحد يفتح عندهم هذا التحضير كما هو.</p>
      <label class="tfl">رسالة للطلاب<textarea id="tMsg" rows="2">${esc(c.msg || '')}</textarea></label>
      <div><button class="btn" id="tCopy">انسخ رابط الدرس</button></div></div>
    <div class="tmushaf${c.pm ? '' : ' noprint'}" id="tMushaf"><div class="loading">جارٍ تحميل المصحف…</div></div>
    <section class="tlist"><h2>المواضع <small class="muted">${ar(res.mawadi.length)}</small></h2>`;
  if (!res.mawadi.length) {
    const any = (META.farsh_surahs || META.khilaf_surahs).some(s => s >= res.R.from[0] && s <= (res.R.to ? res.R.to[0] : 114));
    h += `<div class="none">${any ? 'لا مواضع في هذا المقطع بحسب اختيارك.' : 'لم يُدخل فرش هذا المقطع بعد. المدخل حتى الآن: ' + (META.farsh_surahs || META.khilaf_surahs).map(x => 'سورة ' + surahName(x)).join('، ') + '.'}</div>`;
  } else if (c.t === 'jam' && c.m !== 'kalima') {
    let i = 0;
    for (const A of res.ayat) {
      h += `<div class="tay"><h3>${esc(surahName(A.s))} ${ar(A.a)}</h3>${roundsHTML(A, c)}${A.mds.map(md => mawdiHTML(md, i++, c)).join('')}</div>`;
    }
  } else h += res.mawadi.map((md, i) => mawdiHTML(md, i, c)).join('');
  h += '</section>' + khatmaHTML(c) + savedHTML();
  return h;
}

// ——— المصحف الملوّن للمقطع ———
async function tMushaf(c, res, my) {
  const el = $('#tMushaf');
  const sv = {picks: S.picks, tariq: S.tariq, matn: S.matn};
  const swap = () => { S.picks = tSel(c).map(r => pk(r.m, r.id)); S.tariq = tOneTariq(c) || null; S.matn = c.ref === 'ty' ? 'tayyiba' : 'shatibiyya'; };
  const back = () => Object.assign(S, sv);
  let p1 = res.R.p1, p2 = Math.min(res.R.p2, p1 + 23);
  const pages = []; for (let p = p1; p <= p2; p++) pages.push(p);
  swap(); const glyph = MUSHAF().glyph, r = RW(); back();
  const datas = await Promise.all(pages.map(pageData));
  await Promise.all([glyph ? Promise.all(pages.map(pageFont)) : document.fonts.load(`20px 'rw-${r.font}'`, 'بسم'),
    document.fonts.load('20px "quran-common"', 'header'), document.fonts.load('20px "surah-name-v2"', 'surah001')]);
  if (my !== T.seq) return;
  for (const md of res.mawadi) for (const k of md.sp.keys) spanOf.set(k, md.sp);
  const keep = datas.filter(d => d && d.l.some(L => (L.k || []).some(w => w.k && inR(w.k, res.R))));
  swap(); const html = keep.map(d => pageHTML(d, glyph)).join(''); back();
  el.innerHTML = html + (res.R.p2 > p2 ? `<p class="note">يُعرض من المصحف أول ${ar(pages.length)} صفحة من المقطع.</p>` : '');
  el.classList.toggle('two', keep.length > 1 && innerWidth >= 1150);
  const shown = new Map(res.mawadi.map(md => [md.sp.id, md]));
  el.querySelectorAll('.w[data-k]').forEach(b => {
    const k = b.dataset.k;
    if (!inR(k, res.R)) { b.classList.add('out'); b.classList.remove('xf', 'xu'); return; }
    const sp = spanOf.get(k), md = sp && shown.get(sp.id);
    b.classList.remove('xf', 'xu', 'on');
    if (md) b.classList.add(md.kind.kind === 'farsh' ? 'xf' : 'xu');
  });
  el.querySelectorAll('.pg').forEach(fit);
}

// ——— الحفظ ومتابعة الختمة ———
function savedHTML() {
  const L = tLoad(TK.saved, []);
  if (!L.length) return '';
  return `<section class="tlist noprint"><h2>تحضيراتك المحفوظة</h2><ul class="tsaved">${L.map((x, i) =>
    `<li><a href="#t/${b64e(JSON.stringify(x.cfg))}">${esc(x.name)}</a> <span class="muted">${esc(x.label)}</span> <button class="lnk" data-del="${i}">حذف</button></li>`).join('')}</ul></section>`;
}
function khatmaHTML(c) {
  const L = tLoad(TK.khatma, []), who = selLabelT(c) + ' · ' + REF[c.ref].name;
  const mine = L.filter(x => x.who === who);
  if (!mine.length) return '';
  const pages = new Set(); for (const x of mine) for (let p = x.p1; p <= x.p2; p++) pages.add(p);
  return `<section class="tlist noprint"><h2>متابعة الختمة: ${esc(who)}</h2>
    <div class="tbar"><i style="width:${(pages.size / 604 * 100).toFixed(1)}%"></i></div>
    <p class="muted">قرأت ${ar(pages.size)} من ${ar(604)} صفحة. آخر ما سجّلت: ${mine.slice(-3).reverse().map(x => esc(x.seg) + ' (' + new Date(x.at).toLocaleDateString('ar') + ')').join('، ')}</p></section>`;
}
function tTools(c, res) {
  const v = id => document.getElementById(id);
  v('tQuiz').onclick = () => { T.quiz = !T.quiz; T.open.clear(); tRun(false); };
  v('tPrint').onclick = () => print();
  v('tPm').onchange = e => { c.pm = e.target.checked ? 1 : 0; tPersist(); $('#tMushaf').classList.toggle('noprint', !c.pm); };
  v('tSaveB').onclick = () => {
    const name = v('tName').value.trim() || segLabel(c);
    c.title = name;
    const L = tLoad(TK.saved, []).filter(x => x.name !== name);
    L.unshift({name, label: `${c.t === 'ifrad' ? 'إفراد' : 'جمع'} ${selLabelT(c)} · ${segLabel(c)}`, cfg: c, at: Date.now()});
    tSave(TK.saved, L.slice(0, 50)); tPersist(); toast('حُفظ في هذا المتصفح'); tRun(false);
  };
  v('tTeach').onclick = () => { v('tTeachBox').hidden = !v('tTeachBox').hidden; };
  v('tMsg').oninput = e => { c.msg = e.target.value; tPersist(); };
  v('tCopy').onclick = () => {
    c.title = v('tName').value.trim() || c.title;
    const url = `${location.origin}${location.pathname}#t/${b64e(JSON.stringify({...c, lesson: 1}))}`;
    navigator.clipboard.writeText(url).then(() => toast('نُسخ رابط الدرس'), () => { v('tTeachBox').insertAdjacentHTML('beforeend', `<p class="turl">${esc(url)}</p>`); });
  };
  v('tDone').onclick = () => {
    const L = tLoad(TK.khatma, []);
    L.push({who: selLabelT(c) + ' · ' + REF[c.ref].name, seg: segLabel(c), p1: res.R.p1, p2: res.R.p2, at: Date.now()});
    tSave(TK.khatma, L); toast('سُجّل في متابعة الختمة'); tRun(false);
  };
  document.querySelectorAll('#tahdir [data-del]').forEach(b => b.onclick = () => {
    const L = tLoad(TK.saved, []); L.splice(+b.dataset.del, 1); tSave(TK.saved, L); tRun(false);
  });
  document.querySelectorAll('#tahdir [data-rv]').forEach(b => b.onclick = () => { T.open.add(isNaN(b.dataset.rv) ? b.dataset.rv : +b.dataset.rv); tRun(false); });
  document.querySelectorAll('#tahdir .tnote').forEach(t => {
    const grow = () => { t.style.height = 'auto'; t.style.height = t.scrollHeight + 'px'; };
    grow(); t.oninput = () => { grow(); const v2 = t.value.trim(); if (v2) c.n[t.dataset.n] = t.value; else delete c.n[t.dataset.n]; tPersist(); };
  });
}

// ——— التشغيل ———
async function tRun(form = true) {
  const my = ++T.seq, c = T.cfg, root = $('#tahdir');
  if (!root.querySelector('.tah-form')) root.innerHTML = `<div class="tah"><aside class="tah-form noprint"></aside><div class="tah-out"></div></div>`;
  const y = scrollY;
  const res = await tCompute(c);
  if (my !== T.seq) return;
  T.res = res;
  if (form) { const f = root.querySelector('.tah-form'); f.innerHTML = `<h1>التحضير</h1>${tFormHTML(c)}`; tBind(f, c); }
  root.querySelector('.tah-out').innerHTML = tResultHTML(c, res);
  tTools(c, res);
  if (!form) scrollTo(0, y);
  tMushaf(c, res, my);
}
function renderTahdir(arg) {
  T.lesson = null;
  if (arg) {
    try { const x = JSON.parse(b64d(arg)); T.cfg = tFix(x); if (x.lesson) T.lesson = 1; } catch (e) { T.cfg = tFix(tLoad(TK.cur, {})); }
  } else T.cfg = tFix(tLoad(TK.cur, {}));
  if (!arg) tPersist();
  T.quiz = false; T.open.clear();
  $('#tahdir').innerHTML = '';
  document.title = 'التحضير — مكنز';
  tRun(true);
}
// الضغط على كلمة في مصحف المقطع ينقل إلى موضعها في القائمة
document.addEventListener('click', e => {
  const b = e.target.closest('#tMushaf .w[data-k]');
  if (!b) return;
  const sp = spanOf.get(b.dataset.k), el = sp && document.getElementById('md-' + sp.id);
  if (el) { el.scrollIntoView({behavior: 'smooth', block: 'center'}); el.classList.add('hl'); setTimeout(() => el.classList.remove('hl'), 1400); }
});
