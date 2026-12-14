// تعاهد: تسجيل تلاوة الطالب لورده، ليسمعها بجانب القارئ. التسجيلات في المتصفح وحده (IndexedDB)، لا تُرفع ولا تُزامَن.
const DB = 'taahud-rec', ST = 'rec';
const AR = '٠١٢٣٤٥٦٧٨٩';
const ar = (n) => String(n).replace(/\d/g, (d) => AR[+d]);
const esc = (s) => String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));

function db() {
  return new Promise((res, rej) => {
    const q = indexedDB.open(DB, 1);
    q.onupgradeneeded = () => q.result.createObjectStore(ST, { keyPath: 'id', autoIncrement: true }).createIndex('key', 'key');
    q.onsuccess = () => res(q.result); q.onerror = () => rej(q.error);
  });
}
const tx = async (mode, f) => { const d = await db(); return new Promise((res, rej) => { const t = d.transaction(ST, mode); const r = f(t.objectStore(ST)); t.oncomplete = () => res(r?.result); t.onerror = () => rej(t.error); }); };
const list = (key) => tx('readonly', (s) => s.index('key').getAll(key));
const add = (rec) => tx('readwrite', (s) => s.add(rec));
const del = (id) => tx('readwrite', (s) => s.delete(id));
const mmss = (ms) => { const s = Math.round(ms / 1000); return `${ar(Math.floor(s / 60))}:${ar(String(s % 60).padStart(2, '0'))}`; };

// box: مكان الأزرار والقائمة؛ getKey: مفتاح الورد الحالي (التاريخ والجزء)؛ onCompare: يشغّل القارئ للمقارنة
export function createRecorder(box, { getKey, onCompare }) {
  const R = { mr: null, chunks: [], t0: 0, timer: 0, urls: [] };
  async function draw(msg = '') {
    R.urls.forEach((u) => URL.revokeObjectURL(u)); R.urls = [];
    const key = getKey();
    const recs = key ? (await list(key).catch(() => [])) : [];
    const recording = R.mr && R.mr.state === 'recording';
    box.innerHTML = `
      <div class="tr-bar">
        <button type="button" class="tr-btn${recording ? ' on' : ''}" data-r="${recording ? 'stop' : 'start'}">${recording ? '⏹ إنهاء التسجيل' : '🎙 سجّل تلاوتي'}</button>
        ${recording ? `<span class="tr-t" aria-live="polite">${mmss(Date.now() - R.t0)}</span>` : ''}
        ${recs.length && onCompare ? `<button type="button" class="tr-cmp" data-r="cmp">استمع إلى القارئ للمقارنة</button>` : ''}
      </div>
      ${msg ? `<p class="tp-msg">${esc(msg)}</p>` : ''}
      ${recs.length ? `<ol class="tr-list">${recs.reverse().map((r) => { const u = URL.createObjectURL(r.blob); R.urls.push(u); return `
        <li><audio controls preload="none" src="${u}"></audio><small>${new Date(r.at).toLocaleTimeString('ar-u-nu-arab', { hour: 'numeric', minute: '2-digit' })} · ${mmss(r.dur)}</small>
          <button type="button" class="tr-del" data-del="${r.id}" aria-label="حذف التسجيل">حذف</button></li>`; }).join('')}</ol>
        <p class="meta">التسجيلات محفوظة في هذا المتصفح وحده.</p>` : ''}`;
  }
  async function start() {
    if (!navigator.mediaDevices?.getUserMedia || !window.MediaRecorder) return draw('متصفحك لا يدعم التسجيل.');
    let stream;
    try { stream = await navigator.mediaDevices.getUserMedia({ audio: true }); } catch { return draw('لم يُسمح باستعمال الميكروفون.'); }
    const key = getKey();
    R.chunks = []; R.mr = new MediaRecorder(stream); R.t0 = Date.now();
    R.mr.ondataavailable = (e) => e.data.size && R.chunks.push(e.data);
    R.mr.onstop = async () => {
      stream.getTracks().forEach((t) => t.stop()); clearInterval(R.timer);
      const blob = new Blob(R.chunks, { type: R.mr.mimeType || 'audio/webm' });
      if (blob.size) await add({ key, at: Date.now(), dur: Date.now() - R.t0, blob }).catch(() => draw('تعذّر حفظ التسجيل.'));
      R.mr = null; draw();
    };
    R.mr.start();
    R.timer = setInterval(() => { const t = box.querySelector('.tr-t'); if (t) t.textContent = mmss(Date.now() - R.t0); }, 500);
    draw();
  }
  box.addEventListener('click', async (e) => {
    const r = e.target.closest('[data-r]')?.dataset.r;
    if (r === 'start') return start();
    if (r === 'stop') return R.mr?.stop();
    if (r === 'cmp') return onCompare?.();
    const d = e.target.closest('[data-del]');
    if (d) { await del(+d.dataset.del); draw(); }
  });
  return { draw, stop: () => R.mr?.stop() };
}
