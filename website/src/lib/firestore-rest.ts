import { firebaseConfig } from "./firebase-config";

const FIRESTORE_REST_BASE = `https://firestore.googleapis.com/v1/projects/${firebaseConfig.projectId}/databases/(default)/documents`;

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
  try {
    const url = `${FIRESTORE_REST_BASE}/${docPath}?key=${firebaseConfig.apiKey}`;
    const res = await fetch(url, {
      next: { revalidate: revalidateSeconds },
    });
    if (!res.ok) return null;
    const json = (await res.json()) as FirestoreRestDoc;
    if (!json.name) return null;
    return decodeDocument(json);
  } catch {
    return null;
  }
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

  try {
    const res = await fetch(`${base}?key=${firebaseConfig.apiKey}`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ structuredQuery }),
      next: { revalidate: revalidateSeconds },
    });
    if (!res.ok) return [];
    const rows = (await res.json()) as Array<{ document?: FirestoreRestDoc }>;
    const results: Array<{ id: string; data: Record<string, unknown> }> = [];
    for (const row of rows) {
      if (row.document) {
        results.push(decodeDocument(row.document));
      }
    }
    return results;
  } catch {
    return [];
  }
}
