// Kill-switch service worker to cleanly unregister legacy Flutter Web SW
// and remove stale caches when migrating users to Next.js web.
self.addEventListener("install", () => {
  self.skipWaiting();
});

self.addEventListener("activate", (event) => {
  event.waitUntil(
    (async () => {
      try {
        const keys = await caches.keys();
        await Promise.all(keys.map((k) => caches.delete(k)));
      } catch {
        // Ignore cache deletion errors
      }
      try {
        await self.registration.unregister();
      } catch {
        // Ignore unregister errors
      }
      try {
        const clients = await self.clients.matchAll({ type: "window" });
        for (const client of clients) {
          client.navigate(client.url);
        }
      } catch {
        // Ignore navigation errors
      }
    })()
  );
});
