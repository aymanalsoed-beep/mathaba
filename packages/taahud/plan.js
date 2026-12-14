// تعاهد: محرّك خطط الحفظ، مشترك بين القرآن (بأنصاف الأوجه) والمتون (بالأبيات).
// نُقل من خطة حفظ المتون في مكنز (sites/maknaz/web/hifz.js) وعُمِّم: الخطة تعمل على «وحدات» مرقّمة 1..N بترتيب الحفظ،
// والواجهة تحوّل الوحدات إلى أوجه وآيات أو أبيات.

// ——— المقاطع: [من، إلى] بأرقام الوحدات ———
export function merge(rs) {
  const o = [];
  for (const r of rs.filter((r) => r && r[0] <= r[1]).map((r) => [...r]).sort((p, q) => p[0] - q[0])) {
    const l = o[o.length - 1];
    if (l && r[0] <= l[1] + 1) l[1] = Math.max(l[1], r[1]); else o.push(r);
  }
  return o;
}
export const minus = (rs, cut) => {
  if (!cut) return rs;
  const o = [];
  for (const [x, y] of rs) {
    if (y < cut[0] || x > cut[1]) o.push([x, y]);
    else { if (x < cut[0]) o.push([x, cut[0] - 1]); if (y > cut[1]) o.push([cut[1] + 1, y]); }
  }
  return o;
};
export const inR = (rs, v) => rs.some(([x, y]) => v >= x && v <= y);
export const size = (rs) => (rs || []).reduce((t, [x, y]) => t + y - x + 1, 0);

// يأخذ من المقاطع rs مقدار amount وحدة بدءًا من أول وحدة >= from (ويعود إلى أولها إن جاوز آخرها)؛ يرجع [المأخوذ، التالي]
export function take(rs, from, amount) {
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
// c: a..b نطاق الحفظ، n مقدار اليوم، days أيام الحفظ (من الأحد)، start تاريخ البدء،
//    rk مقدار الربط (ru: 'd' بالأيام، 'u' بالوحدات)، rv مقدار المراجعة اليومية، rs أول المراجعة (0 = من أول المحفوظ)،
//    off ما يُفعل في غير أيام الحفظ ('rest' أو 'review')، pv المحفوظ السابق (مقاطع)، fin مقدار ختمة التثبيت بعد الإتمام (0 = بلا).
// الجديد: من حيث انتهى بالأمس بمقدار اليوم، ولا يدخل فيه محفوظ سابق.
// الربط: ما قبل الجديد مباشرة مما حُفظ (آخر كذا يومًا أو كذا وحدة).
// المراجعة: المحفوظ كله عدا الربط وجديد اليوم، بمقدارها كل يوم، تبدأ من rs وتدور عليه دورًا بعد دور.
export function build(c) {
  const rows = [], lessons = [], pv = merge(c.pv || []);
  let mem = c.a - 1, rp = c.rs || 1, fp = 1, guard = 0, lesson = 0;
  const d = new Date(c.start + 'T12:00:00');
  const memo = () => merge([...pv, mem >= c.a ? [c.a, mem] : null]);
  const rev = (pool, amount) => { const [r, nx] = take(pool, rp, amount); rp = nx; return r; };
  // مراجعة فقط (للحافظ): المحفوظ كله (pv، أو النطاق إن خلا) يُراجع بمقدار rv كل يوم دورًا بعد دور،
  // حتى تتم ختمة واحدة على الأقل ويجاوز التاريخ c.until (ليظهر ورد اليوم في المصحف)
  if (c.only) {
    const pool = pv.length ? pv : [[c.a, c.b]], total = size(pool), until = c.until ? new Date(c.until + 'T12:00:00') : d;
    let got = 0;
    while (guard++ < 4000) {
      const study = !!c.days[d.getDay()], date = new Date(d);
      d.setDate(d.getDate() + 1);
      if (!study && c.off !== 'review') continue;
      const r = rev(pool, c.rv || 2);
      rows.push({ date, rest: !study, rev: r, round: Math.floor(got / total) + 1 });
      got += size(r);
      if (got >= total && date >= until) break;
    }
    const perRound = Math.ceil(total / (c.rv || 2));
    return { rows, study: rows.length, end: null, perRound, total, cap: guard >= 4000 };
  }
  while (guard++ < 4000) {
    while (mem < c.b && inR(pv, mem + 1)) mem++;
    const study = !!c.days[d.getDay()], date = new Date(d);
    d.setDate(d.getDate() + 1);
    if (mem < c.b) {
      if (!study) {
        if (c.off === 'review') { const r = rev(memo(), c.rv || c.n * 3); if (r) rows.push({ date, rest: true, rev: r }); }
        continue;
      }
      const from = mem + 1;
      let to = from;
      while (to < c.b && to - from + 1 < c.n && !inR(pv, to + 1)) to++;
      const nw = [from, to], M = memo();
      let rb = null;
      if (c.rk) {
        const want = c.ru === 'u' ? c.rk
          : lessons.slice(-c.rk).reduce((t, l) => t + l[1] - l[0] + 1, 0) + Math.max(0, c.rk - lessons.length) * c.n;
        let x = from - 1, k = 0;
        while (x >= 1 && inR(M, x) && k < want) { x--; k++; }
        if (k) rb = [x + 1, from - 1];
      }
      const r = rev(minus(minus(M, rb), nw), c.rv);
      rows.push({ date, lesson: ++lesson, nw, rb, rev: r });
      lessons.push(nw); mem = to;
      continue;
    }
    if (!c.fin) break;
    if (!study) continue;
    const all = merge([...pv, [c.a, c.b]]);
    if (fp > all[all.length - 1][1]) break;
    const [f, nx] = take(all, fp, c.fin);
    rows.push({ date, fin: f }); fp = nx;
    if (nx === Infinity || nx <= f[0][0]) break;
  }
  return { rows, study: rows.filter((r) => r.nw).length, end: rows.length ? rows[rows.length - 1].date : null, cap: guard >= 4000 };
}

// ——— القرآن: الوحدة نصف وجه ———
// U: [[الصفحة، النصف (0 الوجه كله إن لم ينقسم، 1، 2)، سورة أول آية، أولها، سورة آخر آية، آخرها]] بترتيب المصحف
export function quranOrder(U, dir) {
  // الترتيب: نزولًا من الفاتحة، أو صعودًا من الناس (الأوجه من آخرها، ونصفا الوجه على ترتيبهما)
  if (dir !== 'up') return U.map((_, i) => i);
  const byPage = new Map();
  U.forEach((u, i) => { if (!byPage.has(u[0])) byPage.set(u[0], []); byPage.get(u[0]).push(i); });
  return [...byPage.keys()].sort((a, b) => b - a).flatMap((p) => byPage.get(p));
}
// الأوجه (نص مثل «١-٥٠، ٥٨٢-٦٠٤») إلى مقاطع بأرقام الوحدات في ترتيب الخطة
export function pagesToUnits(U, order, pageRanges) {
  const out = [];
  order.forEach((ui, k) => { if (inR(pageRanges, U[ui][0])) out.push([k + 1, k + 1]); });
  return merge(out);
}
export const firstUnitOfPage = (U, order, p) => { const k = order.findIndex((ui) => U[ui][0] >= p); return k < 0 ? 1 : k + 1; };

// ——— نص الأرقام ———
const AR = '٠١٢٣٤٥٦٧٨٩';
export const ar = (n) => String(n).replace(/\d/g, (d) => AR[+d]);
export const latin = (t) => String(t || '').replace(/[٠-٩]/g, (d) => '٠١٢٣٤٥٦٧٨٩'.indexOf(d)).replace(/[۰-۹]/g, (d) => '۰۱۲۳۴۵۶۷۸۹'.indexOf(d));
// «١-٤٠، ٦٠-٧٥» إلى مقاطع مرتبة مدمجة داخل 1..N
export function ranges(t, N) {
  const out = [];
  for (const part of latin(t).split(/[,،؛;\s]+/)) {
    const m = part.match(/^(\d+)(?:[-–—]+(\d+))?$/);
    if (!m) continue;
    let x = +m[1], y = +(m[2] || m[1]); if (x > y) [x, y] = [y, x];
    x = Math.max(1, x); y = Math.min(N, y);
    if (x <= y) out.push([x, y]);
  }
  return merge(out);
}

// خطة القرآن كاملة من إعداد الطالب (يستعملها جدول تعاهد ومصحفه): c بالأوجه، وU وحدات المصحف
export function quranPlan(U, c, today) {
  const order = quranOrder(U, c.dir);
  const only = c.mode === 'rev';
  const from = only ? 1 : Math.min(Math.max(1, +c.from || 1), 604), to = only ? 604 : Math.min(Math.max(from, +c.to || 604), 604);
  const rng = pagesToUnits(U, order, [[from, to]]);
  const pv = pagesToUnits(U, order, ranges(c.pv, 604));
  const rs = c.rs ? firstUnitOfPage(U, order, Math.min(Math.max(1, +c.rs), 604)) : 0;
  const until = today ? (() => { const d = new Date(today + 'T12:00:00'); d.setDate(d.getDate() + 30); return d.toISOString().slice(0, 10); })() : '';
  const st = { order, a: rng[0][0], b: rng[rng.length - 1][1], pv, rs, until, only };
  return { st, p: build({ ...c, ...st }) };
}
// مقاطع الخطة (بترتيبها) إلى قطع متصلة في المصحف: [[أول وحدة، آخر وحدة]] بأرقام وحدات المصحف
export function runs(rs, order) {
  const ids = [];
  for (const [x, y] of rs || []) for (let k = x; k <= y; k++) ids.push(order[k - 1]);
  ids.sort((p, q) => p - q);
  const out = [];
  for (const i of ids) { const l = out[out.length - 1]; if (l && i === l[1] + 1) l[1] = i; else out.push([i, i]); }
  return out;
}

// ——— الحفظ في المتصفح، مشترك بين صفحة تعاهد ومصحفه ———
export const todayStr = () => { const d = new Date(); return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`; };
export const defQ = () => ({ mode: 'hifz', dir: 'down', from: 1, to: 604, n: 2, rk: 5, ru: 'd', rv: 4, rs: '', pv: '', days: [1, 1, 1, 1, 1, 0, 1], off: 'rest', start: todayStr(), fin: 0, who: '' });
export const hash = (s) => { let h = 0; for (const ch of s) h = (h * 31 + ch.charCodeAt(0)) | 0; return (h >>> 0).toString(36); };
const loadJ = (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch { return d; } };
export const savedQ = () => ({ ...defQ(), ...loadJ('taahud.q', {}) });
export const hasQ = () => !!localStorage.getItem('taahud.q');
// علامات الإنجاز: {تاريخ: 1} لليوم كله، و{تاريخ:nw|rb|rev: 1} لكل جزء منه (من المصحف)
export const doneKey = (kind, c) => `taahud.done.${kind}.${hash(JSON.stringify({ ...c, who: '' }))}`;

// ——— المتون: الوحدة بيت، وV أبيات المتن [[رقم، صدر، عجز]] (وقد تقفز الأرقام في بعض النسخ) ———
export const defM = () => ({ m: '', from: 1, to: 0, n: 3, rk: 3, ru: 'd', rv: 10, rs: '', pv: '', days: [1, 1, 1, 1, 1, 0, 1], off: 'rest', start: todayStr(), fin: 0, who: '' });
export const savedM = () => ({ ...defM(), ...loadJ('taahud.m', {}) });
export const hasM = () => !!localStorage.getItem('taahud.m');
export const vOrd = (V, n) => { const k = V.findIndex((x) => x[0] >= n); return k < 0 ? V.length + 1 : k + 1; };
// [أول بيت رقمه >= x، آخر بيت رقمه <= y] بترتيبهما في المتن
export const vRange = (V, x, y) => { const a = vOrd(V, x); let b = a - 1; while (b < V.length && V[b][0] <= y) b++; return [a, b]; };
export function mSetup(c, V) {
  const N = V.length;
  const [a, b0] = vRange(V, c.from || V[0][0], c.to || V[N - 1][0]);
  const pv = ranges(c.pv, V[N - 1][0]).map(([x, y]) => vRange(V, x, y)).filter(([x, y]) => x <= y);
  return { a: Math.min(a, N), b: Math.max(Math.min(a, N), b0), pv, rs: c.rs ? Math.min(vOrd(V, +c.rs), N) : 0 };
}
