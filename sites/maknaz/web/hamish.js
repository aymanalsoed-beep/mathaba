'use strict';
// مكنز: القراءات في الهامش. صفحة المصحف بنص حفص، وبجانبها (وتحتها على الجوال) قراءات الصفحة كلها ملوّنة:
// الفرش موضعًا موضعًا، ثم الأصول كلها بابًا بابًا بمواضعها في الصفحة، على «الشاطبية والدرة» أو «الطيبة».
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
      (L.other ? `<p class="hm-r"><small>النسبة هنا من «${LENS() === 'sd' ? 'النشر' : 'البدور الزاهرة'}»؛ لم يُدخل الموضع من مصدر المرجع المختار بعد.</small></p>` : '');
  }
  // علامة الإمالة لا يرسمها خط حفص في غير موضعها، فتُكتب الكلمة التي هي فيها بخط أميري القرآني
  const qtext = t => /\u06EA/.test(t) ? `<span class="hm-am">${esc(t)}</span>` : esc(t);
  const wbtn = (sp, t) => `<button type="button" class="hm-w" data-hk="${sp.keys.join(' ')}">${esc(t)}<small>${ar(ayahNo(sp.keys[0]))}</small></button>`;
  const ayahNo = k => k.split(':')[1];
  const wtext = sp => sp.keys.map(k => words.get(k)?.h || '').join(' ');

  // ألوان الكلمة في الوجه: الفرش بلونه، والأصول بخط تحتها
  function cls(k) {
    const sps = (spansOf.get(k) || []).filter(sp => inLens(sp) && lensSpan(sp, LENS()).wujuh.some(w => !w.hafs));
    return sps.some(isFarsh) ? ['hm-f'] : sps.length ? ['hm-u'] : [];
  }

  async function render(el, pd) {
    const keys = pd.l.flatMap(L => (L.k || []).map(w => w.k).filter(Boolean)), pos = new Map(keys.map((k, i) => [k, i]));
    await loadAyahWords(keys);
    const bySurah = new Map();
    for (const k of keys) { const s = surahOfKey(k); if (!bySurah.has(s)) bySurah.set(s, []); bySurah.get(s).push(k); }
    const at = sp => Math.min(...sp.keys.map(k => pos.get(k) ?? Infinity));
    let farsh = '', nf = 0; const abwab = new Map();
    for (const [s, ks] of bySurah) {
      const {d, spans} = await spansFor(ks);
      const own = linkFarsh(spans).filter(sp => lensSpan(sp, LENS()).wujuh.length).sort((x, y) => at(x) - at(y));
      if (own.length && bySurah.size > 1) farsh += `<h3>سورة ${esc(surahName(s))}</h3>`;
      for (const sp of own) { nf++; farsh += `<div class="hm-i" data-hk="${sp.keys.join(' ')}"><span class="hm-n">${ar(ayahNo(sp.keys[0]))}</span>${lines(sp, true)}</div>`; }
      for (const sp of spans.filter(sp => !isFarsh(sp) && inLens(sp) && lensSpan(sp, LENS()).wujuh.some(w => !w.hafs))) {
        const b = babOf(sp), t = (sp.rule != null && d.rules[sp.rule]?.title) || b;
        if (!abwab.has(b)) abwab.set(b, new Map());
        const id = sp.rule != null ? t : `s${sp.id}`, g = abwab.get(b);
        if (!g.has(id)) g.set(id, {t, sps: []});
        g.get(id).sps.push(sp);
      }
    }
    const order = b => { const i = META.abwab.indexOf(b); return i < 0 ? 99 : i; };
    const usul = [...abwab].sort((x, y) => order(x[0]) - order(y[0])).map(([b, g]) => `<details open class="hm-b" style="--h:${order(b) * 47 % 360}"><summary>${esc(b)}</summary>${[...g.values()].map(({t, sps}) => {
      sps.sort((x, y) => at(x) - at(y));
      const one = sps.length === 1;
      return `<div class="hm-i" data-hk="${sps.flatMap(sp => sp.keys).join(' ')}">${t !== b ? `<h4>${esc(t)}</h4>` : ''}<div class="hm-ws">${sps.map(sp => wbtn(sp, wtext(sp))).join('')}</div>${lines(sps[0], one && new Set(sps[0].wujuh.map(w => w.text)).size > 1)}</div>`;
    }).join('')}</details>`).join('');
    const amm = Abwab.page(keys), allUsul = amm.first + usul + amm.last;
    el.innerHTML = `<div class="pmseg" role="radiogroup" aria-label="المرجع">${[['sd', 'الشاطبية والدرة'], ['tayyiba', 'الطيبة']].map(([m, t]) =>
      `<button type="button" data-hpm="${m}" class="${LENS() === m ? 'on' : ''}" role="radio" aria-checked="${LENS() === m}">${t}</button>`).join('')}</div>
      <section class="hm-farsh"><h2>الفرش</h2>${nf ? farsh : '<p class="muted">لا خلاف في الفرش في هذه الصفحة.</p>'}</section>
      <section><h2>الأصول</h2>${allUsul || '<p class="muted">لا خلاف في الأصول في هذه الصفحة.</p>'}</section>`;
    el.querySelectorAll('[data-hpm]').forEach(b => b.onclick = () => { S.pm = b.dataset.hpm; localStorage.setItem('maknaz.pm', S.pm); applyLens(); });
    el.querySelectorAll('.hm-w').forEach(b => b.onclick = () => { const k = b.dataset.hk.split(' ')[0]; history.replaceState(null, '', `#w/${k}`); openWord(k); });
  }

  // الضغط على كلمة في الوجه يُبرز ما لها في الهامش وينتقل إلى أوله؛ وما ليس له فيه شيء تُفتح لوحته
  function show(k) {
    if (innerWidth <= 900) return false;  // الهامش تحت الوجه: لوحة الكلمة أقرب من النزول إليه
    const has = e => e.dataset.hk.split(' ').includes(k), hits = [...document.querySelectorAll('.hm .hm-i')].filter(has);
    document.querySelectorAll('.hm-i.on,.hm-w.on,.hm-on .w.on').forEach(e => e.classList.remove('on'));
    if (!hits.length) return false;
    closePanel();
    document.querySelectorAll(`#mushaf .w[data-k="${k}"]`).forEach(e => e.classList.add('on'));
    hits.forEach(e => { e.classList.add('on'); e.closest('details')?.setAttribute('open', ''); e.querySelectorAll('.hm-w').forEach(b => b.classList.toggle('on', has(b))); });
    hits[0].scrollIntoView({block: 'center', behavior: matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth'});
    return true;
  }
  return {cls, render, show};
})();
