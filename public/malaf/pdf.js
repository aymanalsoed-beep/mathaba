// كاتب PDF عربي في جهاز القارئ، بلا خادم. المتصفح هو الذي يصفّ النص (الأسطر، والضبط، والاتجاه)، وهذا الملف يقرأ موضع كل كلمة
// كما صفّها المتصفح، ثم يشكّلها بحروف متصلة (vendor/harfbuzz) ويكتبها في الملف بخطها.
// ومع كل شكل حرفه، فيُبحث في الملف ويُنسخ منه.
// ولا يُضمَّن من كل خط إلا الحروف المستعملة.
const ROOT = new URL('../', import.meta.url).href;
const TH = 'fonts/thmanyah/thmanyah', ML = 'fonts/malaf/';
// العائلة (كما في malaf.js) ← ملفاتها
export const FONTS = {
  'ml-serif': { 400: [`${TH}seriftext-Regular.woff2`], 700: [`${TH}seriftext-Bold.woff2`] },
  'ml-sans': { 400: [`${TH}sans-Regular.woff2`], 700: [`${TH}sans-Bold.woff2`] },
  'ml-q': { 400: [`${ML}amiri-quran-arabic-400-normal.woff2`, `${ML}amiri-quran-latin-400-normal.woff2`] },
  'ml-amiri': { 400: [`${ML}amiri-arabic-400-normal.woff2`, `${ML}amiri-latin-400-normal.woff2`] },
  'ml-ruqaa': { 400: [`${ML}aref-ruqaa-arabic-700-normal.woff2`] },
};
/** خط من Google Fonts: نصّ تعريفه للصفحة، وملفاته بأوزانها للكتابة. */
const gf = {};
export const googleFont = (name, weights) => (gf[name] ??= fetch(`https://fonts.googleapis.com/css2?family=${name.replace(/ /g, '+')}${weights ? `:wght@${weights}` : ''}&display=swap`).then(async (r) => {
  if (!r.ok) throw new Error(`خط: ${r.status}`);
  const css = await r.text(), files = {};
  for (const m of css.matchAll(/(?:\/\*\s*([\w-]+)\s*\*\/\s*)?@font-face\s*\{([^}]*)\}/g)) {
    if (m[1] && !/^(arabic|latin)$/.test(m[1])) continue;
    const w = /font-weight:\s*(\d+)/.exec(m[2])?.[1] || '400', u = /url\(([^)]+)\)/.exec(m[2])[1].replace(/["']/g, '');
    (files[w] ||= []).push(`${u}#${w}`);
  }
  return { css, files };
}).catch((e) => { delete gf[name]; throw e; }));
export const fontUrl = (f) => (/^(https?:|\/)/.test(f) ? f : ROOT + f);

let HB = null;
const engine = () => (HB ??= Promise.all([import('../vendor/harfbuzz/index.js'), import('../vendor/woff2-decompress.js')]).then(([hb, w]) => ({ hb, unwoff: w.default })).catch((e) => { HB = null; throw e; }));
const loaded = {};
function loadFont(file) {
  return (loaded[file] ??= (async () => {
    const { hb, unwoff } = await engine();
    const [src, wght] = file.split('#'); // خط متغيّر الوزن: ملف واحد لأوزانه، والوزن بعد #
    const res = await fetch(fontUrl(src)); if (!res.ok) throw new Error(`خط: ${res.status}`);
    let b = new Uint8Array(await res.arrayBuffer());
    if (b[0] === 0x77 && b[1] === 0x4f && b[2] === 0x46 && b[3] === 0x32) b = await unwoff(b);
    const face = new hb.Face(new hb.Blob(b.slice().buffer)), font = new hb.Font(face), vf = !!table(b, 'fvar');
    if (vf && wght) font.setVariations([new hb.Variation('wght', +wght)]);
    return { file, wght: vf ? +wght || 400 : 0, hb, bytes: b, cff: b[0] === 0x4f, upem: face.upem, font, has: new Set(face.collectUnicodes()), shapes: new Map() };
  })().catch((e) => { delete loaded[file]; throw e; }));
}

const MARK = /[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u08D3-\u08FF\u200c-\u200f]/;
const F2 = (n) => { const s = n.toFixed(2); return s.includes('.') ? s.replace(/\.?0+$/, '') : s; };
const rgb = (c) => { // يقبل rgb() و color(srgb …) (ناتج color-mix)
  const n = (c.match(/-?[\d.]+(e-?\d+)?/g) || []).map(Number);
  if (n.length < 3) return null;
  const k = /^color\(/.test(c) ? 1 : 255;
  return { a: n.length > 3 ? n[3] : 1, v: n.slice(0, 3).map((x) => F2(Math.min(1, Math.max(0, x / k)))).join(' ') };
};

// ---------- قراءة ما صفّه المتصفح ----------
const cv = typeof document !== 'undefined' ? document.createElement('canvas').getContext('2d') : null;
const asc = {};
const ascent = (cs) => { // ارتفاع الخط فوق السطر، لمعرفة موضع السطر من مستطيل الكلمة
  const k = `${cs.fontWeight} ${cs.fontSize} ${cs.fontFamily}`;
  if (asc[k]) return asc[k];
  cv.font = k; const m = cv.measureText('ا'); return (asc[k] = [m.fontBoundingBoxAscent, m.fontBoundingBoxDescent]);
};
/** كلمات العنصر وخلفياته وخطوطه، بمواضعها منسوبةً إلى أعلى يساره. */
export function collect(root) {
  const o = root.getBoundingClientRect(), words = [], boxes = [], marks = [], range = document.createRange();
  for (const el of [root, ...root.querySelectorAll('*')]) {
    if (el.closest('svg') && el.tagName !== 'svg') continue;
    const cs = getComputedStyle(el), r = el.getBoundingClientRect(); if (!r.width && !r.height) continue;
    const x = r.left - o.left, y = r.top - o.top, w = r.width, h = r.height;
    if (el.dataset.draw) { marks.push({ k: el.dataset.draw, x, y, w, h, el }); continue; }
    const bg = rgb(cs.backgroundColor); if (bg && bg.a > 0 && w > 0) boxes.push({ x, y, w, h, c: bg.v });
    for (const [side, bx, by, bw, bh] of [['Top', x, y, w, 0], ['Bottom', x, y + h, w, 0], ['Left', x, y, 0, h], ['Right', x + w, y, 0, h]]) {
      const t = parseFloat(cs[`border${side}Width`]); if (!t || cs[`border${side}Style`] === 'none') continue;
      const c = rgb(cs[`border${side}Color`]); if (!c || !c.a) continue;
      boxes.push(bh ? { x: side === 'Left' ? bx : bx - t, y: by, w: t, h: bh, c: c.v } : { x: bx, y: side === 'Top' ? by : by - t, w: bw, h: t, c: c.v });
    }
  }
  const tw = document.createTreeWalker(root, NodeFilter.SHOW_TEXT);
  const styles = new Map();
  for (let n; (n = tw.nextNode());) {
    const p = n.parentElement; if (!p || p.closest('[data-draw]') || !n.data.trim()) continue;
    let st = styles.get(p);
    if (!st) {
      const cs = getComputedStyle(p), size = parseFloat(cs.fontSize), block = p.closest('p,li,h2,h3,h4,td,th,dt,dd,.v,.ay,.bl') || p;
      const [up, dn] = ascent(cs);
      st = { size, up, dn, lh: Math.max(parseFloat(cs.lineHeight) || size * 1.6, size), c: rgb(cs.color)?.v || '0 0 0', bold: +cs.fontWeight >= 600,
        fam: cs.fontFamily.split(',').map((x) => x.trim().replace(/["']/g, '')), block, nb: p.closest('.nb'), head: !!p.closest('h2,h3,h4,.kn,.sm') };
      styles.set(p, st);
    }
    // كلمة كلمة، وفي الكلمة: الأرقام وحدها، واللاتيني وحده، لأن اتجاهها غير اتجاه العربي
    const re = /[0-9٠-٩۰-۹]+|[A-Za-z\u00C0-\u024F]+|[^\s0-9٠-٩۰-۹A-Za-z\u00C0-\u024F]+/g;
    for (let m, cut = 0; (m = re.exec(n.data));) {
      if (cut > m.index && cut < m.index + m[0].length) { m[0] = m[0].slice(0, cut - m.index); re.lastIndex = cut; }
      range.setStart(n, m.index); range.setEnd(n, m.index + m[0].length);
      // قد تتجزأ الكلمة مستطيلات: على السطر الواحد تُضم، وإن انكسرت على سطرين كُتب كل جزء في سطره
      const all = [...range.getClientRects()].filter((q) => q.width); if (!all.length) continue;
      if (m[0].length > 1 && all.some((q) => Math.abs(q.top - all[0].top) > st.size * 0.6)) {
        let k = 1; const top = (i) => { range.setStart(n, m.index + i); range.setEnd(n, m.index + i + 1); return range.getClientRects()[0]?.top; }, t0 = top(0);
        while (k < m[0].length && Math.abs((top(k) ?? t0) - t0) <= st.size * 0.6) k++;
        if (k < m[0].length) { cut = m.index + k; re.lastIndex = m.index; continue; }
      }
      cut = 0;
      const L = Math.min(...all.map((q) => q.left)), r = { left: L, width: Math.max(...all.map((q) => q.right)) - L, top: all[0].top, height: all[0].height };
      // إن خالف ارتفاع المستطيل ارتفاع الخط (اختلاف المتصفحات) وُسِّط
      const base = r.top - o.top + st.up + (r.height - st.up - st.dn) / 2;
      words.push({ t: m[0], x: r.left - o.left, w: r.width, base, st, sp: /\s/.test(n.data[m.index + m[0].length] || ' '), ltr: !/[^0-9٠-٩۰-۹A-Za-z\u00C0-\u024F]/.test(m[0]) });
    }
  }
  return { words, boxes, marks, w: o.width, h: o.height };
}

// ---------- الكتابة ----------
const hex16 = (s) => { let h = ''; for (let i = 0; i < s.length; i++) h += s.charCodeAt(i).toString(16).padStart(4, '0'); return h.toUpperCase(); };
async function deflate(bytes) {
  if (typeof CompressionStream === 'undefined') return null;
  return new Uint8Array(await new Response(new Blob([bytes]).stream().pipeThrough(new CompressionStream('deflate'))).arrayBuffer());
}
let SUB = null;
const subsetter = () => (SUB ??= fetch(new URL('vendor/harfbuzz/harfbuzz-subset.wasm', ROOT)).then((r) => r.arrayBuffer()).then((b) => WebAssembly.instantiate(b, {}))
  .then(({ instance }) => { instance.exports._initialize?.(); return instance.exports; }).catch((e) => { SUB = null; throw e; }));
const tag = (t) => [...t].reduce((n, c) => (n << 8) | c.charCodeAt(0), 0) >>> 0;
/** الخط مقتصرًا على الحروف المستعملة، بأرقامها فيه. */
function subset(X, bytes, gids, wght) {
  const n = bytes.length, at = X.malloc(n); new Uint8Array(X.memory.buffer).set(bytes, at);
  const blob = X.hb_blob_create(at, n, 2, 0, 0), face = X.hb_face_create(blob, 0), input = X.hb_subset_input_create_or_fail();
  const set = X.hb_subset_input_glyph_set(input); gids.forEach((g) => X.hb_set_add(set, g));
  const drop = X.hb_subset_input_set(input, 3); ['GSUB', 'GPOS', 'GDEF', 'DSIG', 'STAT'].forEach((t) => X.hb_set_add(drop, tag(t)));
  if (wght) { X.hb_subset_input_pin_all_axes_to_default(input, face); X.hb_subset_input_pin_axis_location(input, face, tag('wght'), wght); }
  X.hb_subset_input_set_flags(input, 3); // بلا تلميحات، وبأرقام الحروف كما هي
  const out = X.hb_subset_or_fail(face, input); if (!out) throw new Error('subset');
  const ob = X.hb_face_reference_blob(out), p = X.hb_blob_get_data(ob, 0), len = X.hb_blob_get_length(ob), res = new Uint8Array(X.memory.buffer).slice(p, p + len);
  X.hb_blob_destroy(ob); X.hb_face_destroy(out); X.hb_subset_input_destroy(input); X.hb_face_destroy(face); X.hb_blob_destroy(blob); X.free(at);
  return res;
}
function table(b, name) { // جدول من ملف خط sfnt
  const d = new DataView(b.buffer, b.byteOffset), n = d.getUint16(4);
  for (let i = 0; i < n; i++) if (d.getUint32(12 + i * 16) === tag(name)) return b.subarray(d.getUint32(12 + i * 16 + 8), d.getUint32(12 + i * 16 + 8) + d.getUint32(12 + i * 16 + 12));
  return null;
}

/** pages: [{w, h, bg, parts: [{words, boxes, marks, dx, dy}]}] بوحدة بكسل المتصفح (٩٦ في البوصة)؛ يرجع Blob. */
export async function write(pages, { title = '', families = {}, link = '', draw = {}, onStep } = {}) {
  const K = 0.75, fams = { ...FONTS, ...families }, need = new Set();
  const filesOf = (st) => (st.files ??= st.fam.flatMap((f) => { const x = fams[f]; return x ? x[st.bold && x[700] ? 700 : 400] : []; }));
  pages.forEach((p) => p.parts.forEach((x) => x.words.forEach((w) => filesOf(w.st).forEach((f) => need.add(f)))));
  const F = {}; await Promise.all([...need].map(async (f) => { F[f] = await loadFont(f); }));

  // رموز الحروف في الملف. خطوط TrueType: رمز لكل حرف مع نصه (فالشكل الواحد قد يكون لحرفين ينفصل نقطهما)، وخطوط CFF: الرمز رقم الحرف في الخط
  const used = new Map();
  const code = (f, gid, uni) => {
    let u = used.get(f); if (!u) used.set(f, u = { i: used.size, by: new Map(), list: [], cff: f.cff });
    const k = u.cff ? gid : `${gid}|${uni}`; let c = u.by.get(k);
    if (!c) { c = { n: u.cff ? gid : u.list.length + 1, gid, uni }; u.by.set(k, c); u.list.push(c); } else if (!c.uni) c.uni = uni;
    return { s: u.i, n: c.n };
  };
  const shape = (f, t, ltr) => {
    const k = (ltr ? '>' : '<') + t; let s = f.shapes.get(k); if (s) return s;
    const b = new f.hb.Buffer(); b.addText(t); b.setDirection(ltr ? f.hb.Direction.LTR : f.hb.Direction.RTL);
    b.setScript(/[A-Za-z]/.test(t) ? 'Latn' : 'Arab'); b.setLanguage('ar'); b.setClusterLevel(f.hb.ClusterLevel.MONOTONE_CHARACTERS); f.hb.shape(f.font, b);
    const g = b.getGlyphInfosAndPositions(), cl = [...new Set(g.map((x) => x.cluster))].sort((x, y) => x - y);
    const said = new Set(); // نص الحرف على أول أشكاله، ولا يتكرر على نقطه المنفصلة
    g.filter((i) => i.xAdvance).concat(g).forEach((i) => { if (!said.has(i.cluster)) { said.add(i.cluster); i.lead = true; } });
    let x = 0; s = { g: [], w: 0 };
    for (const i of g) {
      const e = cl[cl.indexOf(i.cluster) + 1] ?? t.length;
      s.g.push({ gid: i.codepoint, x: x + (i.xOffset || 0), y: i.yOffset || 0, u: i.lead ? t.slice(i.cluster, e) : '' }); x += i.xAdvance || 0;
    }
    s.w = x; if (!ltr) s.g.reverse();
    f.shapes.set(k, s); return s;
  };
  // تقسيم الكلمة على الخطوط: أول خط في القائمة فيه الحرف، والحركة تتبع حرفها
  const split = (w) => {
    const fs = filesOf(w.st).map((f) => F[f]); if (!fs.length) return [];
    const out = []; let cur = null;
    for (const ch of w.t) {
      const f = cur && MARK.test(ch) && cur.f.has.has(ch.codePointAt(0)) ? cur.f : fs.find((x) => x.has.has(ch.codePointAt(0)));
      if (!f) continue;
      if (cur && cur.f === f) cur.t += ch; else out.push(cur = { f, t: ch });
    }
    return out;
  };

  const objs = [null]; // [نص الكائن] أو {d, s: بايتات}
  const add = (o) => objs.push(o) - 1;
  const stream = async (d, s) => { const raw = typeof s === 'string' ? new TextEncoder().encode(s) : s; const z = await deflate(raw); return { d: `${d}${z ? ' /Filter /FlateDecode' : ''}`, s: z || raw }; };
  const cat = add(null), tree = add(null), res = add(null), kids = [], xo = {};

  let done = 0;
  for (const pg of pages) {
    const H = pg.h * K; let s = '', annots = '';
    const Y = (y) => H - y * K;
    if (pg.bg) s += `${rgb(pg.bg).v} rg 0 0 ${F2(pg.w * K)} ${F2(H)} re f\n`;
    for (const p of pg.parts) {
      for (const b of p.boxes) s += `${b.c} rg ${F2((b.x + p.dx) * K)} ${F2(Y(b.y + p.dy + b.h))} ${F2(b.w * K)} ${F2(b.h * K)} re f\n`;
      for (const m of p.marks) {
        const d = draw[m.k]?.(m); if (!d) continue;
        const X = (m.x + p.dx) * K, B = Y(m.y + p.dy + m.h);
        if (d.rects) s += `${rgb(d.color).v} rg q ${F2(m.w * K / d.n)} 0 0 ${F2(-m.h * K / d.n)} ${F2(X)} ${F2(B + m.h * K)} cm ${d.rects.map((r) => `${r.join(' ')} re`).join('\n')} f Q\n`;
        if (d.jpeg) {
          xo[m.k] ??= add({ d: `/Type /XObject /Subtype /Image /Width ${d.pw} /Height ${d.ph} /ColorSpace /DeviceRGB /BitsPerComponent 8 /Filter /DCTDecode`, s: d.jpeg });
          s += `q ${F2(m.w * K)} 0 0 ${F2(m.h * K)} ${F2(X)} ${F2(B)} cm /I${xo[m.k]} Do Q\n`;
        }
        if (d.link && link) annots += `<</Type /Annot /Subtype /Link /Border [0 0 0] /Rect [${F2(X)} ${F2(B)} ${F2(X + m.w * K)} ${F2(B + m.h * K)}] /A <</S /URI /URI (${encodeURI(link).replace(/[()\\]/g, '\\$&')})>>>>`;
      }
      s += 'BT\n'; let col = '', fnt = '', ox = 0, oy = 0;
      for (const w of p.words) {
        if (w.st.c !== col) { col = w.st.c; s += `${col} rg\n`; }
        const parts = split(w); if (!parts.length) continue;
        const runs = parts.map((r) => ({ f: r.f, s: shape(r.f, r.t, w.ltr), k: w.st.size / r.f.upem }));
        let x = w.ltr ? w.x : w.x + (w.w + runs.reduce((t, r) => t + r.s.w * r.k, 0)) / 2; // يُوسَّط الفرق الدقيق إن كان
        for (const r of runs) {
          const wd = r.s.w * r.k; if (!w.ltr) x -= wd;
          for (const g of r.s.g) {
            const c = code(r.f, g.gid, g.u), fk = `/T${c.s} ${F2(w.st.size * K)} Tf\n`;
            if (fk !== fnt) { fnt = fk; s += fk; }
            const gx = (x + g.x * r.k + p.dx) * K, gy = Y(w.base + p.dy) + g.y * r.k * K, dx = F2(gx - ox), dy = F2(gy - oy);
            ox += +dx; oy += +dy;
            s += `${dx} ${dy} Td<${c.n.toString(16).padStart(4, '0')}>Tj\n`;
          }
          if (w.ltr) x += wd;
        }
      }
      s += 'ET\n';
    }
    const body = add(await stream('', s));
    kids.push(add(`<</Type /Page /Parent ${tree} 0 R /MediaBox [0 0 ${F2(pg.w * K)} ${F2(H)}] /Resources ${res} 0 R /Contents ${body} 0 R${annots ? ` /Annots [${annots}]` : ''}>>`));
    if (++done % 4 === 0) { onStep?.(done, pages.length); await new Promise((r) => setTimeout(r)); }
  }

  const fontRefs = [], X = await subsetter();
  for (const [f, u] of used) {
    const k = 1000 / f.upem, sub = subset(X, f.bytes, [...new Set(u.list.map((c) => c.gid))], f.wght), hx = (n) => n.toString(16).padStart(4, '0');
    const file = add(await stream(u.cff ? '/Subtype /CIDFontType0C' : `/Length1 ${sub.length}`, u.cff ? table(sub, 'CFF ') : sub));
    const e = f.font.hExtents(), name = `AAAAA${String.fromCharCode(65 + u.i % 26)}+${/([^/]+)\.\w+$/.exec(f.file.split('#')[0])[1].replace(/[^A-Za-z0-9-]/g, '')}`;
    const desc = add(`<</Type /FontDescriptor /FontName /${name} /Flags 4 /FontBBox [-1000 -1000 3000 2000] /ItalicAngle 0 /Ascent ${F2(e.ascender * k)} /Descent ${F2(e.descender * k)} /CapHeight 700 /StemV 80 /${u.cff ? 'FontFile3' : 'FontFile2'} ${file} 0 R>>`);
    let map = '';
    if (!u.cff) { const m = new Uint8Array((u.list.length + 1) * 2); u.list.forEach((c) => { m[c.n * 2] = c.gid >> 8; m[c.n * 2 + 1] = c.gid & 255; }); map = ` /CIDToGIDMap ${add(await stream('', m))} 0 R`; }
    const W = u.list.map((c) => `${c.n} [${F2(f.font.glyphHAdvance(c.gid) * k)}]`).join(' ');
    const df = add(`<</Type /Font /Subtype /${u.cff ? 'CIDFontType0' : 'CIDFontType2'} /BaseFont /${name} /CIDSystemInfo <</Registry (Adobe) /Ordering (Identity) /Supplement 0>> /FontDescriptor ${desc} 0 R /DW 0 /W [${W}]${map}>>`);
    let cm = '/CIDInit /ProcSet findresource begin 12 dict begin begincmap /CIDSystemInfo <</Registry (Adobe) /Ordering (UCS) /Supplement 0>> def /CMapName /Adobe-Identity-UCS def /CMapType 2 def 1 begincodespacerange <0000> <FFFF> endcodespacerange\n';
    const uni = u.list.filter((c) => c.uni);
    for (let j = 0; j < uni.length; j += 100) { const c = uni.slice(j, j + 100); cm += `${c.length} beginbfchar\n${c.map((x) => `<${hx(x.n)}> <${hex16(x.uni)}>`).join('\n')}\nendbfchar\n`; }
    const tu = add(await stream('', `${cm}endcmap CMapName currentdict /CMap defineresource pop end end`));
    fontRefs.push(`/T${u.i} ${add(`<</Type /Font /Subtype /Type0 /BaseFont /${name} /Encoding /Identity-H /DescendantFonts [${df} 0 R] /ToUnicode ${tu} 0 R>>`)} 0 R`);
  }
  objs[cat] = `<</Type /Catalog /Pages ${tree} 0 R /Lang (ar) /ViewerPreferences <</Direction /R2L /DisplayDocTitle true>>>>`;
  objs[tree] = `<</Type /Pages /Kids [${kids.map((k) => `${k} 0 R`).join(' ')}] /Count ${kids.length}>>`;
  objs[res] = `<</Font <<${fontRefs.join(' ')}>> /XObject <<${Object.values(xo).map((n) => `/I${n} ${n} 0 R`).join(' ')}>>>>`;
  const info = add(`<</Title <FEFF${hex16(title)}> /Creator <FEFF${hex16('مثابة')}>>>`);

  const enc = new TextEncoder(), out = [], off = []; let len = 0;
  const put = (x) => { const b = typeof x === 'string' ? enc.encode(x) : x; out.push(b); len += b.length; };
  put('%PDF-1.7\n'); put(new Uint8Array([37, 226, 227, 207, 211, 10]));
  objs.forEach((ob, i) => {
    if (!i) return; off[i] = len;
    if (typeof ob === 'string') put(`${i} 0 obj\n${ob}\nendobj\n`);
    else { put(`${i} 0 obj\n<<${ob.d} /Length ${ob.s.length}>>\nstream\n`); put(ob.s); put('\nendstream\nendobj\n'); }
  });
  const at = len;
  put(`xref\n0 ${objs.length}\n0000000000 65535 f \n${off.slice(1).map((n) => `${String(n).padStart(10, '0')} 00000 n \n`).join('')}trailer\n<</Size ${objs.length} /Root ${cat} 0 R /Info ${info} 0 R>>\nstartxref\n${at}\n%%EOF`);
  return new Blob(out, { type: 'application/pdf' });
}
