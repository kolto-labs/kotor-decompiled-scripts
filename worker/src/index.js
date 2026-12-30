// Counts which scripts people open in the Script Explorer.
//
//   POST /hit   {"path": "K1/..."}   count one open (deduped per visitor per day)
//   GET  /top?limit=N                most opened scripts
//
// Anti-trolling: a hit only counts if the path is in the site's real script
// list (data/paths.json), each visitor counts once per script per day, and each
// visitor is capped at DAILY_LIMIT different scripts per day. Visitors are
// stored only as a salted hash that changes daily.

import { DurableObject } from "cloudflare:workers";

const DAILY_LIMIT = 200;
const PATHS_TTL_MS = 60 * 60 * 1000;

let pathsCache = { at: 0, set: null };

async function realPaths(env) {
  if (pathsCache.set && Date.now() - pathsCache.at < PATHS_TTL_MS) return pathsCache.set;
  const resp = await fetch(`${env.SITE_URL.replace(/\/$/, "")}/data/paths.json`, { cf: { cacheTtlByStatus: { "200-299": 3600, "300-599": 0 } } });
  if (!resp.ok) throw new Error(`paths.json ${resp.status}`);
  const list = await resp.json();
  pathsCache = { at: Date.now(), set: new Set(list) };
  return pathsCache.set;
}

async function visitorHash(request, env, day) {
  const ip = request.headers.get("CF-Connecting-IP") || "unknown";
  const data = new TextEncoder().encode(`${ip}|${day}|${env.SALT || "dev-salt"}`);
  const digest = await crypto.subtle.digest("SHA-256", data);
  return [...new Uint8Array(digest).slice(0, 12)].map((b) => b.toString(16).padStart(2, "0")).join("");
}

function cors(request, env, write) {
  const origin = request.headers.get("Origin") || "";
  const allowed = (env.ALLOWED_ORIGINS || "").split(",").map((s) => s.trim()).filter(Boolean);
  const headers = { "Access-Control-Allow-Methods": "GET, POST, OPTIONS", "Access-Control-Allow-Headers": "content-type", Vary: "Origin" };
  if (!write) headers["Access-Control-Allow-Origin"] = "*";
  else if (allowed.includes(origin)) headers["Access-Control-Allow-Origin"] = origin;
  return headers;
}

const json = (body, status, headers) =>
  new Response(JSON.stringify(body), { status, headers: { "content-type": "application/json", ...headers } });

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const stub = env.COUNTER.get(env.COUNTER.idFromName("global"));

    if (request.method === "OPTIONS") {
      return new Response(null, { status: 204, headers: cors(request, env, url.pathname === "/hit") });
    }

    if (request.method === "GET" && url.pathname === "/top") {
      const limit = Math.min(Math.max(parseInt(url.searchParams.get("limit") || "20", 10) || 20, 1), 100);
      const top = await stub.top(limit);
      return json({ top }, 200, { ...cors(request, env, false), "Cache-Control": "public, max-age=60" });
    }

    if (request.method === "POST" && url.pathname === "/hit") {
      const headers = cors(request, env, true);
      const origin = request.headers.get("Origin") || "";
      if (!headers["Access-Control-Allow-Origin"] || !origin) return json({ error: "origin not allowed" }, 403, headers);

      let path = "";
      try {
        const text = await request.text();
        if (text.length > 1000) return json({ error: "too large" }, 413, headers);
        path = String(JSON.parse(text).path || "");
      } catch {
        return json({ error: "bad request" }, 400, headers);
      }

      let paths;
      try {
        paths = await realPaths(env);
      } catch {
        return json({ error: "catalog unavailable" }, 503, headers);
      }
      if (!paths.has(path)) return json({ error: "unknown script" }, 404, headers);

      const day = new Date().toISOString().slice(0, 10);
      const counted = await stub.hit(path, day, await visitorHash(request, env, day), DAILY_LIMIT);
      return json({ counted }, 200, headers);
    }

    return json({ error: "not found" }, 404, {});
  },
};

export class Counter extends DurableObject {
  constructor(ctx, env) {
    super(ctx, env);
    this.sql = ctx.storage.sql;
    this.sql.exec("CREATE TABLE IF NOT EXISTS counts (path TEXT PRIMARY KEY, n INTEGER NOT NULL)");
    this.sql.exec("CREATE TABLE IF NOT EXISTS seen (day TEXT NOT NULL, visitor TEXT NOT NULL, path TEXT NOT NULL, PRIMARY KEY (day, visitor, path))");
  }

  hit(path, day, visitor, limit) {
    const used = this.sql.exec("SELECT COUNT(*) AS c FROM seen WHERE day = ? AND visitor = ?", day, visitor).one().c;
    if (used >= limit) return false;
    const inserted = this.sql.exec("INSERT OR IGNORE INTO seen (day, visitor, path) VALUES (?, ?, ?)", day, visitor, path).rowsWritten;
    if (!inserted) return false;
    this.sql.exec("INSERT INTO counts (path, n) VALUES (?, 1) ON CONFLICT(path) DO UPDATE SET n = n + 1", path);
    if (Math.random() < 0.02) this.sql.exec("DELETE FROM seen WHERE day < ?", day);
    return true;
  }

  top(limit) {
    return this.sql.exec("SELECT path, n AS count FROM counts ORDER BY n DESC, path ASC LIMIT ?", limit).toArray();
  }
}
