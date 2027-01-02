// Najpierw sieć, a bez zasięgu ostatnia zapisana wersja.
const CACHE = 'sandacz-18';
const FILES = ['./', 'index.html', 'logo.webp', 'logo/start.mp4', 'manifest.webmanifest', 'icon-192.png', 'icon-512.png',
  'zdjecia/polow.jpg', 'zdjecia/cukrownia.jpg', 'zdjecia/brzeg.jpg', 'zdjecia/staw.jpg', 'zdjecia/odstojniki.jpg', 'zdjecia/srodkowy.jpg', 'zdjecia/z-lotu.jpg',
  'ryby/sandacz.webp', 'ryby/szczupak.webp', 'ryby/sum.webp', 'ryby/bolen.webp', 'ryby/okon.webp', 'ryby/jaz.webp', 'ryby/klen.webp', 'ryby/karp.webp', 'ryby/plotka.webp', 'ryby/jesiotr.webp', 'ryby/ukleja.webp', 'ryby/wegorz.webp', 'ryby/lin.webp', 'ryby/amur.webp', 'ryby/wzdrega.webp', 'ryby/leszcz.webp', 'ryby/tolpyga.webp', 'ryby/piskorz.webp', 'ryby/lipien.webp', 'ryby/brzana.webp', 'ryby/mietus.webp', 'ryby/troc.webp', 'ryby/krap.webp', 'ryby/jazgarz.webp', 'ryby/zlota.webp', 'ryby/blekitna.webp',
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
