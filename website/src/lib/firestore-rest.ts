import { firebaseConfig } from "./firebase-config";

const FIRESTORE_REST_BASE = `https://firestore.googleapis.com/v1/projects/${firebaseConfig.projectId}/databases/(default)/documents`;

// In-memory TTL + singleflight cache shared across requests within the Cloud Run instance.
// Next.js 16 fetch() Data Cache does NOT cache POST requests (`:runQuery`), and
// Cloud Functions runs Next.js in `minimalMode: true`, so without this layer every SSR
// request hits Firestore fresh.
interface CacheEntry<T> {
  value: T;
  expiresAt: number;
}

interface FirestoreMemoryCacheState {
  entries: Map<string, CacheEntry<unknown>>;
  inFlight: Map<string, Promise<unknown>>;
}

const MAX_CACHE_ENTRIES = 600;
const NEGATIVE_DOC_TTL_MS = 30 * 1000;

function getCacheState(): FirestoreMemoryCacheState {
  const g = globalThis as typeof globalThis & {
    __codexFirestoreRestCache?: FirestoreMemoryCacheState;
  };
  if (!g.__codexFirestoreRestCache) {
    g.__codexFirestoreRestCache = {
      entries: new Map(),
      inFlight: new Map(),
    };
  }
  return g.__codexFirestoreRestCache;
}

function pruneCacheIfNeeded(entries: Map<string, CacheEntry<unknown>>, now: number) {
  if (entries.size < MAX_CACHE_ENTRIES) return;
  for (const [k, v] of entries.entries()) {
    if (v.expiresAt <= now) {
      entries.delete(k);
    }
  }
  // Evict oldest keys (Map preserves insertion order) if still above cap
  while (entries.size >= MAX_CACHE_ENTRIES) {
    const oldestKey = entries.keys().next().value;
    if (oldestKey === undefined) break;
    entries.delete(oldestKey);
  }
}

async function withMemoryTtlCache<T>(
  cacheKey: string,
  ttlSeconds: number,
  loader: () => Promise<{ value: T; cacheable: boolean; ttlMsOverride?: number }>
): Promise<T> {
  if (ttlSeconds <= 0) {
    const fresh = await loader();
    return fresh.value;
  }

  const state = getCacheState();
  const now = Date.now();
  const hit = state.entries.get(cacheKey);
  if (hit && hit.expiresAt > now) {
    return hit.value as T;
  }
  if (hit) {
    state.entries.delete(cacheKey);
  }

  const pending = state.inFlight.get(cacheKey);
  if (pending) {
    return pending as Promise<T>;
  }

  const clampedTtlMs = Math.min(3600, Math.max(30, ttlSeconds)) * 1000;
  const promise = (async () => {
    try {
      const result = await loader();
      if (result.cacheable) {
        const writeNow = Date.now();
        pruneCacheIfNeeded(state.entries, writeNow);
        const effectiveTtl = result.ttlMsOverride ?? clampedTtlMs;
        state.entries.set(cacheKey, {
          value: result.value,
          expiresAt: writeNow + effectiveTtl,
        });
      }
      return result.value;
    } finally {
      state.inFlight.delete(cacheKey);
    }
  })();

  state.inFlight.set(cacheKey, promise);
  return promise;
}

interface FirestoreValue {
  nullValue?: null;
  booleanValue?: boolean;
  integerValue?: string;
  doubleValue?: number;
  timestampValue?: string;
  stringValue?: string;
  bytesValue?: string;
  referenceValue?: string;
  arrayValue?: { values?: FirestoreValue[] };
  mapValue?: { fields?: Record<string, FirestoreValue> };
}

export interface FirestoreRestDoc {
  name: string;
  fields?: Record<string, FirestoreValue>;
  createTime?: string;
  updateTime?: string;
}

function decodeValue(val?: FirestoreValue): unknown {
  if (!val) return null;
  if ("nullValue" in val) return null;
  if ("booleanValue" in val) return Boolean(val.booleanValue);
  if ("integerValue" in val) return Number(val.integerValue);
  if ("doubleValue" in val) return Number(val.doubleValue);
  if ("timestampValue" in val) return val.timestampValue ?? "";
  if ("stringValue" in val) return val.stringValue ?? "";
  if ("referenceValue" in val) return val.referenceValue ?? "";
  if ("arrayValue" in val) {
    return (val.arrayValue?.values || []).map((v) => decodeValue(v));
  }
  if ("mapValue" in val) {
    const out: Record<string, unknown> = {};
    const fields = val.mapValue?.fields || {};
    for (const [k, v] of Object.entries(fields)) {
      out[k] = decodeValue(v);
    }
    return out;
  }
  return null;
}

export function extractDocId(resourceName?: string): string {
  if (!resourceName) return "";
  const parts = resourceName.split("/");
  return parts[parts.length - 1] || "";
}

export function decodeDocument<T = Record<string, unknown>>(
  doc: FirestoreRestDoc
): { id: string; data: T } {
  const out: Record<string, unknown> = {};
  const fields = doc.fields || {};
  for (const [k, v] of Object.entries(fields)) {
    out[k] = decodeValue(v);
  }
  return {
    id: extractDocId(doc.name),
    data: out as T,
  };
}

function encodeValue(val: unknown): FirestoreValue {
  if (val === null || val === undefined) return { nullValue: null };
  if (typeof val === "boolean") return { booleanValue: val };
  if (typeof val === "number") {
    return Number.isInteger(val)
      ? { integerValue: String(val) }
      : { doubleValue: val };
  }
  return { stringValue: String(val) };
}

export async function getFirestoreDoc(
  docPath: string,
  revalidateSeconds = 120
): Promise<{ id: string; data: Record<string, unknown> } | null> {
  const cacheKey = `doc:${docPath}`;
  return withMemoryTtlCache(cacheKey, revalidateSeconds, async () => {
    try {
      const url = `${FIRESTORE_REST_BASE}/${docPath}?key=${firebaseConfig.apiKey}`;
      const res = await fetch(url, {
        next: { revalidate: revalidateSeconds },
      });
      if (res.status === 404) {
        return { value: null, cacheable: true, ttlMsOverride: NEGATIVE_DOC_TTL_MS };
      }
      if (!res.ok) {
        return { value: null, cacheable: false };
      }
      const json = (await res.json()) as FirestoreRestDoc;
      if (!json.name) {
        return { value: null, cacheable: true, ttlMsOverride: NEGATIVE_DOC_TTL_MS };
      }
      return { value: decodeDocument(json), cacheable: true };
    } catch {
      return { value: null, cacheable: false };
    }
  });
}

export type FilterOp = "EQUAL" | "ARRAY_CONTAINS" | "IN";

export interface RestWhere {
  field: string;
  op: FilterOp;
  value: unknown;
}

export interface RestOrderBy {
  field: string;
  direction?: "ASCENDING" | "DESCENDING";
}

export async function runFirestoreQuery(options: {
  parentPath?: string;
  collectionId: string;
  wheres?: RestWhere[];
  orderBy?: RestOrderBy[];
  limit?: number;
  revalidateSeconds?: number;
}): Promise<Array<{ id: string; data: Record<string, unknown> }>> {
  const {
    parentPath,
    collectionId,
    wheres = [],
    orderBy = [],
    limit = 30,
    revalidateSeconds = 120,
  } = options;

  const base = parentPath
    ? `${FIRESTORE_REST_BASE}/${parentPath}:runQuery`
    : `${FIRESTORE_REST_BASE}:runQuery`;

  const filters = wheres.map((w) => ({
    fieldFilter: {
      field: { fieldPath: w.field },
      op: w.op,
      value: Array.isArray(w.value)
        ? { arrayValue: { values: w.value.map(encodeValue) } }
        : encodeValue(w.value),
    },
  }));

  const structuredQuery: Record<string, unknown> = {
    from: [{ collectionId }],
    limit,
  };

  if (filters.length === 1) {
    structuredQuery.where = filters[0];
  } else if (filters.length > 1) {
    structuredQuery.where = {
      compositeFilter: {
        op: "AND",
        filters,
      },
    };
  }

  if (orderBy.length > 0) {
    structuredQuery.orderBy = orderBy.map((o) => ({
      field: { fieldPath: o.field },
      direction: o.direction || "DESCENDING",
    }));
  }

  const payloadBody = JSON.stringify({ structuredQuery });
  const cacheKey = `query:${base}|${payloadBody}`;

  return withMemoryTtlCache(cacheKey, revalidateSeconds, async () => {
    try {
      const res = await fetch(`${base}?key=${firebaseConfig.apiKey}`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: payloadBody,
        cache: "no-store",
      });
      if (!res.ok) {
        return { value: [], cacheable: false };
      }
      const rows = (await res.json()) as Array<{ document?: FirestoreRestDoc }>;
      const results: Array<{ id: string; data: Record<string, unknown> }> = [];
      for (const row of rows) {
        if (row.document) {
          results.push(decodeDocument(row.document));
        }
      }
      return { value: results, cacheable: true };
    } catch {
      return { value: [], cacheable: false };
    }
  });
}
