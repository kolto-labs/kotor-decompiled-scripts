const PAGE_SIZE = 150;
const MAX_TRANSITIVE_NODES = 120;
const FALLBACK_REPO = "kolto-labs/kotor-decompiled-scripts";

function resolveRepo(catalog) {
  const branch = catalog.branch || "main";
  let slug = catalog.repo || "";
  if (!slug) {
    const hostMatch = /^([^.]+)\.github\.io$/i.exec(location.hostname);
    const repoSeg = location.pathname.split("/").filter(Boolean)[0];
    if (hostMatch && repoSeg) {
      slug = `${hostMatch[1]}/${repoSeg}`;
    } else {
      slug = FALLBACK_REPO;
    }
  }
  return {
    slug,
    branch,
    repoUrl: `https://github.com/${slug}`,
    wikiUrl: `https://github.com/${slug}/wiki`,
    blobBase: `https://github.com/${slug}/blob/${encodeURIComponent(branch)}/`,
  };
}

const F = {
  id: 0, treeIdx: 1, modIdx: 2, name: 3, path: 4, lines: 5, bytes: 6, flags: 7,
  contIdx: 8, retailSha: 9, srcSha: 10, includes: 11, callers: 12,
  sameName: 13, clones: 14, similar: 15,
};

const state = {
  catalog: null,
  repo: null,
  rows: [],
  byPath: new Map(),
  searchIndex: [],
  treeFilter: "",
  headersOnly: false,
  moduleFilter: "",
  query: "",
  mode: "lookup",
  matches: [],
  excerpts: new Map(),
  shown: PAGE_SIZE,
  selectedId: null,
  line: null,
  pagefind: null,
  pagefindFailed: false,
  searchSeq: 0,
};

const el = (id) => document.getElementById(id);

function esc(s) {
  return String(s)
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;");
}

function treeBadgeClass(tree) {
  return tree.startsWith("K1/") ? "badge badge-k1" : "badge badge-tsl";
}

function syncUrl() {
  const params = new URLSearchParams();
  if (state.selectedId !== null) params.set("s", state.rows[state.selectedId][F.path]);
  if (state.query) params.set("q", state.query);
  if (state.mode !== "lookup") params.set("mode", state.mode);
  if (state.treeFilter) params.set("tree", state.treeFilter);
  if (state.moduleFilter) params.set("mod", state.moduleFilter);
  if (state.headersOnly) params.set("hdr", "1");
  const hash = state.line ? `#L${state.line}` : "";
  const qs = params.toString();
  history.replaceState(null, "", `${qs ? "?" + qs : location.pathname}${hash}`);
}

function readUrl() {
  const p = new URLSearchParams(location.search);
  state.query = p.get("q") || "";
  state.mode = p.get("mode") === "code" ? "code" : "lookup";
  state.treeFilter = p.get("tree") || "";
  state.moduleFilter = p.get("mod") || "";
  state.headersOnly = p.get("hdr") === "1";
  const m = /^#L(\d+)$/.exec(location.hash);
  state.line = m ? Number(m[1]) : null;
  return p.get("s") || "";
}

function populateFilters() {
  const pills = el("tree-pills");
  const all = ["", ...state.catalog.trees];
  pills.innerHTML = all
    .map((t) => {
      const label = t ? t.replace("/", " ") : "All";
      const cls = state.treeFilter === t ? "pill active" : "pill";
      return `<button type="button" class="${cls}" data-tree="${esc(t)}">${esc(label)}</button>`;
    })
    .join("");
  pills.querySelectorAll("button").forEach((btn) => {
    btn.addEventListener("click", () => {
      state.treeFilter = btn.dataset.tree;
      pills.querySelectorAll("button").forEach((b) => b.classList.toggle("active", b === btn));
      runSearch();
    });
  });

  const modSel = el("module-filter");
  const sortedMods = [...state.catalog.modules].sort((a, b) => a.localeCompare(b));
  modSel.innerHTML = `<option value="">All modules (${sortedMods.length})</option>` +
    sortedMods.map((m) => `<option value="${esc(m)}">${esc(m)}</option>`).join("");
  modSel.value = state.moduleFilter;
  el("headers-only").checked = state.headersOnly;
}

function matchesFacets(row) {
  const tree = state.catalog.trees[row[F.treeIdx]];
  if (state.treeFilter && tree !== state.treeFilter) return false;
  if (state.headersOnly && !(row[F.flags] & 1)) return false;
  if (state.moduleFilter && state.catalog.modules[row[F.modIdx]] !== state.moduleFilter) return false;
  return true;
}

async function ensurePagefind() {
  if (state.pagefind) return state.pagefind;
  if (state.pagefindFailed) return null;
  try {
    const pf = await import("./pagefind/pagefind.js");
    await pf.init();
    state.pagefind = pf;
    return pf;
  } catch (err) {
    state.pagefindFailed = true;
    el("query-perf").textContent = "Full-text index unavailable";
    return null;
  }
}

async function runSearch() {
  const seq = ++state.searchSeq;
  state.shown = PAGE_SIZE;
  state.excerpts.clear();
  syncUrl();
  const q = state.query.trim();
  const t0 = performance.now();

  if (state.mode === "code" && q.length >= 2) {
    const pf = await ensurePagefind();
    if (seq !== state.searchSeq) return;
    if (!pf) return;
    el("query-perf").textContent = "searching…";
    const opts = state.treeFilter ? { filters: { tree: [state.treeFilter] } } : undefined;
    const res = await pf.search(q, opts);
    if (seq !== state.searchSeq) return;
    const top = await Promise.all(res.results.slice(0, 300).map((r) => r.data()));
    if (seq !== state.searchSeq) return;
    const ids = [];
    for (const d of top) {
      const id = Number(d.meta?.id);
      if (Number.isInteger(id) && state.rows[id] && matchesFacets(state.rows[id])) {
        ids.push(id);
        state.excerpts.set(id, d.excerpt || "");
      }
    }
    state.matches = ids;
    const dt = (performance.now() - t0).toFixed(1);
    el("query-perf").textContent = `${ids.length}/${res.results.length} hits · ${dt} ms (Pagefind)`;
    renderList();
    return;
  }

  const terms = q.toLowerCase().split(/\s+/).filter(Boolean);
  const out = [];
  for (let i = 0; i < state.rows.length; i++) {
    const row = state.rows[i];
    if (!matchesFacets(row)) continue;
    if (terms.length) {
      const hay = state.searchIndex[i];
      let ok = true;
      for (const term of terms) {
        if (!hay.includes(term)) { ok = false; break; }
      }
      if (!ok) continue;
    }
    out.push(i);
  }
  state.matches = out;
  const dt = (performance.now() - t0).toFixed(1);
  el("query-perf").textContent = `${out.length.toLocaleString()} hits · ${dt} ms`;
  renderList();
}

function renderList() {
  const list = el("result-list");
  const total = state.matches.length;
  el("result-count").textContent = `${total.toLocaleString()} script${total === 1 ? "" : "s"}`;
  const slice = state.matches.slice(0, state.shown);
  list.innerHTML = slice.map((id) => {
    const row = state.rows[id];
    const tree = state.catalog.trees[row[F.treeIdx]];
    const mod = state.catalog.modules[row[F.modIdx]];
    const isHdr = (row[F.flags] & 1) !== 0;
    const sel = id === state.selectedId ? " selected" : "";
    const excerpt = state.excerpts.get(id);
    const incCount = row[F.includes].length;
    const calCount = row[F.callers].length;
    return `<button type="button" class="row-item${sel}" data-id="${id}">` +
      `<div class="row-top"><span class="row-name">${esc(row[F.name])}</span>` +
      `<span class="${treeBadgeClass(tree)}">${esc(tree)}</span></div>` +
      `<div class="row-meta">${esc(mod)} · ${row[F.lines]}L · #inc:${incCount} · used:${calCount}` +
      (isHdr ? ` <span class="badge badge-hdr">HDR</span>` : "") + `</div>` +
      (excerpt ? `<div class="row-excerpt">${excerpt}</div>` : "") +
      `</button>`;
  }).join("");

  list.querySelectorAll(".row-item").forEach((btn) => {
    btn.addEventListener("click", () => selectScript(Number(btn.dataset.id), null));
  });

  const more = el("show-more");
  more.hidden = slice.length >= total;
  if (!more.hidden) {
    more.textContent = `Show more (${(total - slice.length).toLocaleString()} remaining)`;
  }
}

const NW_RE = /\/\/[^\r\n]*|\/\*[\s\S]*?\*\/|"(?:\\.|[^"\\])*"|\b(?:void|int|float|string|object|vector|location|effect|event|talent|itemproperty)\b|\b(?:if|else|switch|case|default|while|for|do|break|continue|return|const|struct)\b|\b\d+(?:\.\d+)?f?\b|^\s*#include\s+"[^"]+"/gm;
const KW_SET = new Set(["if","else","switch","case","default","while","for","do","break","continue","return","const","struct"]);
const TY_SET = new Set(["void","int","float","string","object","vector","location","effect","event","talent","itemproperty"]);

function highlightLine(raw, incMap) {
  let out = "";
  let last = 0;
  NW_RE.lastIndex = 0;
  let m;
  while ((m = NW_RE.exec(raw)) !== null) {
    if (m.index > last) out += esc(raw.slice(last, m.index));
    const tok = m[0];
    if (tok.startsWith("//") || tok.startsWith("/*")) {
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
  return out;
}

async function selectScript(id, targetLine) {
  const row = state.rows[id];
  if (!row) return;
  state.selectedId = id;
  state.line = targetLine || null;
  syncUrl();

  el("result-list").querySelectorAll(".row-item").forEach((b) => {
    b.classList.toggle("selected", Number(b.dataset.id) === id);
  });

  const tree = state.catalog.trees[row[F.treeIdx]];
  const cont = state.catalog.containers[row[F.contIdx]];
  const rsha = row[F.retailSha];
  const ghUrl = state.repo.blobBase + row[F.path].split("/").map(encodeURIComponent).join("/");

  el("viewer-head").innerHTML =
    `<div class="viewer-path"><strong>${esc(row[F.path])}</strong></div>` +
    `<div class="viewer-meta">` +
    `<span class="${treeBadgeClass(tree)}">${esc(tree)}</span>` +
    (row[F.flags] & 1 ? `<span class="badge badge-hdr">HEADER</span>` : "") +
    `<span>${row[F.lines]} lines · ${row[F.bytes].toLocaleString()} B</span>` +
    (cont ? `<span>Archive: <code>${esc(cont)}</code></span>` : "") +
    (rsha ? `<span>SHA: <code>${rsha.slice(0, 12)}…</code> <button class="btn" id="copy-sha" type="button">Copy SHA</button></span>` : "") +
    `<button class="btn" id="copy-src" type="button">Copy source</button>` +
    `<a href="${ghUrl}" target="_blank" rel="noopener">View on GitHub ↗</a>` +
    `</div>`;

  renderRelationships(id);
  el("viewer-body").innerHTML = `<div class="empty-state muted">Loading source…</div>`;

  let src = "";
  try {
    const resp = await fetch(`./raw/${row[F.path].split("/").map(encodeURIComponent).join("/")}`);
    if (!resp.ok) throw new Error(`HTTP ${resp.status}`);
    src = await resp.text();
  } catch (err) {
    el("viewer-body").innerHTML = `<div class="empty-state">Failed to load source: ${esc(err.message)}</div>`;
    return;
  }
  if (state.selectedId !== id) return;

  const incMap = new Map();
  for (const tid of row[F.includes]) {
    incMap.set(state.rows[tid][F.name].replace(/\.nss$/i, "").toLowerCase(), tid);
  }

  const lines = src.replace(/\r\n/g, "\n").split("\n");
  const rowsHtml = lines.map((ln, idx) => {
    const num = idx + 1;
    const hl = state.line === num ? " class=\"hl\"" : "";
    return `<tr id="L${num}"${hl}><td class="ln" data-ln="${num}">${num}</td><td class="lc">${highlightLine(ln, incMap)}</td></tr>`;
  }).join("");
  el("viewer-body").innerHTML = `<table class="code-table"><tbody>${rowsHtml}</tbody></table>`;

  el("viewer-body").querySelectorAll(".inc-link").forEach((node) => {
    node.addEventListener("click", () => selectScript(Number(node.dataset.inc), null));
  });
  el("viewer-body").querySelectorAll(".ln").forEach((td) => {
    td.addEventListener("click", () => {
      const n = Number(td.dataset.ln);
      state.line = n;
      syncUrl();
      el("viewer-body").querySelectorAll("tr.hl").forEach((r) => r.classList.remove("hl"));
      td.parentElement.classList.add("hl");
    });
  });

  if (state.line) {
    const tr = document.getElementById(`L${state.line}`);
    if (tr) tr.scrollIntoView({ block: "center" });
  }

  const copySha = el("copy-sha");
  if (copySha) copySha.onclick = () => navigator.clipboard?.writeText(rsha);
  const copySrc = el("copy-src");
  if (copySrc) copySrc.onclick = () => navigator.clipboard?.writeText(src);
}

function buildTransitiveTree(rootId, field) {
  const out = [];
  const visited = new Set([rootId]);
  let truncated = false;

  function dfs(id, depth) {
    const kids = state.rows[id][field];
    for (const kid of kids) {
      if (out.length >= MAX_TRANSITIVE_NODES) { truncated = true; return; }
      const cycle = visited.has(kid);
      out.push({ id: kid, depth, cycle });
      if (!cycle) {
        visited.add(kid);
        if (depth < 6) dfs(kid, depth + 1);
      }
    }
  }
  dfs(rootId, 0);
  return { items: out, truncated };
}

function renderRelLinks(ids, extraFn) {
  if (!ids.length) return `<div class="rel-empty">None</div>`;
  return ids.map((id) => {
    const r = state.rows[id];
    const mod = state.catalog.modules[r[F.modIdx]];
    const extra = extraFn ? extraFn(r) : `${mod}`;
    return `<button type="button" class="rel-link" data-jump="${id}">` +
      `<span>${esc(r[F.name])}</span><span class="rel-sub">${esc(extra)}</span></button>`;
  }).join("");
}

function renderRelationships(id) {
  const row = state.rows[id];
  const incTree = buildTransitiveTree(id, F.includes);
  const calTree = buildTransitiveTree(id, F.callers);

  const treeHtml = (res) => {
    if (!res.items.length) return `<div class="rel-empty">None</div>`;
    let html = res.items.map(({ id: tid, depth, cycle }) => {
      const r = state.rows[tid];
      const indent = "  ".repeat(depth) + (depth ? "└ " : "");
      return `<div class="tree-row"><span class="tree-indent">${indent}</span>` +
        `<button type="button" class="rel-link" data-jump="${tid}">` +
        `<span>${esc(r[F.name])}${cycle ? " ↺" : ""}</span>` +
        `<span class="rel-sub">${esc(state.catalog.modules[r[F.modIdx]])}</span></button></div>`;
    }).join("");
    if (res.truncated) html += `<div class="rel-empty">…capped at ${MAX_TRANSITIVE_NODES} nodes</div>`;
    return html;
  };

  const simHtml = row[F.similar].length
    ? row[F.similar].map(([tid, pct]) => {
        const r = state.rows[tid];
        return `<button type="button" class="rel-link" data-jump="${tid}">` +
          `<span>${esc(r[F.name])}</span><span class="sim-pct">${pct}%</span></button>`;
      }).join("")
    : `<div class="rel-empty">None above 25% overlap</div>`;

  const body = el("rel-body");
  body.innerHTML =
    `<div class="rel-sec"><h3>Includes chain (${row[F.includes].length} direct)</h3>${treeHtml(incTree)}</div>` +
    `<div class="rel-sec"><h3>Used by / callers (${row[F.callers].length} direct)</h3>${treeHtml(calTree)}</div>` +
    `<div class="rel-sec"><h3>Similar scripts (${row[F.similar].length})</h3>${simHtml}</div>` +
    `<div class="rel-sec"><h3>Exact clones (${row[F.clones].length})</h3>${renderRelLinks(row[F.clones])}</div>` +
    `<div class="rel-sec"><h3>Same filename elsewhere (${row[F.sameName].length})</h3>${renderRelLinks(row[F.sameName])}</div>`;

  body.querySelectorAll("[data-jump]").forEach((btn) => {
    btn.addEventListener("click", () => selectScript(Number(btn.dataset.jump), null));
  });
}

async function init() {
  const initialPath = readUrl();
  const resp = await fetch("./data/catalog.json");
  const catalog = await resp.json();
  state.catalog = catalog;
  state.repo = resolveRepo(catalog);
  el("repo-link").href = state.repo.repoUrl;
  el("wiki-link").href = state.repo.wikiUrl;
  state.rows = catalog.rows;
  state.searchIndex = catalog.rows.map((r) => {
    state.byPath.set(r[F.path], r[F.id]);
    const tree = catalog.trees[r[F.treeIdx]];
    const mod = catalog.modules[r[F.modIdx]];
    const cont = catalog.containers[r[F.contIdx]];
    return `${r[F.name]} ${r[F.path]} ${tree} ${mod} ${cont} ${r[F.retailSha]} ${r[F.srcSha]}`.toLowerCase();
  });

  el("corpus-stats").textContent = `${catalog.rows.length.toLocaleString()} scripts`;
  populateFilters();

  const input = el("search-input");
  input.value = state.query;
  el("mode-lookup").classList.toggle("active", state.mode === "lookup");
  el("mode-code").classList.toggle("active", state.mode === "code");

  let timer = 0;
  input.addEventListener("input", () => {
    state.query = input.value;
    clearTimeout(timer);
    timer = setTimeout(runSearch, state.mode === "code" ? 120 : 15);
  });

  for (const m of ["lookup", "code"]) {
    el(`mode-${m}`).addEventListener("click", () => {
      state.mode = m;
      el("mode-lookup").classList.toggle("active", m === "lookup");
      el("mode-code").classList.toggle("active", m === "code");
      runSearch();
    });
  }

  el("headers-only").addEventListener("change", (e) => {
    state.headersOnly = e.target.checked;
    runSearch();
  });
  el("module-filter").addEventListener("change", (e) => {
    state.moduleFilter = e.target.value;
    runSearch();
  });
  el("show-more").addEventListener("click", () => {
    state.shown += PAGE_SIZE;
    renderList();
  });

  document.addEventListener("keydown", (e) => {
    if ((e.key === "/" && document.activeElement !== input) || ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "k")) {
      e.preventDefault();
      input.focus();
      input.select();
    }
  });

  await runSearch();
  if (initialPath && state.byPath.has(initialPath)) {
    selectScript(state.byPath.get(initialPath), state.line);
  }
}

init().catch((err) => {
  el("corpus-stats").textContent = `Load error: ${err.message}`;
});
