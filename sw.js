const CACHE="bibaher-app-v88";
const CORE=["./","./index.html","./manifest.webmanifest","./telegram-logo.png", "./logo3-192.png","./logo3-512.png","./logo3-maskable-192.png","./logo3-maskable-512.png"];
self.addEventListener("install",e=>{self.skipWaiting();e.waitUntil(caches.open(CACHE).then(c=>c.addAll(CORE)))});
self.addEventListener("activate",e=>e.waitUntil(caches.keys().then(keys=>Promise.all(keys.filter(k=>k!==CACHE).map(k=>caches.delete(k)))).then(()=>self.clients.claim())));
// Same-origin files: serve from cache fast, refresh in background so the next open gets the new version
self.addEventListener("fetch",e=>{
  if(e.request.method!=="GET")return;
  if(new URL(e.request.url).origin!==location.origin)return;
  e.respondWith(caches.match(e.request).then(hit=>{
    const net=fetch(e.request).then(res=>{if(res&&res.ok){const copy=res.clone();caches.open(CACHE).then(c=>c.put(e.request,copy))}return res}).catch(()=>hit||caches.match("./index.html"));
    return hit||net;
  }));
});
