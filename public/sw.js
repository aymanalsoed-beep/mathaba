// عامل مثابة: يجعلها تطبيقًا قابلًا للتثبيت، ويُبقي ما قرأه القارئ متاحًا بلا إنترنت.
// - الصفحات (HTML) وفهرس المصحف: من الشبكة أولًا، وتُحفظ نسخة للرجوع إليها بلا اتصال (آخر 400 صفحة).
// - الملفات الثابتة ذات البصمة (/_astro/) وخطوط صفحات المصحف وخطوط Google: من النسخة المحفوظة أولًا.
// - ما نزّله القارئ من «الإعدادات ← الملفات» (المصحف كاملًا، وكتب المكتبة): في مخزن -books لا يُقلَّم، ويُقرأ إذا انقطع الاتصال.
// ما سوى ذلك (بيانات الأقسام وغيرها) يمرّ إلى الشبكة كما هو.
const V = 'mathaba-v1';
const PAGES = `${V}-pages`, STATIC = `${V}-static`;
const MAX_PAGES = 400;

self.addEventListener('install', (e) => {
  e.waitUntil(caches.open(PAGES).then((c) => c.addAll(['./', './fihris.json'])).catch(() => {}));
  self.skipWaiting();
});
self.addEventListener('activate', (e) => {
  e.waitUntil(caches.keys().then((ks) => Promise.all(ks.filter((k) => !k.startsWith(`${V}-`)).map((k) => caches.delete(k))))
    .then(() => self.clients.claim()));
});

async function trim() {
  const c = await caches.open(PAGES);
  const ks = await c.keys();
  for (let i = 0; i < ks.length - MAX_PAGES; i++) await c.delete(ks[i]);
}

self.addEventListener('fetch', (e) => {
  const r = e.request;
  if (r.method !== 'GET') return;
  const u = new URL(r.url);
  const path = decodeURIComponent(u.pathname);
  const google = u.host === 'fonts.gstatic.com' || u.host === 'fonts.googleapis.com';
  if (u.origin !== location.origin && !google) return;
  if (google || path.startsWith('/_astro/') || path.startsWith('/fonts/pages/')) {
    e.respondWith(caches.match(r).then((m) => m || fetch(r).then((res) => {
      if (res.ok || res.type === 'opaque') { const cp = res.clone(); caches.open(STATIC).then((c) => c.put(r, cp)); }
      return res;
    })));
    return;
  }
  const page = r.mode === 'navigate' || path === '/fihris.json' || path === '/tahzib.json' || /^\/صفحة\/\d+\/$/.test(path);
  // ما نزّله القارئ من الإعدادات (مخزن ${V}-books): الكتب وفهارسها وفهرس الآيات، من الشبكة أولًا ثم من المحفوظ
  if (!page) {
    if (/^\/(?:[^/]+\/)?(?:data\/(?:lib|search)\/|_astro\/)/.test(path)) e.respondWith(fetch(r).catch(() => caches.match(r, { ignoreSearch: true }).then((m) => m || Response.error())));
    return;
  }
  e.respondWith(fetch(r).then((res) => {
    if (res.ok && res.type === 'basic') { const cp = res.clone(); caches.open(PAGES).then((c) => c.put(r, cp)).then(trim); }
    return res;
  }).catch(() => caches.match(r, { ignoreSearch: true }).then((m) => m || caches.match('./'))));
});
