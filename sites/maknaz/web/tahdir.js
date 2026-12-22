'use strict';
// مكنز: تحضير القراءة على الشيوخ (إفرادًا وجمعًا، أصولًا وفرشًا).
// تعتمد على app.js (META، وpageHTML، وfit، وbaytHTML، وsrcIds، وlensSpan…) وعلى ملفات الخلاف نفسها.
// الإعداد كله في كائن واحد يُحفظ في المتصفح، ويُرسل رابطًا (وضع المعلم): #t/<إعداد مرمّز>
// طرق العرض ثلاث: قائمة الكلمات المخالفة، والمصحف بالمخالف وحده، و(في الجمع) عرض الجمع مقطعًا مقطعًا
// على طريقة كتب الجمع («إتحاف المهرة» و«فريدة الدهر»): المواضع مرقّمة، ثم القراءة بترتيبها ومن يندرج مع كل قارئ.

const REF = {
  sh: {name: 'الشاطبية', m: r => r.matn === 'shatibiyya' ? 'shatibiyya' : null},
  shd: {name: 'الشاطبية والدرة', m: r => r.matn},
  ty: {name: 'الطيبة', m: () => 'tayyiba'},
};
const SEGK = {ayat: 'آيات', page: 'صفحات', rub: 'ربع', hizb: 'حزب', juz: 'جزء'};
// أنواع الجمع كما في منظومة أنواع الجمع (عن «غنية الطلبة»)؛ والتناسب ترتيب للأوجه لا طريقة مستقلة
const JAM = {ghayth: 'غيث النفع', waqf: 'بالوقف', harf: 'بالحرف', jazari: 'ابن الجزري', ayah: 'بالآية', mutlaq: 'المطلق', shumus: 'الشموس النيرات'};
const JAM_NOTE = {
  ghayth: 'المقروء به اليوم: يقرأ للأول حتى الوقف، ثم يعطف من بعده من موضع خلافه إلى الوقف، الأقرب إلى الوقف فالأقرب، ويندرج مع كل قارئ من وافقه. ثم يبدأ المقطع التالي بالأول.',
  waqf: 'طريقة الشاميين: يقرأ للأول حتى الوقف، ثم يعيد المقطع من أوله لمن بعده بترتيبهم حتى يستوفي الخلاف.',
  harf: 'طريقة أكثر المصريين والمغاربة: يقرأ حتى كلمة الخلاف فيكررها لكل قارئ بترتيبه حتى يستوفيها، ثم يمضي (ويعيد ما يتم به المعنى).',
  jazari: 'جمع «الماهر المقتدر»: كغيث النفع، لكن المقطع التالي يبدأ بآخر من وقف عليه، لا بالأول.',
  ayah: 'يعيد الآية كاملة لكل قارئ بترتيبه؛ فتنفصل الآيات ويسلم من التركيب.',
  shumus: 'على طريقة «الشموس النيرات»: المقطع إلى الوقف، ويُكتب لكل قراءة سطر يبدأ من أول كلمة تخالف فيها السطرَ الذي قبله ويمضي إلى الوقف، وبعده من يقرأ به؛ ومن وافق غيره جُمع معه في سطره. وتتكرر الرواية بأوجهها (قالون بالإسكان ثم بالصلة).',
  mutlaq: 'يبدأ بمن شاء ويعطف من شاء بشرط حسن الوقف والأداء وعدم التركيب؛ ويُعرض هنا بترتيبك على طريقة غيث النفع.',
};
// علامات الوقف التي ينتهي عندها المقطع في عرض الجمع: صلى، قلى، ج، م (ولا المعانقة ولا السكت)
const T_WAQF = /[ۖۗۚۘ]/;
// كتب التحريرات المعتمدة في الخلاصة. وما أُدخل منها (TH_IN) تُسقط قيوده الأوجه الممتنعة من ترتيب القراءة (tReads)
const TAHRIR = {
  izmiri_umda: 'عمدة العرفان في تحرير أوجه القرآن — الإزميري (ت ١١٥٦هـ)',
  izmiri_ithaf: 'تحرير النشر (إتحاف البررة بما سكت عنه نشر العشرة) — الإزميري',
  mutawalli: 'الروض النضير في تحرير أوجه الكتاب المنير — المتولي (ت ١٣١٣هـ)',
  jamzuri: 'الفتح الرحماني شرح كنز المعاني — الجمزوري (ت ١٢٠٩هـ)',
};
const TH_IN = {izmiri_umda: 'umda'};  // مفتاح الكتاب في data/tahrirat/qiyud.json
const thOn = c => c.ref === 'ty' && c.th && TH_IN[c.thb];
const VIEW = {list: 'الكلمات المخالفة', mushaf: 'المصحف', jam: 'عرض الجمع'};
const T = {cfg: null, quiz: false, open: new Set(), lesson: null, seq: 0, res: null, kh: null};
const TK = {cur: 'maknaz.tahdir', saved: 'maknaz.tahdir.saved', khatma: 'maknaz.khatma', kh: 'maknaz.khatamat'};
const tdef = () => ({t: 'ifrad', ref: 'sh', r: [1], tq: null, seg: {k: 'rub', a: 1, b: 1}, m: 'ghayth', sb: 'waqf', v: null,
  f: 1, u: 1, ab: null, all: 0, pm: 1, n: {}, pick: {}, title: '', msg: '', th: 0, thb: null});

// ——— ترميز الإعداد في الرابط ———
const b64e = s => { const b = new TextEncoder().encode(s); let x = ''; for (const c of b) x += String.fromCharCode(c); return btoa(x).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, ''); };
const b64d = s => new TextDecoder().decode(Uint8Array.from(atob(s.replace(/-/g, '+').replace(/_/g, '/')), c => c.charCodeAt(0)));
const tLoad = (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch (e) { return d; } };
const tSave = (k, v) => localStorage.setItem(k, JSON.stringify(v));
function tFix(c) {
  c = {...tdef(), ...c};
  if (!REF[c.ref]) c.ref = 'sh';
  if (c.m === 'kalima') c.m = 'harf';
  if (!JAM[c.m]) c.m = 'ghayth';
  const ok = new Set(tRiwayat(c.ref).map(r => r.id));
  c.r = (c.r || []).filter(i => ok.has(i));
  if (!c.r.length) c.r = [tRiwayat(c.ref)[0].id];
  // الإفراد: راوٍ واحد، أو قارئ واحد براوييه
  if (c.t === 'ifrad') { const q = META.riwayat.find(r => r.id === c.r[0]).qari; c.r = c.r.filter(i => META.riwayat.find(r => r.id === i).qari === q); }
  if (!VIEW[c.v] || (c.v === 'jam' && c.r.length < 2 && !thOn(c))) c.v = c.t === 'jam' && c.r.length > 1 ? 'jam' : 'list';
  c.pick ||= {};
  return c;
}

// ——— الرواة والمراجع ———
const tRiwayat = ref => META.riwayat.filter(r => REF[ref].m(r));
const tSel = c => c.r.map(i => META.riwayat.find(r => r.id === i)).filter(Boolean).map(r => ({...r, m: REF[c.ref].m(r)}));
const tOneTariq = c => c.ref === 'ty' && c.r.length === 1 && c.tq;
function tLine(rid, id) { const t = META.turuq[rid] || [], out = []; let x = t.find(y => y.id === id); while (x) { out.push(x.id); x = t.find(y => y.id === x.parent); } return out; }
const tMatch = (a, r, c) => (a.rid === r.id || (a.level === 'qari' && a.who === r.qari)) &&
  (!(tOneTariq(c) && a.tid) || tLine(r.id, c.tq).includes(a.tid) || tLine(r.id, a.tid).includes(c.tq));
const tKind = sp => { const w = sp.wujuh.find(x => x.kind === 'farsh') || sp.wujuh[0]; return {kind: w.kind, bab: w.kind === 'farsh' ? null : w.bab}; };
const wLabel = w => w.desc || w.text;
// مجموعة الخلف: ما يختار فيه الطالب وجهًا للراوي. الأصل بابه كله (كميم الجمع لقالون)، والفرش كلمته
const khGroup = sp => { const k = tKind(sp); return k.kind === 'usul' ? 'b:' + k.bab : 's:' + sp.id; };
// أوجه الراوي في الموضع: من مصدر مرجعه («البدور» للشاطبية والدرة، «النشر» للطيبة)، فإن لم يُدخل الموضع منه فمن غيره.
// وإن اختار الطالب للراوي وجهًا من وجهيه في هذا الباب أو الكلمة اقتصر عليه
function tWujuh(sp, r, c, raw) {
  const ids = srcIds(r.m), entered = !lensSpan(sp, r.m).other;
  const ws = sp.wujuh.filter(w => w.attrs.some(a => tMatch(a, r, c) && (!entered || ids.includes(a.src))));
  const p = !raw && ws.length > 1 && c.pick[r.id]?.[khGroup(sp)];
  const f = p ? ws.filter(w => wLabel(w) === p) : ws;
  return f.length ? f : ws;
}
const tAttr = (w, r, c) => w.attrs.find(a => tMatch(a, r, c));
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

// ——— الحساب: مواضع المقطع وأوجه المختارين ———
async function tCompute(c) {
  const R = await tRange(c.seg), sel = tSel(c);
  const s1 = R.from[0], s2 = R.to ? R.to[0] : 114;
  const surahs = META.khilaf_surahs.filter(s => s >= s1 && s <= s2);
  const ds = {}, words = new Map(), ayahWords = new Map();
  for (let s = s1; s <= s2; s++) {
    const ay = await ayatOf(s);
    for (const x of ay?.a || []) {
      const ks = x.w.map(w => w[0]).filter(k => inR(k, R));
      if (ks.length) ayahWords.set(`${s}:${x.n}`, ks);
      for (const w of x.w) words.set(w[0], w[1]);
    }
  }
  for (const s of surahs) ds[s] = await khilafOf(s);
  const mawadi = [], abwabHere = new Set(), kh = {};  // kh: مجموعات الخلف لكل راوٍ في المقطع
  for (const s of surahs) {
    for (const sp of ds[s]?.spans || []) {
      // أصول الطيبة منفصلة عن أصول الشاطبية والدرة
      if (!sp.keys.some(k => inR(k, R)) || !usulOk(sp, c.ref === 'ty' ? 'tayyiba' : 'sd')) continue;
      const kd = tKind(sp);
      abwabHere.add(kd.kind === 'farsh' ? 'فرش' : kd.bab);
      if (kd.kind === 'farsh' ? !c.f : !(c.u && (!c.ab || c.ab.includes(kd.bab)))) continue;
      for (const r of sel) {
        const all = tWujuh(sp, r, c, true);
        if (all.length > 1) {
          const g = khGroup(sp), G = ((kh[r.id] ||= {})[g] ||= {key: g, label: kd.kind === 'usul' ? kd.bab : sp.keys.map(k => words.get(k) || k).join(' '), opts: []});
          for (const w of all) if (!G.opts.includes(wLabel(w))) G.opts.push(wLabel(w));
        }
      }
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
      mawadi.push({sp, d: ds[s], s: ss, a: aa, kind: kd, groups, read, missing, diff: offHafs || keys.size > 1, text: sp.keys.map(k => words.get(k) || k).join(' ')});
    }
  }
  mawadi.sort((x, y) => kcmp(kv(x.sp.keys[0]), kv(y.sp.keys[0])));
  tTaqyid(c, sel, mawadi, ds, words);
  const Q = thOn(c) ? (await getJSON('data/tahrirat/qiyud.json'))?.[TH_IN[c.thb]] : null;
  const segs = c.r.length > 1 || Q ? jamSegments(c, mawadi, ayahWords, words, Q) : [];
  return {R, sel, mawadi, segs, abwabHere, kh, words};
}

// ——— تقييد المتشابه: كلمة قريبة تشبهها ويختلف فيها المختارون عمّا هنا ———
// مثل «إني أمرت» (الزمر ١١: يفتحها نافع وأبو جعفر) و«إني أخاف» (الزمر ١٣: يفتحها معهما ابن كثير وأبو عمرو)
const TQ_NEAR = 10, TQ_YA = 3;
const tqNorm = t => { let x = (t || '').replace(/[\u064B-\u065F\u0670\u06D6-\u06ED\u0640]/g, '').replace(/[أإآٱ]/g, 'ا').replace(/ى/g, 'ي').replace(/ة/g, 'ه'); if (x.length > 3 && /^[وف]/.test(x)) x = x.slice(1); return x; };
function tqWho(sp, sel, c) {
  // لكل وجه غير وجه حفص: من يقرأ به من المختارين
  const m = new Map();
  for (const r of sel) for (const w of tWujuh(sp, r, c)) if (!w.hafs) { const k = w.desc || w.text; (m.get(k) || m.set(k, {w, rs: []}).get(k)).rs.push(r); }
  return [...m.values()];
}
const tqSig = (who, sel) => sel.map(r => who.filter(g => g.rs.includes(r)).map(g => g.w.desc || g.w.text).sort().join('+')).join('|');
function tTaqyid(c, sel, mawadi, ds, words) {
  const textOf = sp => sp.keys.map(k => words.get(k) || '').join(' ');
  for (const md of mawadi) {
    const kd = md.kind, ya = kd.bab === 'ياءات الإضافة' || kd.bab === 'ياءات الزوائد';
    if (kd.kind !== 'farsh' && !ya) continue;
    const norm = tqNorm(textOf(md.sp)), mine = tqWho(md.sp, sel, c), sig = tqSig(mine, sel), out = [];
    for (const sp of ds[md.s]?.spans || []) {
      if (sp.id === md.sp.id || !usulOk(sp, c.ref === 'ty' ? 'tayyiba' : 'sd')) continue;
      const [s2, a2] = kv(sp.keys[0]), da = Math.abs(a2 - md.a), k2 = tKind(sp);
      if (da > TQ_NEAR) continue;
      const same = tqNorm(textOf(sp)) === norm, sameBab = ya && k2.bab === kd.bab && da <= TQ_YA;
      if (!same && !sameBab) continue;
      if (same && !sameBab && (k2.kind !== kd.kind || k2.bab !== kd.bab)) continue;  // أصل على الكلمة نفسها ليس نظيرًا لفرشها
      if (!same && sp.keys.join() === md.sp.keys.join()) continue;
      const who = tqWho(sp, sel, c);
      if (tqSig(who, sel) === sig) continue;
      // سياق الكلمة: هي وما بعدها
      const [ss, aa, ww] = kv(sp.keys[0]), next = words.get(`${ss}:${aa}:${ww + sp.keys.length}`);
      out.push({sp, s: s2, a: a2, text: textOf(sp) + (next ? ' ' + next : ''), who, same});
    }
    if (out.length) md.tq = out.sort((x, y) => Math.abs(x.a - md.a) - Math.abs(y.a - md.a)).slice(0, 3);
  }
}
function tqHTML(md, c) {
  if (!md.tq) return '';
  const names = rs => rs.map(r => esc(rwShort(r, c))).join('، ');
  return `<div class="tqy">${md.tq.map(t => `<p><b>قيّد:</b> وفي <a href="#w/${t.sp.keys[0]}" class="qt">${esc(t.text)}</a> <small class="muted">(${esc(surahName(t.s))} ${ar(t.a)})</small> ${
    t.who.length ? t.who.map(g => `${esc(g.w.desc || g.w.text)}: ${names(g.rs)}`).join('؛ ') + (sel => { const rest = sel.filter(r => !t.who.some(g => g.rs.some(x => x.id === r.id))); return rest.length ? `؛ و${names(rest)} كحفص` : ''; })(tSel(c))
    : 'يقرأ ' + (c.r.length > 1 ? 'المختارون' : esc(rwShort(tSel(c)[0], c))) + ' كحفص'}.</p>`).join('')}</div>`;
}

// ——— عرض الجمع ———
// المقاطع: الآية، أو ما بين علامات الوقف فيها (كما تُقسم كتب الجمع)؛ ولا يُعرض من المقاطع إلا ما فيه خلاف
// ——— التحريرات: إسقاط الأوجه الممتنعة ———
// قيود الكتاب (qiyud.json): لكل حكم «q» تراكيب ممتنعة، والتركيب شروط تجتمع: [باب، وجه] أو [كلمة، بعض وصف الوجه].
// يُسقط الوجه إذا اجتمعت شروط تركيب كلها في المقطع؛ فإن غاب عن المقطع موضع شرط منها بقي الوجه ولم يُسقط
const TH_MAX = c => c.r.length > 3 ? 4 : 12;  // ما يُعرض للراوي (ولكل من طريقي ورش) من الأوجه الصحيحة في المقطع
const plain = t => t.replace(/ٱ/g, 'ا').replace(/[\u064B-\u065F\u0670\u06D6-\u06ED\u0640]/g, '');
const TH_PRE = {'اللامات': 'اللام ', 'الراءات': 'الراء ', 'الإدغام الكبير': 'الكبير '};
const TH_TRY = 20000;    // حد التراكيب المفحوصة
const thWho = (r, who) => who === r.qari || (r.qari === 'خلف' && (who === 'خلف العاشر' || who === `${r.rawi} عن خلف العاشر`)) || who === `${r.rawi} عن ${GEN[r.qari] || r.qari}` || who === r.rawi || (r.rawi === 'ورش' && / عن ورش$/.test(who));
const ruleTitle = md => md.d.rules?.[md.sp.rule]?.title || '';
// طريق وجه ورش في الطيبة: من نص الإسناد، أو مما خصّ به «النشر» أحد الطريقين (٢/٤١ و٥١ و٥٥ و٦٢ و٩٣ و١١٢، ١/٣٩٧–٣٩٩)
function warshTq(md, w, r) {
  const n = [...new Set(w.attrs.filter(a => a.rid === r.id || (a.level === 'qari' && a.who === r.qari)).map(a => /الأزرق/.test(a.notes) ? 'الأزرق' : /الأصبهاني/.test(a.notes) ? 'الأصبهاني' : ''))];
  if (n.length === 1 && n[0]) return n[0];
  if (md.sp.marja !== 'tayyiba') return null;
  const t = ruleTitle(md), d = w.desc || '', b = md.kind.bab;
  if (/بالتقليل/.test(d) || (b === 'الراءات' && /بالترقيق/.test(d)) || (b === 'اللامات' && /بالتغليظ/.test(d))) return 'الأزرق';
  if (/بالفتح/.test(d) && /بعد الراء|قبل الراء|كافرين|بين راءين/.test(t)) return 'الأصبهاني';
  if (t === 'لئلا') return /بإبدال/.test(d) ? 'الأزرق' : 'الأصبهاني';
  if (/^ما سهّله الأصبهاني/.test(t)) return /بتسهيل/.test(d) ? 'الأصبهاني' : 'الأزرق';
  return null;
}
// ما يدل عليه الوجه في أبواب الشروط: «بقصر المنفصل والبدل» ← المنفصل قصر، والبدل قصر
function tAtoms(md, w) {
  const t = ruleTitle(md), d = w.desc || '', b = md.kind.bab, o = [];
  for (const m of d.matchAll(/(قصر|توسط|إشباع) (المنفصل|المتصل|البدل)(?: و(المتصل|البدل))?/g)) { o.push([m[2], m[1]]); if (m[3]) o.push([m[3], m[1]]); }
  if (/اللام والراء/.test(t)) o.push(['الغنة', /مع الغنة/.test(d) ? 'مع' : 'بلا']);
  if (b === 'الإدغام الكبير') o.push(['الكبير', /بالإظهار|بتحريك/.test(d) ? 'إظهار' : 'إدغام']);
  if (t === 'الهمز الساكن') o.push(['الهمز', /بتحقيق/.test(d) ? 'تحقيق' : 'إبدال']);
  if (b === 'نقل حركة الهمزة إلى الساكن قبلها') {
    const k = /الموصول/.test(t) ? 'سكت الكلمة' : /لام التعريف|«الآن»/.test(t) ? 'سكت أل' : 'سكت المنفصل';
    if (/بالسكت|بلا سكت|ولا سكت/.test(d)) o.push([k, /بالسكت/.test(d) ? 'سكت' : 'ترك'], ['السكت', /بالسكت/.test(d) ? 'سكت' : 'ترك']);
  }
  return o;
}
// أوجه الراوي الصحيحة في المقطع. ما اتفقت أوجهه في الباب سُوّي بينه (المنفصل كله على مرتبة، وذوات الياء كلها بوجه)،
// إلا كلمتين فرّق بينهما حكم واحد («طلقتم» و«ظلم»)؛ ولا يُخلط طريق الأزرق بالأصبهاني
function tReads(c, r, mds, Q) {
  const rules = Q.filter(q => q.who.some(w => thWho(r, w)));
  let tqs = [null];
  if (r.rawi === 'ورش') { const line = tOneTariq(c) ? tLine(r.id, c.tq).map(i => META.turuq[r.id].find(x => x.id === i).name) : null; tqs = ['الأزرق', 'الأصبهاني'].filter(t => !line || line.includes(t)); }
  const reads = [], drop = new Map();
  let rest = 0;
  for (const tq of tqs) {
    const here = rules.filter(q => q.who.some(w => thWho(r, w) && (!tq || !/ عن ورش$/.test(w) || w.startsWith(tq))));
    const per = mds.map(md => { const l = md.read.find(x => x.r.id === r.id).ws, f = tq ? l.filter(w => { const t = warshTq(md, w, r); return !t || t === tq; }) : l; return f.length ? f : l.some(w => w.hafs) ? l.filter(w => w.hafs) : l; });  // ما لم يُنسب إلى الطريق ففيه كالجماعة
    const G = [], gkey = per.map((l, j) => l.length < 2 ? null : [mds[j].kind.kind === 'farsh' ? tqNorm(mds[j].text) : mds[j].kind.bab, l.map(wLabel).sort().join('|')].join('#'));
    const split = new Set();
    for (const q of here) {
      const js = [...new Set(q.q.flat().map(x => x[0]).filter(k => /^\d/.test(k)))].flatMap(k => mds.map((md, j) => gkey[j] && md.sp.keys[0] === k ? j : -1).filter(j => j >= 0));
      js.forEach(j => { if (js.some(i => i !== j && gkey[i] === gkey[j])) split.add(j); });
    }
    mds.forEach((md, j) => {
      if (per[j].length < 2) return;
      const ls = [...new Set(per[j].map(wLabel))], own = split.has(j), farsh = md.kind.kind === 'farsh';
      if (ls.length < 2) return;
      const g = gkey[j] + (own ? '#' + tqNorm(md.text) : '');  // والكلمة المكررة في المقطع بوجه واحد
      let x = G.find(y => y.g === g);
      if (!x) G.push(x = {g, bab: md.kind.bab, opts: ls, js: [], name: farsh || own ? plain(md.text) : ''});
      x.js.push(j);
    });
    const base = per.map(l => l.length === 1 || new Set(l.map(wLabel)).size < 2 ? l : null);
    // موضع الشرط: كلمة في المقطع لأحد أوجهها هذا الوصف
    const at = new Map();
    for (const q of here) for (const cb of q.q) for (const [k, v] of cb) if (/^\d/.test(k)) at.set(k + v, mds.findIndex(md => md.sp.keys.includes(k) && md.sp.wujuh.some(w => wLabel(w).includes(v))));
    const ok = here.filter(q => q.all || (kcmp([...q.from, 0], [mds[0].s, mds[0].a, 0]) <= 0 && kcmp([...q.to, 0], [mds[0].s, mds[0].a, 0]) >= 0));
    const judge = ws => {
      const A = {}, one = {};  // A: ما له فيه خلف، وone: ما هو وجه واحد، فلا يُحكم به إلا إن لم يوجد الأول
      for (let j = 0; j < mds.length; j++) {
        if (ws[j].length !== 1) continue;
        for (const [k, v] of tAtoms(mds[j], ws[j][0])) {
          if (base[j]) { (one[k] ||= new Set()).add(v); continue; }
          // تركيب بين مرتبتين في باب واحد. والإدغام الكبير لرويس كلمات بأعيانها، فلا يُسوّى
          if (A[k] && A[k] !== v && k !== 'السكت' && !(k === 'الكبير' && r.qari !== 'أبو عمرو')) return 'x';
          A[k] = k === 'السكت' && A[k] === 'سكت' ? 'سكت' : v;
        }
      }
      // السكت مراتب: أل وشيء، ثم المنفصل معهما، ثم المطلق (الطيبة ٢٣٥–٢٣٦)
      const s = k => A['سكت ' + k];
      if ((s('المنفصل') === 'سكت' && s('أل') === 'ترك') || (s('الكلمة') === 'سكت' && (s('المنفصل') === 'ترك' || s('أل') === 'ترك'))) return 'x';
      const is = ([k, v]) => /^\d/.test(k) ? at.get(k + v) >= 0 && ws[at.get(k + v)].every(w => wLabel(w).includes(v))
        : A[k] ? A[k] === v : one[k]?.size === 1 && one[k].has(v);
      return ok.find(q => q.q.some(cb => cb.every(is))) || null;
    };
    let n = 0, shown = 0;
    const seen = new Set();
    const walk = (i, cb) => {
      if (n >= TH_TRY) return;
      if (i < G.length) { for (const o of G[i].opts) walk(i + 1, [...cb, o]); return; }
      n++;
      const ws = per.map((l, j) => { if (base[j]) return l; const g = G.findIndex(x => x.js.includes(j)); return l.filter(w => wLabel(w) === cb[g]); });
      const why = judge(ws);
      if (why === 'x') return;
      if (why) { drop.set(why, (drop.get(why) || 0) + 1); return; }
      if (shown >= TH_MAX(c)) { rest++; return; }
      const short = o => o.replace(/ \([^)]*\)/g, ''), tag = [...new Set(cb.map((o, k) => (G[k].name ? `«${G[k].name}» ` : '') + (TH_PRE[G[k].bab] || '') + short(o)))];
      const vec = ws.map(l => l.map(w => w.id).join('|')), id = vec.join(';');
      if (seen.has(id)) return;
      seen.add(id); shown++;
      reads.push({r, ws, vec, tag: [tq && tqs.length > 1 ? 'طريق ' + tq : '', ...tag].filter(Boolean).join('، ')});
    };
    walk(0, []);
    if (!shown) reads.push({r, ws: per, vec: per.map(l => l.map(w => w.id).join('|')), tag: tq && tqs.length > 1 ? 'طريق ' + tq : ''});  // لا يبقى راوٍ بلا قراءة
  }
  return {reads, drop: [...drop].map(([q, n]) => ({r, q, n})), rest};
}
// ما أُسقط في المقطع وسببه من الكتاب، وتعقيب المحقق على الموضع إن وُجد
function thDropHTML(c, S) {
  if (!S.drop) return '';
  const rest = S.rest.map(x => `بقي لـ${esc(rwShort(x.r, c))} ${ar(x.n)} من الأوجه الصحيحة لم تُعرض`).join('؛ ');
  const notes = new Set(S.drop.filter(x => !x.q.all).flatMap(x => (x.q.notes || []).map(n => n.text)));
  let h = '';
  if (S.drop.length) h += `<details class="th thx"><summary><b>أُسقط بالتحرير</b> <small class="muted">${ar(S.drop.reduce((n, x) => n + x.n, 0))}</small></summary>
    <ul class="thr">${S.drop.map(({r, q, n}) => `<li><b>${esc(rwShort(r, c))}</b>، ${n === 1 ? 'وجه واحد' : n === 2 ? 'وجهان' : ar(n) + (n < 11 ? ' أوجه' : ' وجهًا')}: ${esc(q.who.join('، '))} (${TH_KIND[q.kind]}): ${esc(q.text)}
      <a class="lnk" href="#a/${q.from[0]}/${q.from[1]}">${esc(surahName(q.from[0]))} ${ar(q.from[1])}</a></li>`).join('')}</ul>${notes.size ? `<div class="thn"><b>تعقيب الزيات في حاشيته على هذا الموضع:</b>${[...notes].map(t => `<div>${esc(t)}</div>`).join('')}</div>` : ''}</details>`;
  return h + (rest ? `<p class="note">${rest}. اختر من «الأوجه» ما تقرأ به ليقلّ العدد.</p>` : '');
}
function jamSegments(c, mawadi, ayahWords, words, Q) {
  const byWaqf = c.sb === 'waqf' && c.m !== 'ayah';
  const segs = [];
  for (const [ak, ks] of ayahWords) {
    let cur = [];
    const parts = [];
    ks.forEach((k, i) => { cur.push(k); if ((byWaqf && T_WAQF.test(words.get(k) || '') && i < ks.length - 1) || i === ks.length - 1) { parts.push(cur); cur = []; } });
    const [s, a] = ak.split(':').map(Number);
    for (const p of parts) {
      const set = new Set(p), mds = mawadi.filter(md => set.has(md.sp.keys[0]));
      segs.push({s, a, keys: p, mds, end: p[p.length - 1] === ks[ks.length - 1]});
    }
  }
  // القراءات: كل راوٍ، وإن بقي له خلف في المقطع فلكل وجه قراءة (قالون بالصلة، قالون بالإسكان)
  const sel = tSel(c);
  let last = null;  // لجمع ابن الجزري: آخر من وقف عليه
  for (const S of segs) {
    if (!S.mds.length) continue;
    const reads = [];
    if (Q) { S.drop = []; S.rest = []; }
    for (const r of sel) {
      if (Q) { const x = tReads(c, r, S.mds, Q); reads.push(...x.reads); S.drop.push(...x.drop); if (x.rest) S.rest.push({r, n: x.rest}); continue; }
      const per = S.mds.map(md => md.read.find(x => x.r.id === r.id).ws);
      // مجموعات الخلف الباقية في هذا المقطع، ولكل مجموعة أوجهها؛ والقراءات حاصل اختياراتها (أربع على الأكثر)
      const G = [];
      S.mds.forEach((md, j) => { if (per[j].length > 1) { const g = khGroup(md.sp); let x = G.find(y => y.g === g); if (!x) G.push(x = {g, opts: []}); for (const w of per[j]) if (!x.opts.includes(wLabel(w))) x.opts.push(wLabel(w)); } });
      let combos = [[]];
      for (const x of G) combos = combos.flatMap(cb => x.opts.map(o => [...cb, o])).slice(0, 4);
      for (const cb of combos) {
        const pick = Object.fromEntries(G.map((x, i) => [x.g, cb[i]]));
        const ws = per.map((l, j) => { if (l.length < 2) return l; const p = pick[khGroup(S.mds[j].sp)]; const f = l.filter(w => wLabel(w) === p); return f.length ? f : l; });
        reads.push({r, ws, vec: ws.map(l => l.map(w => w.id).join('|')), tag: cb.join('، ')});
      }
    }
    // القراءات المتطابقة تندرج في أسبقها
    const uniq = [];
    for (const x of reads) { const u = uniq.find(y => y.vec.join(';') === x.vec.join(';')); if (u) u.with.push(x); else uniq.push({...x, with: []}); }
    let order = uniq;
    if (c.m === 'jazari' && last) { const i = order.findIndex(x => x.r.id === last.r.id && x.tag === last.tag); if (i > 0) order = [order[i], ...order.slice(0, i), ...order.slice(i + 1)]; }
    S.steps = jamSteps(c, order, S.mds.length);
    S.reads = uniq;
    last = S.steps[S.steps.length - 1]?.x || null;
  }
  return segs;
}
// خطوات القراءة في المقطع: الأول يقرأ كله، ثم لكل قراءة موضع العطف (أول موضع تخالف فيه ما قُرئ)؛
// في غيث النفع وابن الجزري والمطلق: الأقرب إلى الوقف فالأقرب، وفي الوقف والآية: من أول المقطع بالترتيب
function jamSteps(c, order, n) {
  if (!order.length) return [];
  const steps = [{x: order[0], from: 0, diff: []}], done = [order[0]], left = order.slice(1);
  const firstDiff = (a, b) => { for (let j = 0; j < n; j++) if (a.vec[j] !== b.vec[j]) return j; return n; };
  if (c.m === 'shumus') {
    for (let i = 1; i < order.length; i++) {
      const x = order[i], ref = order[i - 1], from = firstDiff(x, ref), diff = [];
      for (let j = from; j < n; j++) if (x.vec[j] !== ref.vec[j]) diff.push(j);
      steps.push({x, from, diff, ref});
    }
    return steps;
  }
  while (left.length) {
    let pick = 0, from = 0;
    if (['ghayth', 'jazari', 'mutlaq'].includes(c.m)) {
      let best = -1;
      left.forEach((x, i) => { const f = Math.max(...done.map(d => firstDiff(x, d))); if (f > best) { best = f; pick = i; } });
      from = best;
    }
    const x = left.splice(pick, 1)[0];
    const ref = done.reduce((b, d) => firstDiff(x, d) > firstDiff(x, b) ? d : b, done[0]);
    const diff = []; for (let j = from; j < n; j++) if (x.vec[j] !== ref.vec[j]) diff.push(j);
    steps.push({x, from, diff, ref});
    done.push(x);
  }
  return steps;
}
const readName = (x, c) => rwShort(x.r, c) + (x.tag ? ` (${x.tag})` : '');
// سطور «الشموس النيرات»: نص المقطع من موضع العطف إلى الوقف بقراءة السطر، والكلمات المختلف فيها ملوّنة، ثم القراء
function shumusHTML(c, res, S) {
  // لكل كلمة: موضع الفرش الذي يبدأ بها، وموضع الأصل (ميم الجمع كلمتان: الميم وما بعدها، فتؤخذ الأولى)
  const F = new Map(), U = new Map(), skip = new Set();
  S.mds.forEach((md, j) => { const k = md.sp.keys[0]; if (md.kind.kind === 'farsh') { F.set(k, j); md.sp.keys.slice(1).forEach(x => skip.add(x)); } else U.set(k, j); });
  const hide = T.quiz && !S.mds.every(md => T.open.has(md.sp.id));
  const silah = t => t.replace(/\u0645\u06E1$/, '\u0645\u064F\u0648');
  const line = (st, i) => {
    const x = st.x, start = i ? Math.max(0, S.keys.indexOf(S.mds[st.from]?.sp.keys[0])) : 0;
    const ws = [];
    for (const k of S.keys.slice(start)) {
      if (skip.has(k)) continue;
      const jf = F.get(k), ju = U.get(k);
      if (jf === undefined && ju === undefined) { ws.push(esc(res.words.get(k) || '')); continue; }
      let ts = jf !== undefined ? x.ws[jf].map(w => w.text || S.mds[jf].text) : [res.words.get(k) || ''];
      let off = jf !== undefined && x.ws[jf].some(w => !w.hafs), kind = off ? 'f' : '';
      if (ju !== undefined) {
        const lu = x.ws[ju];
        if (lu.some(w => !w.hafs)) {
          const forms = lu.map(w => w.hafs ? null : (w.text || '').split(' ')[0]);
          ts = ts.flatMap(t => forms.map(f => f === null ? t : (jf !== undefined ? silah(t) : f)));
          if (!off) kind = 'u';
          off = true;
        }
      }
      const ch = st.diff.includes(jf) || st.diff.includes(ju);
      ws.push(`<span class="sw${off ? ' ' + kind : ''}${ch ? ' ch' : ''}">${esc([...new Set(ts)].join(' / '))}</span>`);
    }
    return `<li><span class="qt">${ws.join(' ')}</span><b class="who">: ${hide ? '…' : whoNames([x, ...x.with], c)}.</b></li>`;
  };
  return `<ol class="tshumus">${S.steps.map(line).join('')}</ol>` + (hide ? `<button class="btn o reveal" data-rvs="${S.mds.map(md => md.sp.id).join(',')}">اكشف</button>` : '');
}
// أسماء السطر: إذا اجتمع راويا قارئ بلا وجه مخصوص ذُكر القارئ
function whoNames(xs, c) {
  const out = [], used = new Set();
  for (const x of xs) {
    if (used.has(x)) continue;
    const mates = META.riwayat.filter(r => r.qari === x.r.qari);
    const both = !x.tag && mates.length > 1 && mates.every(m => xs.some(y => y.r.id === m.id && !y.tag));
    if (both) { xs.filter(y => y.r.qari === x.r.qari && !y.tag).forEach(y => used.add(y)); out.push(x.r.qari); }
    else { used.add(x); out.push(readName(x, c)); }
  }
  return out.map(esc).join('، ');
}
function jamHTML(c, res) {
  const segs = res.segs.filter(S => S.mds.length);
  if (!segs.length) return '';
  let h = `<p class="note">${c.r.length > 1 ? esc(JAM_NOTE[c.m]) : 'أوجه الراوي في كل مقطع مرتبة: يقرأ بالأول، ثم يعطف ما بعده من موضع خلافه.'}</p>`, n = 0;
  for (const S of segs) {
    const words = S.keys.map(k => res.words.get(k) || '').join(' ');
    const ws = S.mds.map(md => md.groups.map(g => g.w));
    h += `<div class="tseg-j"><h3><span class="qt">${esc(words)}</span> <small class="muted">${esc(surahName(S.s))} ${ar(S.a)}${S.end ? '' : ' (إلى الوقف)'}</small></h3>
      <div class="tsharh"><b>المواضع:</b> ${S.mds.map((md, j) => `<span class="tpos"><i>${ar(j + 1)}</i> <span class="qt">${esc(md.text)}</span>: ${md.groups.map(g =>
        `${esc(wLabel(g.w))} <small>(${g.rs.map(x => esc(rwShort(x.r, c)) + (x.khulf ? ' بخلف' : '')).join('، ')})</small>`).join(' · ')} <span class="tag ${md.kind.kind === 'farsh' ? 'f' : 'u'}">${md.kind.kind === 'farsh' ? 'فرش' : esc(md.kind.bab || 'أصل')}</span>${T.quiz ? '' : tqHTML(md, c)}</span>`).join('')}</div>`;
    if (c.m === 'shumus') {
      h += shumusHTML(c, res, S);
    } else if (c.m === 'harf') {
      h += `<ol class="tsteps">${S.mds.map(md => `<li><b class="qt">${esc(md.text)}</b>: ${md.groups.map(g => `${esc(g.rs.map(x => rwShort(x.r, c)).join('، '))} ${T.quiz && !T.open.has(md.sp.id) ? '…' : '<span class="qt">' + esc(g.w.text) + '</span>'}`).join('؛ ثم ')}</li>`).join('')}</ol>`;
    } else if (S.steps.length < 2) {
      h += `<p class="tstep1"><b>${esc(readName(S.steps[0].x, c))}</b>${c.r.length > 1 ? ' ومعه كل المختارين' : ': وجه واحد'}.</p>`;
    } else {
      const hide = T.quiz && !S.mds.every(md => T.open.has(md.sp.id));
      h += `<ol class="tsteps">${S.steps.map((st, i) => {
        const x = st.x, w = x.with.length ? ` <span class="muted">واندرج: ${x.with.map(y => esc(readName(y, c))).join('، ')}</span>` : '';
        if (!i) return `<li><b>${esc(readName(x, c))}</b>${w}</li>`;
        const back = c.m === 'waqf' || c.m === 'ayah' ? 'يعيد المقطع' : `يعطف من <span class="qt">${esc(S.mds[st.from]?.text || '')}</span>`;
        const what = hide ? '…' : st.diff.map(j => `<span class="qt">${esc(x.ws[j].map(v => v.text).join(' / '))}</span> <small>(${esc(x.ws[j].map(wLabel).join(' / '))})</small>`).join('، ');
        return `<li><b>${esc(readName(x, c))}</b> <span class="muted">${back}:</span> ${what}${w}</li>`;
      }).join('')}</ol>`;
      if (hide) h += `<button class="btn o reveal" data-rvs="${S.mds.map(md => md.sp.id).join(',')}">اكشف</button>`;
    }
    h += thDropHTML(c, S) + '</div>';
    n++;
  }
  return h;
}

// ——— الواجهة: الاختيارات ———
function tFormHTML(c, res) {
  const rs = tRiwayat(c.ref), qurra = [];
  for (const r of rs) { let q = qurra.find(x => x.name === r.qari); if (!q) qurra.push(q = {name: r.qari, rs: []}); q.rs.push(r); }
  const sel = tSel(c);
  let n = 0; const N = () => ar(++n);
  let h = `<div class="tcard"><h3><span class="n">${N()}</span>النوع</h3><div class="tseg">
      <button data-t="ifrad" class="${c.t === 'ifrad' ? 'on' : ''}">إفراد<small>قارئ أو راوٍ أو طريق</small></button>
      <button data-t="jam" class="${c.t === 'jam' ? 'on' : ''}">جمع<small>روايتان فأكثر، السبع، العشر</small></button></div></div>
    <div class="tcard"><h3><span class="n">${N()}</span>المرجع</h3><div class="tseg">${Object.entries(REF).map(([k, v]) =>
      `<button data-ref="${k}" class="${c.ref === k ? 'on' : ''}">${v.name}</button>`).join('')}</div>
      <p class="note">${c.ref === 'ty' ? 'الأوجه من «النشر»، وما لم يُدخل منه بعدُ يُعرض من «البدور الزاهرة» مع التنبيه.' : 'الأوجه من «البدور الزاهرة» للقاضي، والشاهد من ' + (c.ref === 'sh' ? 'الشاطبية' : 'الشاطبية والدرة') + '.'}</p></div>
    <div class="tcard"><h3><span class="n">${N()}</span>${c.t === 'ifrad' ? 'القارئ أو الراوي' : 'الرواة'}</h3>
      ${c.t === 'jam' ? `<div class="tpre"><span class="muted">اختيار سريع:</span>
        <button data-pre="7">السبع</button>${c.ref !== 'sh' ? '<button data-pre="10">العشر</button>' : ''}<button data-pre="0">إلغاء الكل</button></div>` : ''}
      <div class="pick tpick">${qurra.map(q => `<div class="pq"><button type="button" class="qb${q.rs.every(r => c.r.includes(r.id)) ? ' on' : q.rs.some(r => c.r.includes(r.id)) ? ' half' : ''}" data-tq="${esc(q.name)}">${esc(q.name)}</button>${q.rs.map(r =>
        `<button type="button" class="rb${c.r.includes(r.id) ? ' on' : ''}" data-tr="${r.id}">${esc(r.rawi)}</button>`).join('')}</div>`).join('')}</div>
      ${c.ref === 'ty' && c.r.length === 1 ? `<label class="tfl">الطريق<select id="tTq">${turuqOptions(c.r[0])}</select></label>` : ''}
      ${c.ref !== 'ty' ? `<p class="note">${c.ref === 'sh' ? 'طريق الشاطبية (التيسير للداني)' : 'طريق الشاطبية (التيسير)، وللثلاثة طريق الدرة (تحبير التيسير)'}؛ ولورش فيها طريق الأزرق.</p>` : ''}
    </div>`;
  // الأوجه: ما للراوي فيه وجهان في المقطع، يختار الطالب ما يقرأ به
  const khs = sel.filter(r => res?.kh[r.id]);
  if (khs.length) {
    h += `<div class="tcard"><h3><span class="n">${N()}</span>الأوجه</h3><p class="note">ما للراوي فيه أكثر من وجه في هذا المقطع: اختر ما تقرأ به، أو اتركه بالوجهين.</p>
      ${khs.map(r => `<div class="tkh"><b>${esc(rwShort(r, c))}</b>${Object.values(res.kh[r.id]).map(G => `<label class="tfl">${esc(G.label)}<select data-pk="${r.id}" data-g="${esc(G.key)}">
        <option value="">${G.opts.length > 2 ? 'الأوجه كلها' : 'الوجهان'}</option>${G.opts.map(o => `<option${c.pick[r.id]?.[G.key] === o ? ' selected' : ''}>${esc(o)}</option>`).join('')}</select></label>`).join('')}</div>`).join('')}</div>`;
  }
  if (c.t === 'jam') {
    h += `<div class="tcard"><h3><span class="n">${N()}</span>طريقة الجمع وترتيب الرواة</h3>
      <div class="tseg sm">${Object.entries(JAM).map(([k, v]) => `<button data-m="${k}" class="${c.m === k ? 'on' : ''}">${v}</button>`).join('')}</div>
      <p class="note">${JAM_NOTE[c.m]}</p>
      ${c.m !== 'ayah' && c.m !== 'harf' ? `<div class="tseg sm" style="margin-top:6px"><button data-sb="waqf" class="${c.sb === 'waqf' ? 'on' : ''}">المقطع إلى علامة الوقف</button><button data-sb="ayah" class="${c.sb === 'ayah' ? 'on' : ''}">المقطع الآية كاملة</button></div>` : ''}
      <label class="tchk"><input type="checkbox" disabled> التناسب: الأدنى ثم الأعلى (القصر ثم المد، الفتح ثم التقليل ثم الإمالة) <span class="muted">حين تُدخل أبوابها</span></label>
      <p class="muted" style="margin:10px 0 4px">رتّب الرواة كما يقدّمهم شيخك:</p>
      <ol class="tord">${sel.map((r, i) => `<li><span>${esc(rwShort(r, {r: [1, 2]}))}</span><button data-up="${i}" ${i ? '' : 'disabled'} aria-label="قدّم">▲</button><button data-dn="${i}" ${i < sel.length - 1 ? '' : 'disabled'} aria-label="أخّر">▼</button><button data-rm="${r.id}" aria-label="احذف">×</button></li>`).join('')}</ol>
      <button class="lnk" data-reset>الترتيب المعهود (ترتيب الشاطبية والدرة)</button></div>`;
  }
  const s = c.seg;
  const opts = (k) => (META.div[k] || []).map((_, i) => `<option value="${i + 1}">${esc(divLabel(k, i + 1))}</option>`).join('');
  const sOpts = META.surahs.map(x => `<option value="${x.n}">${ar(x.n)}. ${esc(x.name)}</option>`).join('');
  h += `<div class="tcard"><h3><span class="n">${N()}</span>المقطع</h3>
    <div class="tseg sm">${Object.entries(SEGK).map(([k, v]) => `<button data-sk="${k}" class="${s.k === k ? 'on' : ''}">${v}</button>`).join('')}</div>
    <div class="trow">${s.k === 'ayat'
      ? `<label class="tfl">من سورة<select id="tS1">${sOpts}</select></label><label class="tfl">الآية<input id="tA1" type="number" min="1" value="${s.a[1]}"></label>
         <label class="tfl">إلى سورة<select id="tS2">${sOpts}</select></label><label class="tfl">الآية<input id="tA2" type="number" min="1" value="${s.b[1]}"></label>`
      : s.k === 'page'
      ? `<label class="tfl">من الصفحة<input id="tP1" type="number" min="1" max="604" value="${s.a}"></label><label class="tfl">إلى الصفحة<input id="tP2" type="number" min="1" max="604" value="${s.b}"></label>`
      : `<label class="tfl">من ال${SEGK[s.k]}<select id="tD1">${opts(s.k)}</select></label><label class="tfl">إلى ال${SEGK[s.k]}<select id="tD2">${opts(s.k)}</select></label>`}</div></div>`;
  const ab = META.abwab || [];
  h += `<div class="tcard"><h3><span class="n">${N()}</span>ما يُعرض</h3>
    <div class="tchk"><label><input type="checkbox" id="tF" ${c.f ? 'checked' : ''}> الفرش</label>
    <label><input type="checkbox" id="tU" ${c.u ? 'checked' : ''}> الأصول</label>
    <label><input type="checkbox" id="tAll" ${c.all ? 'checked' : ''}> وما وافق فيه المختارون حفصًا</label></div>
    ${c.u ? `<details class="tab"><summary>أبواب الأصول (${c.ab ? ar(c.ab.length) + ' مختارة' : 'كلها'})</summary><div class="tchk">${ab.map(b =>
      `<label class="${res && !res.abwabHere.has(b) ? 'dim' : ''}"><input type="checkbox" data-ab="${esc(b)}" ${!c.ab || c.ab.includes(b) ? 'checked' : ''}> ${esc(b)}</label>`).join('')}</div>
      <p class="note">الباهت ما لا مواضع له في المقطع بعدُ.</p></details>` : ''}
  </div>
  <div class="tcard"><h3><span class="n">${N()}</span>القراءة بالتحريرات</h3>
    <div class="tseg sm"><button data-th="0" class="${c.th ? '' : 'on'}">بلا تحرير</button><button data-th="1" class="${c.th ? 'on' : ''}">بالتحريرات</button></div>
    ${c.th ? `<label class="tfl">التحرير<select id="tThb"><option value="">اختر التحرير…</option>${Object.entries(TAHRIR).map(([k, v]) =>
      `<option value="${k}"${c.thb === k ? ' selected' : ''}>${esc(v)}</option>`).join('')}</select></label>
      <p class="note">${thOn(c) ? `تُسقط الأوجه الممتنعة من «${c.r.length > 1 ? 'عرض الجمع' : 'ترتيب الأوجه'}» ويُذكر سببها. والكتاب مُدخل كله، ويُطبَّق منه ما كانت أوجهه مُدخلة في مقطع واحد؛ وما شرطه في الوقف أو بين السورتين، أو خالف فيه المحشّي المؤلف، لا يُسقط به شيء.`
        : c.thb === 'izmiri_umda' ? 'هذا تحرير لأوجه الطيبة: اختر مرجع الطيبة ليُطبَّق.' : 'لم يُدخل من التحريرات إلا «عمدة العرفان» على مرجع الطيبة، فالأوجه هنا كلها معروضة.'}</p>` : ''}
  </div>`;
  return h;
}
function tBind(root, c) {
  const set = (fn) => { fn(); T.cfg = tFix(T.cfg); tPersist(); tRun(true); };
  root.querySelectorAll('[data-t]').forEach(b => b.onclick = () => set(() => { c.t = b.dataset.t; c.v = null; }));
  root.querySelectorAll('[data-ref]').forEach(b => b.onclick = () => set(() => { c.ref = b.dataset.ref; c.tq = null; }));
  root.querySelectorAll('[data-tr]').forEach(b => b.onclick = () => set(() => {
    const id = +b.dataset.tr; c.tq = null;
    if (c.t === 'ifrad') c.r = [id]; else c.r = c.r.includes(id) ? c.r.filter(x => x !== id) : [...c.r, id];
  }));
  root.querySelectorAll('[data-tq]').forEach(b => b.onclick = () => set(() => {
    const ids = tRiwayat(c.ref).filter(r => r.qari === b.dataset.tq).map(r => r.id), all = ids.every(i => c.r.includes(i));
    if (c.t === 'ifrad') c.r = ids;  // إفراد القارئ براوييه
    else c.r = all ? c.r.filter(i => !ids.includes(i)) : [...c.r, ...ids.filter(i => !c.r.includes(i))];
    c.tq = null;
  }));
  root.querySelectorAll('[data-pre]').forEach(b => b.onclick = () => set(() => {
    const n = +b.dataset.pre; c.tq = null;
    c.r = n === 0 ? [] : tRiwayat(c.ref).filter(r => n === 10 || r.matn === 'shatibiyya').map(r => r.id);
  }));
  root.querySelectorAll('[data-pk]').forEach(s => s.onchange = () => set(() => {
    const p = (c.pick[s.dataset.pk] ||= {});
    if (s.value) p[s.dataset.g] = s.value; else delete p[s.dataset.g];
  }));
  const tq = root.querySelector('#tTq');
  if (tq) { tq.value = c.tq || ''; tq.onchange = () => set(() => { c.tq = tq.value ? +tq.value : null; }); }
  root.querySelectorAll('[data-m]').forEach(b => b.onclick = () => set(() => { c.m = b.dataset.m; }));
  root.querySelectorAll('[data-sb]').forEach(b => b.onclick = () => set(() => { c.sb = b.dataset.sb; }));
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
  if (thb) thb.onchange = () => set(() => { c.thb = thb.value || null; if (thOn(c)) c.v = 'jam'; });
  v('#tF').onchange = e => set(() => { c.f = e.target.checked ? 1 : 0; });
  v('#tU').onchange = e => set(() => { c.u = e.target.checked ? 1 : 0; });
  v('#tAll').onchange = e => set(() => { c.all = e.target.checked ? 1 : 0; });
  root.querySelectorAll('[data-ab]').forEach(b => b.onchange = () => set(() => {
    const on = [...root.querySelectorAll('[data-ab]')].filter(x => x.checked).map(x => x.dataset.ab);
    c.ab = on.length === (META.abwab || []).length ? null : on;
  }));
}
function tPersist() { if (T.kh) KHT.set(T.kh, x => { x.cfg = khCfg(T.cfg); }); else tSave(TK.cur, T.cfg); }

// ——— الكلمات المخالفة ———
// في الإفراد براوٍ واحد: قراءته وحدها وما يقرأ به حفص؛ وفي غيره: كل وجه ومن يقرأ به من المختارين وحدهم
// (فإفراد ابن كثير يبيّن أن «السراط» لقنبل، وأن البزي موافق لحفص)
function readingHTML(md, c) {
  const one = c.r.length === 1, hafs = md.sp.wujuh.find(w => w.hafs);
  const gs = one ? md.groups.filter(g => g.rs.length) : md.groups;
  let h = gs.map(g => `<span class="trd${g.w.hafs ? ' hafs' : ''}"><span class="qt">${esc(g.w.text)}</span>${g.w.desc ? ` <small>${esc(g.w.desc)}</small>` : ''}${one ? (g.rs[0]?.khulf ? ' <small>بخلف</small>' : '') :
    ` <span class="who">${g.rs.map(x => `<span class="p">${esc(rwShort(x.r, c))}${x.khulf ? ' <small>بخلف</small>' : ''}</span>`).join('')}${g.w.hafs ? '<span class="tag">كحفص</span>' : ''}</span>`}</span>`).join('');
  if (one && hafs && !gs.some(g => g.w.id === hafs.id)) h += ` <span class="muted">وحفص: «${esc(hafs.text)}»</span>`;
  return h;
}
function detailHTML(md, c) {
  const sel = tSel(c), msrc = [...new Set(sel.map(r => META.matn[r.m]))];
  const vs = [...new Set(md.groups.flatMap(g => g.w.shawahid))].map(v => md.d.verses[v]).filter(b => b && msrc.includes(b.src));
  const texts = new Set();
  for (const g of md.groups) for (const x of g.rs) for (const at of g.w.attrs) if (tMatch(at, x.r, c) && at.text) texts.add(at.text);
  let h = '';
  if (md.missing.length) h += `<p class="note">لم يُدخل بعدُ وجه ${md.missing.map(r => esc(rwShort(r, c))).join(' ولا ')} في هذا الموضع.</p>`;
  if (c.ref === 'ty' && lensSpan(md.sp, 'tayyiba').other) h += `<p class="note">لم يُدخل هذا الموضع من «النشر» بعد؛ المعروض من «البدور الزاهرة».</p>`;
  h += vs.map(baytHTML).join('');
  for (const t of texts) {
    const x = md.d.texts[t], src = x && META.sources[x.src];
    if (x) h += `<details class="ibara"><summary>عبارة ${esc(src ? src.short || src.title : '')} ${x.vol ? 'ج' + arS(x.vol) + '/' : ''}ص${arS(x.page || '')}</summary><p>${esc(x.text)}</p></details>`;
  }
  return h + `<textarea class="tnote" data-n="${md.sp.id}" rows="1" placeholder="ملاحظتك أو ملاحظة الشيخ">${esc(c.n[md.sp.id] || '')}</textarea>`;
}
function listHTML(c, res) {
  return `<div class="tlst">${res.mawadi.map((md, i) => {
    const k = md.sp.keys[0], hid = T.quiz && !T.open.has(md.sp.id), kd = md.kind;
    return `<details class="tli" id="md-${md.sp.id}"><summary>
      <span class="no">${ar(i + 1)}</span>
      <span class="loc"><a href="#w/${k}" class="qt">${esc(md.text)}</a><small class="muted">${esc(surahName(md.s))} ${ar(md.a)}</small></span>
      <span class="rd">${hid ? `<button class="lnk" data-rv="${md.sp.id}">اكشف</button>` : readingHTML(md, c) + tqHTML(md, c)}</span>
      <span class="tag ${kd.kind === 'farsh' ? 'f' : 'u'}">${kd.kind === 'farsh' ? 'فرش' : esc(kd.bab || 'أصل')}</span></summary>
      <div class="tdet">${hid ? '' : detailHTML(md, c)}</div></details>`;
  }).join('')}</div>`;
}

// ——— النتيجة ———
// مقاطع «الشموس النيرات» على يوتيوب لأرباع المقطع (ملف web/shumus.json، أرسل روابطه أيمن)
async function tShumus(res) {
  const el = $('#tShm');
  if (!el) return;
  T.shm ||= await fetch('shumus.json').then(r => r.ok ? r.json() : null).catch(() => null);
  const S = T.shm, L = META.div?.rub || [];
  if (!S || !L.length) return;
  let i = 0, j = L.length - 1;
  L.forEach(([k], n) => { if (kcmp(kv(k), res.R.from) <= 0) i = n; if (res.R.to && kcmp(kv(k), res.R.to) < 0) j = n; });
  if (!res.R.to) j = L.length - 1;
  const yt = id => `https://www.youtube.com/watch?v=${id}`;
  const items = [];
  if (res.R.from[0] === 1 && S.fatiha) items.push(`<a href="${yt(S.fatiha)}" target="_blank" rel="noopener">الفاتحة</a>`);
  for (let n = i + 1; n <= j + 1 && items.length < 24; n++)
    items.push(S.rub[n] ? `<a href="${yt(S.rub[n])}" target="_blank" rel="noopener">الربع ${ar(n)}</a>` : `<span class="muted">الربع ${ar(n)} (غير متاح)</span>`);
  el.innerHTML = `<b>اسمع الجمع في «الشموس النيرات»</b> <small class="muted">(العشر الصغرى، يوتيوب)</small>: ${items.join(' · ')}${j + 1 - i > 24 ? ' …' : ''}`;
}
function tResultHTML(c, res) {
  const lesson = T.lesson ? `<div class="tlesson"><b>درس من شيخك${c.title ? ': ' + esc(c.title) : ''}</b>${c.msg ? `<p>${esc(c.msg)}</p>` : ''}</div>` : '';
  const picks = tSel(c).flatMap(r => Object.entries(c.pick[r.id] || {}).map(([g, o]) => `${rwShort(r, c)}: ${g.startsWith('b:') ? g.slice(2) + ' ' : ''}${o}`));
  let h = `${lesson}${khBanner()}<div class="tsum"><h2>${c.t === 'ifrad' ? 'إفراد' : 'جمع ' + JAM[c.m]} ${esc(selLabelT(c))}</h2>
    <p class="muted">${esc(REF[c.ref].name)} · ${esc(segLabel(c))} · ${[c.f && 'الفرش', c.u && (c.ab ? 'الأصول (' + c.ab.join('، ') + ')' : 'الأصول')].filter(Boolean).join(' و') || 'لا شيء'}</p>
    ${picks.length ? `<p class="muted">الأوجه المختارة: ${esc(picks.join('؛ '))}</p>` : ''}
    ${c.th ? `<p class="muted">${c.thb ? 'بتحرير ' + esc(TAHRIR[c.thb]) + (thOn(c) ? '' : ' (لا يُطبَّق هنا)') : 'بالتحريرات: لم يُختر تحرير بعد'}</p>` : ''}
    ${c.r.length > 1 ? `<p class="muted">ترتيب الأداء: ${tSel(c).map((r, i) => ar(i + 1) + '. ' + esc(rwShort(r, c))).join(' ')}</p>` : ''}</div>
    <p id="tShm" class="tshm noprint"></p>
    <div class="ttools">
      <div class="tseg sm tview">${Object.entries(VIEW).filter(([k]) => k !== 'jam' || c.r.length > 1 || thOn(c)).map(([k, v]) => `<button data-v="${k}" class="${c.v === k ? 'on' : ''}">${k === 'jam' && c.r.length < 2 ? 'ترتيب الأوجه' : v}</button>`).join('')}</div>
      <button class="btn${T.quiz ? '' : ' o'}" id="tQuiz">${T.quiz ? 'أظهر كل الأوجه' : 'اختبرني'}</button>
      <button class="btn o" id="tPrint">طباعة أو PDF</button>
      <span class="tsave"><input id="tName" placeholder="اسم التحضير" value="${esc(c.title || '')}"><button class="btn o" id="tSaveB">حفظ</button></span>
      <button class="btn o" id="tTeach">وضع المعلم: رابط الدرس</button>
      ${T.kh ? '<button class="btn" id="tDone">قرأته على الشيخ: سجّل المجلس</button>' : `<button class="btn o" id="tDone">سجّلته مقروءًا</button>
      <button class="btn o" id="tKhNew">احفظه ختمة على شيخ</button>`}
    </div>
    <div id="tTeachBox" class="tteach" hidden>
      <p class="muted">يرسل المعلم المقطع وترتيب الجمع وملاحظاته لطلابه برابط واحد يفتح عندهم هذا التحضير كما هو.</p>
      <label class="tfl">رسالة للطلاب<textarea id="tMsg" rows="2">${esc(c.msg || '')}</textarea></label>
      <div><button class="btn" id="tCopy">انسخ رابط الدرس</button></div></div>`;
  if (!res.mawadi.length) {
    const any = (META.farsh_surahs || META.khilaf_surahs).some(s => s >= res.R.from[0] && s <= (res.R.to ? res.R.to[0] : 114));
    h += `<div class="none">${any ? 'لا مواضع في هذا المقطع بحسب اختيارك.' : 'لا فرش في هذا المقطع.'}</div>`;
  } else if (c.v === 'mushaf') {
    h += `<p class="note noprint">لا يُلوَّن في المصحف إلا ما خالف فيه المختارون حفصًا${c.r.length > 1 ? ' أو اختلفوا فيه' : ''}؛ اضغط الكلمة لترى من يقرأ بماذا.</p>
      <div class="tmushaf" id="tMushaf"><div class="loading">جارٍ تحميل المصحف…</div></div><div id="tPop" class="tpop" hidden></div>`;
  } else if (c.v === 'jam') {
    h += `<section class="tlist"><h2>${c.r.length > 1 ? 'عرض الجمع' : 'ترتيب الأوجه'}</h2>${jamHTML(c, res)}</section>`;
  } else {
    h += `<section class="tlist"><h2>الكلمات المخالفة <small class="muted">${ar(res.mawadi.length)}</small></h2>${listHTML(c, res)}</section>`;
  }
  h += (T.kh ? '' : khatmaHTML(c)) + savedHTML();
  return h;
}

// ——— المصحف بالمخالف وحده ———
async function tMushaf(c, res, my) {
  const el = $('#tMushaf');
  if (!el) return;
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
  const shown = new Map();
  // المصحف لا يلوّن إلا ما خالف فيه المختارون حفصًا أو اختلفوا فيه، ولو اختير «وما وافق فيه المختارون حفصًا»
  for (const md of res.mawadi) if (md.diff) md.sp.keys.forEach((k, i) => {
    // موضع الأصل كلمتان (الميم وما بعدها): يُلوَّن الأول وحده
    if (md.kind.kind !== 'farsh' && i > 0) return;
    if (!shown.has(k) || md.kind.kind === 'farsh') shown.set(k, md); spanOf.set(k, md.sp);
  });
  const keep = datas.filter(d => d && d.l.some(L => (L.k || []).some(w => w.k && inR(w.k, res.R))));
  swap(); const html = keep.map(d => pageHTML(d, glyph)).join(''); back();
  el.innerHTML = html + (res.R.p2 > p2 ? `<p class="note">يُعرض من المصحف أول ${ar(pages.length)} صفحة من المقطع.</p>` : '');
  el.querySelectorAll('.w[data-k]').forEach(b => {
    const k = b.dataset.k, md = shown.get(k);
    b.classList.remove('xf', 'xu', 'on');
    if (!inR(k, res.R)) { b.classList.add('out'); return; }
    if (md) { b.classList.add(md.kind.kind === 'farsh' ? 'xf' : 'xu'); b.dataset.md = md.sp.id; }
  });
  el.querySelectorAll('.pg').forEach(fit);
  T.shown = shown;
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
  document.querySelectorAll('#tahdir [data-v]').forEach(b => b.onclick = () => { c.v = b.dataset.v; tPersist(); tRun(false); });
  v('tQuiz').onclick = () => { T.quiz = !T.quiz; T.open.clear(); tRun(false); };
  v('tPrint').onclick = () => print();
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
  if (v('tKhNew')) v('tKhNew').onclick = () => { location.hash = '#t/k/new'; };
  v('tDone').onclick = () => {
    if (T.kh) { khRecord(T.kh, res.R); return; }
    const L = tLoad(TK.khatma, []);
    L.push({who: selLabelT(c) + ' · ' + REF[c.ref].name, seg: segLabel(c), p1: res.R.p1, p2: res.R.p2, at: Date.now()});
    tSave(TK.khatma, L); toast('سُجّل في متابعة الختمة'); tRun(false);
  };
  document.querySelectorAll('#tahdir [data-del]').forEach(b => b.onclick = () => {
    const L = tLoad(TK.saved, []); L.splice(+b.dataset.del, 1); tSave(TK.saved, L); tRun(false);
  });
  const sid = x => isNaN(x) ? x : +x;
  document.querySelectorAll('#tahdir [data-rv]').forEach(b => b.onclick = e => { e.preventDefault(); T.open.add(sid(b.dataset.rv)); tRun(false); });
  document.querySelectorAll('#tahdir [data-rvs]').forEach(b => b.onclick = () => { b.dataset.rvs.split(',').forEach(x => T.open.add(sid(x))); tRun(false); });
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
  if (form) { const f = root.querySelector('.tah-form'), fy = f.scrollTop; f.innerHTML = `<h1>تحضير القراءة</h1>${khFormHead()}${tFormHTML(c, res)}`; tBind(f, c); f.scrollTop = fy; }
  root.querySelector('.tah-out').innerHTML = tResultHTML(c, res);
  tTools(c, res);
  tShumus(res);
  scrollTo(0, y);
  tMushaf(c, res, my);
}
function renderTahdir(arg) {
  T.lesson = null; T.kh = null;
  if (/^k(\/|$)/.test(arg || '')) { renderKhatamat(arg.slice(2)); return; }
  const kx = (arg || '').match(/^x\/(\w+)$/);
  if (kx) {
    const x = KHT.get(kx[1]);
    if (!x) { location.hash = '#t/k'; return; }
    T.kh = x.id; T.cfg = tFix({...x.cfg, seg: khNextSeg(x)});
    T.quiz = false; T.open.clear(); $('#tahdir').innerHTML = '';
    document.title = `${x.name} — مكنز`;
    tRun(true); return;
  }
  if (arg) {
    try { const x = JSON.parse(b64d(arg)); T.cfg = tFix(x); if (x.lesson) T.lesson = 1; } catch (e) { T.cfg = tFix(tLoad(TK.cur, {})); }
  } else T.cfg = tFix(tLoad(TK.cur, {}));
  if (!arg) tPersist();
  T.quiz = false; T.open.clear();
  $('#tahdir').innerHTML = '';
  document.title = 'تحضير القراءة — مكنز';
  tRun(true);
}
// الضغط على كلمة في مصحف المقطع يُظهر قراءات المختارين فيها
document.addEventListener('click', e => {
  const pop = $('#tPop');
  const b = e.target.closest('#tMushaf .w[data-md]');
  if (!b) { if (pop && !e.target.closest('#tPop')) pop.hidden = true; return; }
  const md = T.res?.mawadi.find(m => String(m.sp.id) === b.dataset.md);
  if (!md || !pop) return;
  pop.innerHTML = `<div class="tph"><b class="qt">${esc(md.text)}</b> <small class="muted">${esc(surahName(md.s))} ${ar(md.a)}</small>
    <span class="tag ${md.kind.kind === 'farsh' ? 'f' : 'u'}">${md.kind.kind === 'farsh' ? 'فرش' : esc(md.kind.bab || 'أصل')}</span></div>
    <div>${T.quiz ? '<span class="muted">اختبرني: تذكّر قراءتها ثم اضغط مرة أخرى خارج البطاقة.</span>' : readingHTML(md, T.cfg) + tqHTML(md, T.cfg)}</div>
    <a class="lnk" href="#w/${md.sp.keys[0]}">لوحة الكلمة</a>`;
  const r = b.getBoundingClientRect();
  pop.hidden = false;
  pop.style.top = Math.min(innerHeight - pop.offsetHeight - 8, r.bottom + 6) + 'px';
  pop.style.left = Math.max(8, Math.min(innerWidth - pop.offsetWidth - 8, r.left + r.width / 2 - pop.offsetWidth / 2)) + 'px';
});
addEventListener('scroll', () => { const p = $('#tPop'); if (p && !p.hidden) p.hidden = true; }, {passive: true});

// ——— ختمات التحضير على الشيوخ (maknaz.khatamat) ———
// الختمة: اسمها، والشيخ، وتاريخ البدء، وإعدادات التحضير محفوظة (النوع والمرجع والرواة والجمع والتحرير…)،
// وموضع البدء (من أول القرآن أو من وسطه)، ومقدار المجلس، وأيام المجالس ووقتها، والمجالس المسجلة، والملاحظات والفوائد.
// المجلس القادم يبدأ من حيث توقف آخر مجلس؛ فمن ختم مجلسه بالنحل حُضّر له المجلس التالي من الإسراء.
// {id، name، sheikh، start، from: رقم أول آية، pos: رقم أول آية في المجلس القادم، per: {k، n}، days: [أيام الأسبوع]، time،
//  cfg، sessions: [{d، a، b، note}]، notes، fawaid: [{t، d}]، done: تاريخ الختم}
const PER = {ayat: 'آيات', rub: 'ربع', hizb: 'حزب', juz: 'جزء', surah: 'سورة'};
// التذكير بالمجلس يختاره القارئ لكل ختمة: بلا تذكير، أو عند الموعد، أو قبله بمدة
const REM = {off: 'بلا تذكير', 0: 'عند الموعد', 15: 'قبله بربع ساعة', 30: 'قبله بنصف ساعة', 60: 'قبله بساعة', 120: 'قبله بساعتين', 1440: 'قبله بيوم'};
const WDAY = [[6, 'السبت'], [0, 'الأحد'], [1, 'الاثنين'], [2, 'الثلاثاء'], [3, 'الأربعاء'], [4, 'الخميس'], [5, 'الجمعة']];
const KHT = {
  all: () => tLoad(TK.kh, []),
  get: id => KHT.all().find(x => x.id === id),
  set(id, f) { const L = KHT.all(), x = L.find(y => y.id === id); if (x) { f(x); tSave(TK.kh, L); } },
};
const khCfg = c => { const o = {...c}; delete o.seg; delete o.lesson; delete o.msg; delete o.title; return o; };
const ayKey = i => ayAt(i).join(':');
const ayName = i => { const [s, a] = ayAt(i); return `${surahName(s)} ${ar(a)}`; };
const dateAr = d => new Date(d + 'T12:00').toLocaleDateString('ar-u-ca-gregory', {weekday: 'long', day: 'numeric', month: 'long', year: 'numeric'});
const divStarts = k => (META.div[k] || []).map(e => { const [s, a] = kv(e[0]); return ayIdx(s, a); });
// الآيات المقروءة في الختمة (مجموعة أرقام)، وعددها
function khRead(x) { const R = new Set(); for (const m of x.sessions || []) for (let i = m.a; i <= m.b; i++) R.add(i); return R; }
// آخر آية في المجلس الذي يبدأ بالآية i
function khEnd(x, i) {
  const {k, n} = x.per;
  let e;
  if (k === 'ayat') e = i + n - 1;
  else if (k === 'surah') { const [s] = ayAt(i), s2 = Math.min(114, s + n - 1); e = ayIdx(s2, META.surahs[s2 - 1].ayat); }
  else { const L = divStarts(k); let j = 0; while (j + 1 < L.length && L[j + 1] <= i) j++; e = L[j + n] ? L[j + n] - 1 : AY_ALL; }
  e = Math.min(e, AY_ALL);
  if (i < x.from && e >= x.from) e = x.from - 1;  // بعد الدوران إلى أول المصحف: لا يتجاوز موضع البدء
  return Math.max(i, e);
}
function khNextSeg(x) { const i = x.pos, e = khEnd(x, i); return {k: 'ayat', a: ayAt(i), b: ayAt(e)}; }
function khStats(x) {
  const R = khRead(x), read = R.size, left = AY_ALL - read, ss = x.sessions || [];
  const per = ss.length ? read / ss.length : khEnd(x, x.pos) - x.pos + 1;
  const need = left > 0 ? Math.ceil(left / Math.max(1, per)) : 0;
  return {R, read, left, pct: read / AY_ALL * 100, need, end: need ? khDates(x, need).pop() : null, next: khDates(x, 1)[0]};
}
// مواعيد المجالس القادمة على أيام الختمة ووقتها (n موعدًا)؛ وبلا أيام: على متوسط ما بين المجالس، أو كل يوم
function khDates(x, n) {
  const out = [], now = new Date(), today = ymd(), hm = x.time || '00:00';
  const doneToday = (x.sessions || []).some(m => m.d === today);
  const late = `${String(now.getHours()).padStart(2, '0')}:${String(now.getMinutes()).padStart(2, '0')}` > hm;
  if (x.days && x.days.length) {
    const d = new Date(); d.setHours(12, 0, 0, 0);
    if (doneToday || (x.time && late)) d.setDate(d.getDate() + 1);
    for (let g = 0; out.length < n && g < 4000; g++) { if (x.days.includes(d.getDay())) out.push(ymd(d)); d.setDate(d.getDate() + 1); }
    return out;
  }
  const ss = x.sessions || [];
  let gap = 1;
  if (ss.length > 1) gap = Math.max(1, Math.round((new Date(ss[ss.length - 1].d) - new Date(ss[0].d)) / 864e5 / (ss.length - 1)));
  const d = new Date((ss.length ? ss[ss.length - 1].d : today) + 'T12:00');
  if (!ss.length && !doneToday) d.setDate(d.getDate() - gap);
  for (let i = 0; i < n; i++) { d.setDate(d.getDate() + gap); out.push(ymd(d)); }
  return out;
}
function khSummary(c) {
  c = tFix({...c});
  return `${c.t === 'ifrad' ? 'إفراد' : 'جمع ' + JAM[c.m]} ${selLabelT(c)} · ${REF[c.ref].name}${c.th ? ' · ' + (c.thb ? 'بتحرير ' + TAHRIR[c.thb].split(' — ')[0] : 'بالتحريرات') : ' · بلا تحرير'}`;
}
// تسجيل المجلس: ما قُرئ فعلًا (المقطع كما في التحضير)، ثم يتقدم موضع المجلس القادم
function khRecord(id, R) {
  const a = ayIdx(R.from[0], R.from[1]), b = R.to ? ayIdx(R.to[0], R.to[1]) - 1 : AY_ALL;
  KHT.set(id, x => {
    (x.sessions ||= []).push({d: ymd(), a, b: Math.max(a, b), note: ''});
    let nx = b + 1; if (nx > AY_ALL) nx = 1;
    x.pos = nx;
    if (khRead(x).size >= AY_ALL && !x.done) x.done = ymd();
  });
  const x = KHT.get(id);
  toast(x.done ? 'ختمت، بارك الله لك.' : `سُجّل المجلس؛ القادم من ${ayName(x.pos)}`);
  location.hash = `#t/k/${id}`;
}
// تقويم بالمجالس الأسبوعية (ملف ics) فيذكّر به تقويم الجهاز قبل كل مجلس بما اختاره القارئ
function khICS(x) {
  const BY = ['SU', 'MO', 'TU', 'WE', 'TH', 'FR', 'SA'], [d0] = khDates(x, 1), t = (x.time || '16:00').replace(':', '');
  const title = `مجلس ختمة «${x.name}»${x.sheikh ? ' على ' + x.sheikh : ''}`;
  const ics = ['BEGIN:VCALENDAR', 'VERSION:2.0', 'PRODID:-//mathaba//maknaz//AR', 'BEGIN:VEVENT',
    `UID:${x.id}@mathaba.aaas.sa`, `DTSTAMP:${new Date().toISOString().replace(/[-:]/g, '').slice(0, 15)}Z`,
    `DTSTART:${d0.replace(/-/g, '')}T${t}00`, 'DURATION:PT1H', `RRULE:FREQ=WEEKLY;BYDAY=${x.days.map(d => BY[d]).join(',')}`,
    `SUMMARY:${title}`, `URL:${location.origin}${location.pathname}#t/x/${x.id}`,
    ...(x.rem === 'off' ? [] : ['BEGIN:VALARM', `TRIGGER:-PT${+(x.rem ?? 30)}M`, 'ACTION:DISPLAY', `DESCRIPTION:${title}`, 'END:VALARM']),
    'END:VEVENT', 'END:VCALENDAR'].join('\r\n');
  const a = document.createElement('a');
  a.href = URL.createObjectURL(new Blob([ics], {type: 'text/calendar'})); a.download = 'khatma.ics'; a.click();
}
function khFormHead() {
  if (!T.kh) return `<p class="tkh-l"><a href="#t/k">ختماتي على الشيوخ</a></p>`;
  const x = KHT.get(T.kh);
  return `<p class="tkh-l"><a href="#t/k/${x.id}">→ ختمة «${esc(x.name)}»</a><br><span class="muted">ما تغيّره هنا يُحفظ إعدادًا للختمة، فيبقى للمجالس القادمة.</span></p>`;
}
function khBanner() {
  if (!T.kh) return '';
  const x = KHT.get(T.kh), n = (x.sessions || []).length + 1;
  return `<div class="tlesson tkh-b"><b>المجلس ${ar(n)} من ختمة «${esc(x.name)}»${x.sheikh ? ' على ' + esc(x.sheikh) : ''}</b>
    <p class="muted">يبدأ من حيث توقفت في المجلس السابق. إن قرأت أقل أو أكثر فعدّل «المقطع» قبل التسجيل.</p></div>`;
}
const juzMap = (x, R) => {
  const L = divStarts('juz');
  return `<div class="jmap">${L.map((a, j) => {
    const b = (L[j + 1] || AY_ALL + 1) - 1; let c = 0; for (let i = a; i <= b; i++) if (R.has(i)) c++;
    const p = c / (b - a + 1) * 100, here = x.pos >= a && x.pos <= b && !x.done;
    return `<div class="jc${p >= 99.9 ? ' full' : ''}${here ? ' here' : ''}" title="الجزء ${ar(j + 1)}: ${ar(Math.round(p))}٪"><i style="height:${p.toFixed(0)}%"></i><span>${ar(j + 1)}</span></div>`;
  }).join('')}</div>`;
};
function khSchedHTML(x) {
  return `<div class="tchk kdays">${WDAY.map(([d, n]) => `<label><input type="checkbox" data-wd="${d}"${(x.days || []).includes(d) ? ' checked' : ''}> ${n}</label>`).join('')}</div>
    <label class="tfl">الساعة<input type="time" id="kTime" value="${esc(x.time || '')}"></label>
    <label class="tfl">التذكير<select id="kRem">${Object.entries(REM).map(([k, v]) => `<option value="${k}"${String(x.rem ?? 30) === k ? ' selected' : ''}>${v}</option>`).join('')}</select></label>`;
}
function khPerHTML(x) {
  return `<div class="trow"><label class="tfl">مقدار المجلس<input type="number" id="kPerN" min="1" max="60" value="${x.per.n}"></label>
    <label class="tfl">&nbsp;<select id="kPerK">${Object.entries(PER).map(([k, v]) => `<option value="${k}"${x.per.k === k ? ' selected' : ''}>${v}</option>`).join('')}</select></label></div>`;
}
function readSched(root, x) {
  x.days = [...root.querySelectorAll('[data-wd]')].filter(b => b.checked).map(b => +b.dataset.wd);
  x.time = root.querySelector('#kTime').value || '';
  x.rem = root.querySelector('#kRem').value === 'off' ? 'off' : +root.querySelector('#kRem').value;
  x.per = {k: root.querySelector('#kPerK').value, n: Math.max(1, Math.min(60, +root.querySelector('#kPerN').value || 1))};
}

function renderKhatamat(arg) {
  const root = $('#tahdir');
  document.title = 'ختماتي — مكنز';
  if (arg === 'new') return khNew(root);
  const x = arg && KHT.get(arg);
  if (x) return khPage(root, x);
  const L = KHT.all();
  root.innerHTML = `<div class="kh"><p class="tkh-l"><a href="#t">→ تحضير القراءة</a></p><h1>ختماتي على الشيوخ</h1>
    <p class="muted">لكل ختمة شيخها وإعدادات تحضيرها، ويُحضَّر كل مجلس من حيث انتهى الذي قبله. تُحفظ في متصفحك، وتنتقل مع حسابك في مثابة إن دخلت به.</p>
    <p><a class="btn" href="#t/k/new">ختمة جديدة</a></p>
    ${L.length ? `<div class="kgrid">${L.map(x => {
      const st = khStats(x), ns = khNextSeg(x);
      return `<div class="kcard"><h2><a href="#t/k/${x.id}">${esc(x.name)}</a></h2>
        <p class="muted">${x.sheikh ? 'على الشيخ ' + esc(x.sheikh) + ' · ' : ''}${esc(khSummary(x.cfg))}</p>
        <div class="tbar"><i style="width:${st.pct.toFixed(1)}%"></i></div>
        <p>${ar(Math.round(st.pct))}٪ · ${x.done ? 'خُتمت ' + esc(dateAr(x.done)) : `المجلس القادم: ${esc(ayName(ayIdx(...ns.a)))} إلى ${esc(ayName(ayIdx(...ns.b)))}`}</p>
        ${!x.done && st.next ? `<p class="muted">الموعد: ${esc(dateAr(st.next))}${x.time ? ' الساعة ' + esc(x.time) : ''}</p>` : ''}
        <p>${x.done ? '' : `<a class="btn" href="#t/x/${x.id}">حضّر المجلس القادم</a> `}<a class="btn o" href="#t/k/${x.id}">لوحة الختمة</a></p></div>`;
    }).join('')}</div>` : '<div class="none">لا ختمة بعد.</div>'}</div>`;
}

function khNew(root) {
  const c = tFix(tLoad(TK.cur, {})), s0 = c.seg.k === 'ayat' ? c.seg.a : [1, 1];
  const x = {per: {k: 'rub', n: 1}, days: [], time: '', rem: 30};
  const sOpts = META.surahs.map(v => `<option value="${v.n}"${v.n === s0[0] ? ' selected' : ''}>${ar(v.n)}. ${esc(v.name)}</option>`).join('');
  root.innerHTML = `<div class="kh"><p class="tkh-l"><a href="#t/k">→ ختماتي</a></p><h1>ختمة جديدة</h1>
    <div class="tcard"><label class="tfl">اسم الختمة<input id="kName" maxlength="60" value="ختمة ${esc(selLabelT(c))}"></label>
      <label class="tfl">الشيخ<input id="kSheikh" maxlength="60" placeholder="اسم الشيخ"></label>
      <label class="tfl">تاريخ البدء<input type="date" id="kStart" value="${ymd()}"></label></div>
    <div class="tcard"><h3>إعدادات التحضير</h3><p>${esc(khSummary(c))}</p>
      <p class="note">تؤخذ من إعداداتك الحالية في <a href="#t">تحضير القراءة</a>، ويمكنك تغييرها من الختمة متى شئت.</p></div>
    <div class="tcard"><h3>البدء</h3><div class="trow"><label class="tfl">من سورة<select id="kS">${sOpts}</select></label>
      <label class="tfl">الآية<input type="number" id="kA" min="1" value="${s0[1]}"></label></div>
      <p class="note">من أول القرآن أو من وسطه؛ فإذا بلغت آخره عادت المجالس إلى الفاتحة حتى موضع البدء.</p></div>
    <div class="tcard"><h3>المجالس</h3>${khPerHTML(x)}<p class="muted" style="margin:8px 0 2px">أيام المجالس في الأسبوع ووقتها (للموعد والمدة المتوقعة):</p>${khSchedHTML(x)}</div>
    <p><button class="btn" id="kMake">احفظ الختمة</button></p></div>`;
  $('#kMake').onclick = () => {
    const s = +$('#kS').value, a = Math.max(1, Math.min(+$('#kA').value || 1, META.surahs[s - 1].ayat)), from = ayIdx(s, a);
    readSched(root, x);
    const k = {id: Math.random().toString(36).slice(2, 9), name: $('#kName').value.trim() || 'ختمة', sheikh: $('#kSheikh').value.trim(),
      start: $('#kStart').value || ymd(), from, pos: from, per: x.per, days: x.days, time: x.time, rem: x.rem, cfg: khCfg(c), sessions: [], notes: '', fawaid: []};
    tSave(TK.kh, [...KHT.all(), k]);
    location.hash = `#t/k/${k.id}`;
  };
}

function khPage(root, x) {
  const st = khStats(x), ns = khNextSeg(x), ss = x.sessions || [];
  document.title = `${x.name} — مكنز`;
  const today = !x.done && st.next === ymd();
  root.innerHTML = `<div class="kh"><p class="tkh-l"><a href="#t/k">→ ختماتي</a></p>
    <h1>${esc(x.name)}</h1>
    <p class="muted">${x.sheikh ? 'على الشيخ <b>' + esc(x.sheikh) + '</b> · ' : ''}بدأت ${esc(dateAr(x.start))} · ${esc(khSummary(x.cfg))}</p>
    ${today ? `<div class="tlesson tkh-b"><b>موعد مجلسك اليوم${x.time ? ' الساعة ' + esc(x.time) : ''}.</b></div>` : ''}
    <div class="kgrid">
      <div class="kcard"><h3>التقدم</h3><p class="kbig">${ar(Math.round(st.pct))}٪</p>
        <p class="muted">قرأت ${ar(st.read)} آية من ${ar(AY_ALL)} في ${ar(ss.length)} مجلسًا.</p>${juzMap(x, st.R)}</div>
      <div class="kcard"><h3>${x.done ? 'خُتمت' : 'المجلس القادم'}</h3>
        ${x.done ? `<p class="kbig">${esc(dateAr(x.done))}</p><p><button class="btn o" id="kAgain">ختمة جديدة بالإعدادات نفسها</button></p>`
          : `<p class="kbig">${esc(ayName(ayIdx(...ns.a)))}</p><p>إلى ${esc(ayName(ayIdx(...ns.b)))}</p>
          <p class="muted">${st.next ? `${esc(dateAr(st.next))}${x.time ? ' الساعة ' + esc(x.time) : ''}` : ''}</p>
          <p><a class="btn" href="#t/x/${x.id}">حضّر المجلس القادم</a></p>`}</div>
      <div class="kcard"><h3>المتوقع للختم</h3>
        ${x.done ? '<p>تمّت الختمة.</p>' : `<p class="kbig">${st.end ? esc(dateAr(st.end)) : '—'}</p>
        <p class="muted">بقي ${ar(st.left)} آية، نحو ${ar(st.need)} مجلسًا ${ss.length ? 'على متوسط ما قرأت في كل مجلس' : 'بمقدار المجلس المختار'}${x.days?.length ? '، في أيام مجالسك' : '، والأيام على متوسط ما بين مجالسك'}.</p>`}</div>
      <div class="kcard"><h3>المواعيد</h3>${khPerHTML(x)}${khSchedHTML(x)}
        <p><button class="btn o" id="kSched">احفظ</button> ${x.days?.length ? '<button class="btn o" id="kIcs">أضفها إلى تقويمك</button>' : ''}</p>
        <p class="note">«أضفها إلى تقويمك» ينزّل ملف تقويم بالمجالس الأسبوعية، فيذكّرك به جهازك في الوقت الذي اخترته. ويظهر الموعد أيضًا في صفحات مثابة يوم المجلس، إلا إن اخترت «بلا تذكير».</p></div>
    </div>
    <section class="tlist"><h2>المجالس <small class="muted">${ar(ss.length)}</small></h2>
      ${ss.length ? `<table class="ktab"><thead><tr><th>#</th><th>التاريخ</th><th>من</th><th>إلى</th><th>ملاحظة الشيخ أو ملاحظتك</th></tr></thead><tbody>${ss.map((m, i) =>
        `<tr><td>${ar(i + 1)}</td><td>${esc(new Date(m.d + 'T12:00').toLocaleDateString('ar'))}</td><td>${esc(ayName(m.a))}</td><td>${esc(ayName(m.b))}</td>
        <td><input class="knote" data-si="${i}" value="${esc(m.note || '')}" placeholder="…"></td></tr>`).join('')}</tbody></table>
        <p><button class="lnk" id="kUndo">احذف آخر مجلس</button></p>` : '<div class="none">لم يُسجَّل مجلس بعد. حضّر المجلس ثم اضغط «قرأته على الشيخ».</div>'}</section>
    <section class="tlist"><h2>الملاحظات</h2><textarea id="kNotes" class="knotes" rows="4" placeholder="ما نبّهك عليه الشيخ، وما تراجعه…">${esc(x.notes || '')}</textarea></section>
    <section class="tlist"><h2>الفوائد</h2>
      <ul class="kfaw">${(x.fawaid || []).map((f, i) => `<li><span>${esc(f.t)}</span> <small class="muted">${esc(new Date(f.d + 'T12:00').toLocaleDateString('ar'))}</small> <button class="lnk" data-fx="${i}">حذف</button></li>`).join('')}</ul>
      <div class="trow"><input id="kFaw" class="knote" placeholder="فائدة من الشيخ في هذا المجلس"><button class="btn o" id="kFawB">أضف</button></div></section>
    <section class="tlist"><h2>الختمة</h2><div class="trow">
      <label class="tfl">الاسم<input id="kName" value="${esc(x.name)}"></label><label class="tfl">الشيخ<input id="kSheikh" value="${esc(x.sheikh || '')}"></label>
      <button class="btn o" id="kRen">احفظ</button></div>
      <p><a class="lnk" href="#t/x/${x.id}">غيّر إعدادات التحضير</a> · <button class="lnk" id="kDel">احذف الختمة</button></p></section></div>`;
  const re = () => khPage(root, KHT.get(x.id));
  $('#kSched').onclick = () => { KHT.set(x.id, y => readSched(root, y)); toast('حُفظت المواعيد'); re(); };
  if ($('#kIcs')) $('#kIcs').onclick = () => khICS(KHT.get(x.id));
  root.querySelectorAll('[data-si]').forEach(i => i.onchange = () => KHT.set(x.id, y => { y.sessions[+i.dataset.si].note = i.value.trim(); }));
  if ($('#kUndo')) $('#kUndo').onclick = () => {
    if (!confirm('أتحذف آخر مجلس مسجل؟')) return;
    KHT.set(x.id, y => { const m = y.sessions.pop(); y.pos = m.a; y.done = null; }); re();
  };
  $('#kNotes').onchange = e => KHT.set(x.id, y => { y.notes = e.target.value; });
  $('#kFawB').onclick = () => { const t = $('#kFaw').value.trim(); if (!t) return; KHT.set(x.id, y => { (y.fawaid ||= []).push({t, d: ymd()}); }); re(); };
  root.querySelectorAll('[data-fx]').forEach(b => b.onclick = () => { KHT.set(x.id, y => { y.fawaid.splice(+b.dataset.fx, 1); }); re(); });
  $('#kRen').onclick = () => { KHT.set(x.id, y => { y.name = $('#kName').value.trim() || y.name; y.sheikh = $('#kSheikh').value.trim(); }); re(); };
  $('#kDel').onclick = () => { if (!confirm(`أتحذف ختمة «${x.name}» ومجالسها؟`)) return; tSave(TK.kh, KHT.all().filter(y => y.id !== x.id)); location.hash = '#t/k'; };
  if ($('#kAgain')) $('#kAgain').onclick = () => {
    const k = {...x, id: Math.random().toString(36).slice(2, 9), name: x.name + ' (٢)', start: ymd(), pos: x.from, sessions: [], notes: '', fawaid: [], done: null};
    tSave(TK.kh, [...KHT.all(), k]); location.hash = `#t/k/${k.id}`;
  };
}
