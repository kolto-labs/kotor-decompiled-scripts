// Popularity: records script opens to a counting endpoint and reads the top
// list back. The endpoint only reorders suggestions. Every path it returns is
// mapped through the local catalog first, so a path that isn't a real script
// can never be shown.

const SESSION_PREFIX = "kolto:hit:";

export function resolveTop(top, byPath) {
  const out = [];
  const seen = new Set();
  for (const item of Array.isArray(top) ? top : []) {
    const path = typeof item?.path === "string" ? item.path : "";
    const count = Number(item?.count);
    if (!byPath.has(path) || seen.has(path) || !Number.isFinite(count) || count < 1) continue;
    seen.add(path);
    out.push({ id: byPath.get(path), count });
  }
  return out;
}

export async function fetchTop(endpoint, limit = 20, fetchImpl = fetch) {
  if (!endpoint) return [];
  try {
    const resp = await fetchImpl(`${endpoint.replace(/\/$/, "")}/top?limit=${limit}`);
    if (!resp.ok) return [];
    const data = await resp.json();
    return data.top || [];
  } catch {
    return [];
  }
}

// One count per script per browser tab session.
export function recordHit(endpoint, path, { storage = globalThis.sessionStorage, fetchImpl = fetch } = {}) {
  if (!endpoint) return false;
  try {
    if (storage?.getItem(SESSION_PREFIX + path)) return false;
    storage?.setItem(SESSION_PREFIX + path, "1");
  } catch {
    /* storage blocked: still send, the server dedupes */
  }
  try {
    fetchImpl(`${endpoint.replace(/\/$/, "")}/hit`, {
      method: "POST",
      headers: { "content-type": "text/plain" },
      body: JSON.stringify({ path }),
      keepalive: true,
    }).catch(() => {});
  } catch {
    return false;
  }
  return true;
}
