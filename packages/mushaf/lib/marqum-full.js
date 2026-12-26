// ما في مرقوم كله عن آية، لصفحة الآية داخل مصحف مرقوم (?embed=marqum): لا ملخص ولا «المزيد».
// الأعداد الستة، وكل كلمة يختلف رسمها في مصاحف الروايات، ثم أحكام كتب الوقف والابتداء على كلمات الآية
// بنصوصها ومواضعها (من data/waqf/<سورة>.json الذي يقرأ منه جدول المقارنة في مرقوم).
import { site, getJSON, esc, ar, plural, bare, khilafAdd } from './lenses.js';

export async function marqumFull(s, a, p) {
  const H = site.marqum.home;
  const [meta, pg, W, wq] = await Promise.all([getJSON(`${H}data/meta.json`), getJSON(`${H}data/v2/${p}.json`), getJSON(`${H}data/waqf.json`), getJSON(`${H}data/waqf/${s}.json`)]);
  let h = '';
  if (meta && pg) {
    const KI = meta.count_systems.findIndex((c) => c.id === 6);
    const words = pg.l.flatMap((L) => L.k || []).filter((w) => w.s === s && w.h && w.a && w.a[KI] === a);
    if (words.length) {
      const nums = meta.count_systems.map((c, i) => [c.name, words[0].a[i]]);
      h += `<h4>العدّ</h4>` + (nums.every(([, n]) => n === a) ? `<p>رقمها ${ar(a)} في الأعداد الستة.</p>`
        : `<p>${nums.map(([n, v]) => `${esc(n)}: ${v == null ? 'غير معدودة' : ar(v)}`).join('، ')}.</p>`) + khilafAdd(words, meta);
      const riw = Object.fromEntries(meta.riwayat.map((r) => [r.id, r.name]));
      const font = Object.fromEntries(meta.riwayat.map((r) => [r.id, r.font]));
      if (!document.getElementById('rw-fonts')) {
        const st = document.createElement('style'); st.id = 'rw-fonts';
        st.textContent = meta.riwayat.map((r) => `@font-face{font-family:"rw-${r.font}";src:url(${H}fonts/riwayat/${r.font}.ttf);font-display:swap}`).join('');
        document.head.append(st);
      }
      const diff = words.map((w) => ({ w, d: Object.entries(w.t || {}).filter(([, t]) => bare(t) !== bare(w.h)) })).filter((x) => x.d.length);
      h += '<h4>الرسم في مصاحف الروايات</h4>' + (diff.length
        ? `<p>${plural(diff.length, 'كلمة', 'كلمات', 'كلمة', 'كلمتان')} يختلف رسمها:</p><ul>` + diff.map(({ w, d }) => `<li><span class="q">${esc(w.h)}</span>: ${d.map(([r, t]) => `${esc(riw[r] || r)} <span class="q" style="font-family:'rw-${font[r]}','Amiri Quran',serif">${esc(t)}</span>`).join('، ')}</li>`).join('') + '</ul>'
        : '<p>لا يختلف رسم كلماتها بين مصاحف الروايات السبع.</p>');
    }
  }
  if (wq) {
    const books = Object.fromEntries((W?.books || []).map((b) => [b.key, b]));
    const order = (k) => books[k]?.death ?? 9999;
    const keys = Object.keys(wq.k || {}).filter((k) => k.startsWith(`${s}:${a}:`)).sort((x, y) => +x.split(':')[2] - +y.split(':')[2]);
    const rows = keys.map((k) => { const i = wq.k[k]; return [wq.ctx?.[i]?.[3] || '', (wq.w?.[i] || []).slice().sort((x, y) => order(x.b) - order(y.b))]; }).filter(([, e]) => e.length);
    h += '<h4>الوقف والابتداء</h4>'
      + `<p><a href="${H}waqf.html#${s}:${a}" target="_top"><b>قارن هذه الآية في جميع كتب الوقف ←</b></a></p>` + (rows.length ? `<p class="wq-x"><button type="button" class="btn" data-waqf-x="card" data-waqf-k="${s}:${a}">بطاقة المقارنة</button> <button type="button" class="btn" data-waqf-x="pdf" data-waqf-k="${s}:${a}">ملف PDF</button></p>` : '') + (rows.length ? rows.map(([t, es]) => `<p><b class="q">${esc(t)}</b></p><ul>` + es.map((e) => {
      const b = books[e.b], name = b ? `${esc(b.short)}${b.death ? ` (${ar(b.death)}هـ)` : ''}` : esc(e.b);
      const loc = e.l ? (e.source_url ? `<a href="${esc(e.source_url)}" target="_blank" rel="noopener">${esc(e.l)}</a>` : esc(e.l)) : '';
      return `<li><b>${name}</b>: ${esc(e.g)}${e.q ? `<br>${esc(e.q)}` : ''}${loc ? ` <span class="muted">(${loc})</span>` : ''}</li>`;
    }).join('') + '</ul>').join('') : '<p class="muted">لم يُنقل عن كتب الوقف في كلمات هذه الآية شيء بعد.</p>');
  }
  return h;
}
