const SITE_HOST = "codexstories.com";
const SITE_ORIGIN = `https://${SITE_HOST}`;
const DEFAULT_INDEXNOW_KEY = "codex2026indexnow8a9f4c3e7b1d5e2a";

function getIndexNowKey() {
  return String(process.env.INDEXNOW_KEY || DEFAULT_INDEXNOW_KEY).trim();
}

function normalizeUrlSlug(raw) {
  return String(raw || "")
    .trim()
    .toLowerCase()
    .replace(/^@+/, "")
    .replace(/[^a-z0-9._-]/g, "");
}

function buildStoryCanonicalUrl(storyId, storyData = {}) {
  const usernameSlug = normalizeUrlSlug(
    storyData.authorUsername || storyData.username || "",
  );
  if (usernameSlug) {
    return `${SITE_ORIGIN}/story/${usernameSlug}/${storyId}`;
  }
  return `${SITE_ORIGIN}/story/${storyId}`;
}

/**
 * Submits one or more changed URLs to IndexNow (which automatically fans out to
 * Bing, Yahoo, DuckDuckGo, Yandex, Seznam, and Naver in a single request).
 */
async function submitUrlsToIndexNow(urlList) {
  const cleanUrls = [...new Set((urlList || []).filter((u) => typeof u === "string" && u.startsWith(SITE_ORIGIN)))];
  if (cleanUrls.length === 0) return { ok: false, skipped: true };

  const key = getIndexNowKey();
  const payload = {
    host: SITE_HOST,
    key,
    keyLocation: `${SITE_ORIGIN}/${key}.txt`,
    urlList: cleanUrls.slice(0, 100),
  };

  try {
    const res = await fetch("https://api.indexnow.org/indexnow", {
      method: "POST",
      headers: { "Content-Type": "application/json; charset=utf-8" },
      body: JSON.stringify(payload),
    });
    if (!res.ok) {
      console.warn(`IndexNow non-2xx response (${res.status}) for ${cleanUrls.length} URL(s).`);
      return { ok: false, status: res.status };
    }
    console.log(`IndexNow synced ${cleanUrls.length} URL(s): ${cleanUrls.join(", ")}`);
    return { ok: true, status: res.status, count: cleanUrls.length };
  } catch (err) {
    console.warn("IndexNow request failed:", err?.message || err);
    return { ok: false, error: err?.message || "network_error" };
  }
}

module.exports = {
  SITE_HOST,
  SITE_ORIGIN,
  DEFAULT_INDEXNOW_KEY,
  getIndexNowKey,
  buildStoryCanonicalUrl,
  submitUrlsToIndexNow,
};
