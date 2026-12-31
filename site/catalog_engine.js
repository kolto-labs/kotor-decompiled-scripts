// DOM-free Script Explorer engine: field-mapped catalog decoding, search,
// cycle-safe dependency traversal, NWScript highlighting, and URL state codec.

export const FALLBACK_REPO = "kolto-labs/kotor-decompiled-scripts";

export function esc(s) {
  return String(s)
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;");
}

export function createFieldMap(fields) {
  const map = Object.create(null);
  for (let i = 0; i < fields.length; i++) {
    map[fields[i]] = i;
  }
  return map;
}

export function resolveRepo(catalog, loc = { hostname: "", pathname: "/" }) {
  const branch = catalog.branch || "main";
  let slug = catalog.repo || "";
  if (!slug) {
    const hostMatch = /^([^.]+)\.github\.io$/i.exec(loc.hostname || "");
    const repoSeg = (loc.pathname || "/").split("/").filter(Boolean)[0];
    slug = hostMatch && repoSeg ? `${hostMatch[1]}/${repoSeg}` : FALLBACK_REPO;
  }
  return {
    slug,
    branch,
    repoUrl: `https://github.com/${slug}`,
    wikiUrl: `https://github.com/${slug}/wiki`,
    blobBase: `https://github.com/${slug}/blob/${encodeURIComponent(branch)}/`,
  };
}

export function buildSearchIndex(catalog, F) {
  const byPath = new Map();
  const searchIndex = catalog.rows.map((r) => {
    byPath.set(r[F.path], r[F.id]);
    const tree = catalog.trees[r[F.treeIdx]];
    const mod = catalog.modules[r[F.modIdx]];
    const cont = catalog.containers[r[F.contIdx]];
    return `${r[F.name]} ${r[F.path]} ${tree} ${mod} ${cont} ${r[F.retailSha]} ${r[F.srcSha]}`.toLowerCase();
  });
  return { byPath, searchIndex };
}

export function planetOf(catalog, F, row) {
  const idx = catalog.modulePlanet?.[row[F.modIdx]];
  return idx === undefined ? "" : catalog.planets[idx];
}

export function matchesFacets(row, catalog, F, { treeFilter = "", headersOnly = false, moduleFilter = "", planetFilter = "" } = {}) {
  const tree = catalog.trees[row[F.treeIdx]];
  if (treeFilter && tree !== treeFilter) return false;
  if (headersOnly && !(row[F.flags] & 1)) return false;
  if (moduleFilter && catalog.modules[row[F.modIdx]] !== moduleFilter) return false;
  if (planetFilter && planetOf(catalog, F, row) !== planetFilter) return false;
  return true;
}

export const SORTS = [
  ["used", "Most used"],
  ["used-asc", "Least used"],
  ["includes", "Most includes"],
  ["lines", "Longest"],
  ["planet", "Planet"],
  ["name", "Archive order"],
];

// The order to use when the visitor hasn't picked one ("" in the state): most
// used while browsing, Pagefind's relevance order for full-text results.
export function effectiveSort({ sort, mode, query = "" }) {
  if (sort) return sort;
  return mode === "code" && query.trim().length >= 2 ? "name" : "used";
}

// Returns a new array of row ids ordered by `sort`. Ties keep their incoming
// order, so "name" leaves the list untouched.
export function sortMatches(ids, catalog, F, sort) {
  if (!sort || sort === "name") return ids;
  const rows = catalog.rows;
  const planetRank = (id) => catalog.modulePlanet?.[rows[id][F.modIdx]] ?? 1e9;
  const keys = {
    used: (id) => -rows[id][F.callers].length,
    "used-asc": (id) => rows[id][F.callers].length,
    includes: (id) => -rows[id][F.includes].length,
    lines: (id) => -rows[id][F.lines],
    planet: planetRank,
  };
  const key = keys[sort];
  if (!key) return ids;
  const keyed = ids.map((id, i) => [key(id), i, id]);
  keyed.sort((a, b) => a[0] - b[0] || a[1] - b[1]);
  return keyed.map((k) => k[2]);
}

export function quickSearch(catalog, searchIndex, F, { query = "", treeFilter = "", headersOnly = false, moduleFilter = "", planetFilter = "" } = {}) {
  const terms = query.trim().toLowerCase().split(/\s+/).filter(Boolean);
  const facets = { treeFilter, headersOnly, moduleFilter, planetFilter };
  const out = [];
  for (let i = 0; i < catalog.rows.length; i++) {
    const row = catalog.rows[i];
    if (!matchesFacets(row, catalog, F, facets)) continue;
    if (terms.length) {
      const hay = searchIndex[i];
      let ok = true;
      for (const term of terms) {
        if (!hay.includes(term)) {
          ok = false;
          break;
        }
      }
      if (!ok) continue;
    }
    out.push(i);
  }
  return out;
}

export function buildTransitiveTree(rows, F, rootId, edgeKey, maxNodes = 120, maxDepth = 6) {
  const out = [];
  const visited = new Set([rootId]);
  let truncated = false;
  const idx = F[edgeKey];

  function dfs(id, depth) {
    const kids = rows[id][idx];
    for (const kid of kids) {
      if (out.length >= maxNodes) {
        truncated = true;
        return;
      }
      const cycle = visited.has(kid);
      out.push({ id: kid, depth, cycle });
      if (!cycle) {
        visited.add(kid);
        if (depth < maxDepth) dfs(kid, depth + 1);
      }
    }
  }
  dfs(rootId, 0);
  return { items: out, truncated };
}

const NW_RE = /\/\/[^\r\n]*|\/\*[\s\S]*?\*\/|(\/\*[\s\S]*)|"(?:\\.|[^"\\])*"|\b(?:void|int|float|string|object|vector|location|effect|event|talent|itemproperty)\b|\b(?:if|else|switch|case|default|while|for|do|break|continue|return|const|struct)\b|\b\d+(?:\.\d+)?f?\b|^\s*#include\s+"[^"]+"/gm;
const KW_SET = new Set(["if", "else", "switch", "case", "default", "while", "for", "do", "break", "continue", "return", "const", "struct"]);
const TY_SET = new Set(["void", "int", "float", "string", "object", "vector", "location", "effect", "event", "talent", "itemproperty"]);

function highlightLineState(raw, incMap, inBlockComment) {
  if (inBlockComment) {
    const end = raw.indexOf("*/");
    if (end === -1) {
      return { html: `<span class="tok-com">${esc(raw)}</span>`, inBlockComment: true };
    }
    const rest = highlightLineState(raw.slice(end + 2), incMap, false);
    return {
      html: `<span class="tok-com">${esc(raw.slice(0, end + 2))}</span>${rest.html}`,
      inBlockComment: rest.inBlockComment,
    };
  }

  let out = "";
  let last = 0;
  let opensBlockComment = false;
  NW_RE.lastIndex = 0;
  let m;
  while ((m = NW_RE.exec(raw)) !== null) {
    if (m.index > last) out += esc(raw.slice(last, m.index));
    const tok = m[0];
    if (m[1] !== undefined) {
      out += `<span class="tok-com">${esc(tok)}</span>`;
      opensBlockComment = true;
    } else if (tok.startsWith("//") || tok.startsWith("/*")) {
      out += `<span class="tok-com">${esc(tok)}</span>`;
    } else if (tok.startsWith('"')) {
      out += `<span class="tok-str">${esc(tok)}</span>`;
    } else if (/^\s*#include/.test(tok)) {
      const incMatch = /"([^"]+)"/.exec(tok);
      const stem = incMatch ? incMatch[1].replace(/\.nss$/i, "").toLowerCase() : "";
      const targetId = incMap.get(stem);
      if (targetId !== undefined) {
        out += `<span class="tok-pp">#include "<span class="inc-link" data-inc="${targetId}">${esc(incMatch[1])}</span>"</span>`;
      } else {
        out += `<span class="tok-pp">${esc(tok)}</span>`;
      }
    } else if (KW_SET.has(tok)) {
      out += `<span class="tok-kw">${esc(tok)}</span>`;
    } else if (TY_SET.has(tok)) {
      out += `<span class="tok-ty">${esc(tok)}</span>`;
    } else {
      out += `<span class="tok-num">${esc(tok)}</span>`;
    }
    last = NW_RE.lastIndex;
  }
  if (last < raw.length) out += esc(raw.slice(last));
  return { html: out, inBlockComment: opensBlockComment };
}

export function highlightLine(raw, incMap = new Map()) {
  return highlightLineState(raw, incMap, false).html;
}

export function highlightLines(src, incMap = new Map()) {
  const lines = String(src).replace(/\r\n/g, "\n").split("\n");
  const out = new Array(lines.length);
  let inBlockComment = false;
  for (let i = 0; i < lines.length; i++) {
    const res = highlightLineState(lines[i], incMap, inBlockComment);
    out[i] = res.html;
    inBlockComment = res.inBlockComment;
  }
  return out;
}

export function decodeUrlState(search, hash) {
  const p = new URLSearchParams(search || "");
  const m = /^#L(\d+)$/.exec(hash || "");
  return {
    selectedPath: p.get("s") || "",
    query: p.get("q") || "",
    mode: p.get("mode") === "code" ? "code" : "lookup",
    treeFilter: p.get("tree") || "",
    moduleFilter: p.get("mod") || "",
    planetFilter: p.get("planet") || "",
    sort: p.get("sort") || "",
    headersOnly: p.get("hdr") === "1",
    diffPath: p.get("d") || "",
    line: m ? Number(m[1]) : null,
  };
}

export function encodeUrlState(state, rows, F, pathname = "/") {
  const params = new URLSearchParams();
  if (state.selectedId !== null) params.set("s", rows[state.selectedId][F.path]);
  if (state.selectedId !== null && state.diffBase != null) params.set("d", rows[state.diffBase][F.path]);
  if (state.query) params.set("q", state.query);
  if (state.mode !== "lookup") params.set("mode", state.mode);
  if (state.treeFilter) params.set("tree", state.treeFilter);
  if (state.moduleFilter) params.set("mod", state.moduleFilter);
  if (state.planetFilter) params.set("planet", state.planetFilter);
  if (state.sort) params.set("sort", state.sort);
  if (state.headersOnly) params.set("hdr", "1");
  const hash = state.line ? `#L${state.line}` : "";
  const qs = params.toString();
  return `${qs ? "?" + qs : pathname}${hash}`;
}

// Autocomplete. Candidates come only from catalog rows, so a suggestion is
// always a real script. `popularity` (Map of row id -> count) only reorders.
export function suggest(catalog, searchIndex, F, query, popularity = new Map(), limit = 8) {
  const q = query.trim().toLowerCase();
  const terms = q.split(/\s+/).filter(Boolean);
  const scored = [];
  const rows = catalog.rows;
  for (let i = 0; i < rows.length; i++) {
    let score = (popularity.get(i) || 0) * 10 + Math.log2(1 + rows[i][F.callers].length);
    if (terms.length) {
      const hay = searchIndex[i];
      if (!terms.every((t) => hay.includes(t))) continue;
      const name = rows[i][F.name].toLowerCase();
      const stem = name.replace(/\.nss$/, "");
      if (stem === q || name === q) score += 100000;
      else if (name.startsWith(q)) score += 10000;
      else if (name.includes(q)) score += 1000;
    } else if (!popularity.get(i)) {
      continue;
    }
    scored.push([score, i]);
  }
  scored.sort((x, y) => y[0] - x[0] || x[1] - y[1]);
  return scored.slice(0, limit).map((s) => s[1]);
}
