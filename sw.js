// Najpierw sieć, a bez zasięgu ostatnia zapisana wersja.
const CACHE = 'sandacz-16';
const FILES = ['./', 'index.html', 'logo.webp', 'manifest.webmanifest', 'icon-192.png', 'icon-512.png',
  'zdjecia/polow.jpg', 'zdjecia/cukrownia.jpg', 'zdjecia/brzeg.jpg', 'zdjecia/staw.jpg', 'zdjecia/odstojniki.jpg', 'zdjecia/srodkowy.jpg', 'zdjecia/z-lotu.jpg',
  'czcionki/source-sans-3-latin-400-normal.woff2', 'czcionki/source-sans-3-latin-600-normal.woff2', 'czcionki/source-sans-3-latin-700-normal.woff2', 'czcionki/source-sans-3-latin-ext-400-normal.woff2', 'czcionki/source-sans-3-latin-ext-600-normal.woff2', 'czcionki/source-sans-3-latin-ext-700-normal.woff2', 'czcionki/zilla-slab-latin-600-normal.woff2', 'czcionki/zilla-slab-latin-700-normal.woff2', 'czcionki/zilla-slab-latin-ext-600-normal.woff2', 'czcionki/zilla-slab-latin-ext-700-normal.woff2'];
self.addEventListener('install', e => e.waitUntil(caches.open(CACHE).then(c => c.addAll(FILES)).then(() => self.skipWaiting())));
self.addEventListener('activate', e => e.waitUntil(
  caches.keys().then(ks => Promise.all(ks.filter(k => k.startsWith('sandacz-') && k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim())));
self.addEventListener('fetch', e => {
  if (e.request.method !== 'GET') return;
  e.respondWith(fetch(e.request).then(r => {
    if (r.ok) { const copy = r.clone(); e.waitUntil(caches.open(CACHE).then(c => c.put(e.request, copy))); }
    return r;
  }).catch(async () => (await caches.match(e.request)) || (e.request.mode === 'navigate' ? caches.match('index.html') : Response.error())));
});
