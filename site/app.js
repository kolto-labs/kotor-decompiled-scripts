import {
  buildSearchIndex,
  buildTransitiveTree,
  createFieldMap,
  decodeUrlState,
  encodeUrlState,
  esc,
  highlightLines,
  matchesFacets,
  quickSearch,
  resolveRepo,
} from "./catalog_engine.js";

import { SITE_CONFIG } from "./config.js";
import { mountComments } from "./comments.js";

const PAGE_SIZE = 150;
const MAX_TRANSITIVE_NODES = 120;

let F = Object.create(null);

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
const copyTimers = new WeakMap();

async function copyWithFeedback(btn, text) {
  if (!btn || !navigator.clipboard?.writeText) return;
  try {
    await navigator.clipboard.writeText(text);
  } catch {
    return;
  }
  const orig = btn.dataset.origLabel || btn.textContent;
  btn.dataset.origLabel = orig;
  btn.textContent = "Copied!";
  btn.classList.add("copied");
  const prev = copyTimers.get(btn);
  if (prev) clearTimeout(prev);
  copyTimers.set(
    btn,
    setTimeout(() => {
      btn.textContent = orig;
      btn.classList.remove("copied");
      copyTimers.delete(btn);
    }, 1400),
  );
}

function initCrtToggle() {
  const crtBtn = el("crt-toggle");
  let on = false;
  try {
    on = localStorage.getItem("kolto:crt") === "1";
  } catch {
    on = false;
  }
  const apply = (enabled) => {
    document.documentElement.classList.toggle("crt", enabled);
    if (crtBtn) crtBtn.setAttribute("aria-pressed", String(enabled));
  };
  apply(on);
  if (crtBtn) {
    crtBtn.addEventListener("click", () => {
      on = !on;
      apply(on);
      try {
        localStorage.setItem("kolto:crt", on ? "1" : "0");
      } catch {
        // Ignore storage errors (e.g., restricted storage)
      }
    });
  }
}

function updateModeUi() {
  const isLookup = state.mode === "lookup";
  const lookupBtn = el("mode-lookup");
  const codeBtn = el("mode-code");
  lookupBtn.classList.toggle("active", isLookup);
  lookupBtn.setAttribute("aria-selected", String(isLookup));
  codeBtn.classList.toggle("active", !isLookup);
  codeBtn.setAttribute("aria-selected", String(!isLookup));
}

function treeBadgeClass(tree) {
  return tree.startsWith("K1/") ? "badge badge-k1" : "badge badge-tsl";
}

function syncUrl() {
  history.replaceState(null, "", encodeUrlState(state, state.rows, F, location.pathname));
}

function readUrl() {
  const decoded = decodeUrlState(location.search, location.hash);
  state.query = decoded.query;
  state.mode = decoded.mode;
  state.treeFilter = decoded.treeFilter;
  state.moduleFilter = decoded.moduleFilter;
  state.headersOnly = decoded.headersOnly;
  state.line = decoded.line;
  return decoded.selectedPath;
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

async function ensurePagefind() {
  if (state.pagefind) return state.pagefind;
  if (state.pagefindFailed) return null;
  try {
    const pf = await import("./pagefind/pagefind.js");
    await pf.init();
    state.pagefind = pf;
    return pf;
  } catch {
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
    if (seq !== state.searchSeq || !pf) return;
    el("query-perf").textContent = "searching…";
    const opts = state.treeFilter ? { filters: { tree: [state.treeFilter] } } : undefined;
    const res = await pf.search(q, opts);
    if (seq !== state.searchSeq) return;
    const top = await Promise.all(res.results.slice(0, 300).map((r) => r.data()));
    if (seq !== state.searchSeq) return;
    const ids = [];
    for (const d of top) {
      const id = Number(d.meta?.id);
      if (Number.isInteger(id) && state.rows[id] && matchesFacets(state.rows[id], state.catalog, F, state)) {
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

  state.matches = quickSearch(state.catalog, state.searchIndex, F, state);
  const dt = (performance.now() - t0).toFixed(1);
  el("query-perf").textContent = `${state.matches.length.toLocaleString()} hits · ${dt} ms`;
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
    `<button class="btn" id="copy-link" type="button">Copy permalink</button>` +
    `<a href="${ghUrl}" target="_blank" rel="noopener">View on GitHub ↗</a>` +
    `</div>`;

  const copySha = el("copy-sha");
  if (copySha) copySha.onclick = () => copyWithFeedback(copySha, rsha);
  const copyLink = el("copy-link");
  if (copyLink) copyLink.onclick = () => copyWithFeedback(copyLink, location.href);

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

  const highlightedLines = highlightLines(src, incMap);
  const rowsHtml = highlightedLines.map((html, idx) => {
    const num = idx + 1;
    const hl = state.line === num ? " class=\"hl\"" : "";
    return `<tr id="L${num}"${hl}><td class="ln" data-ln="${num}">${num}</td><td class="lc">${html}</td></tr>`;
  }).join("");
  el("viewer-body").innerHTML = `<table class="code-table"><tbody>${rowsHtml}</tbody></table><div id="comments-root"></div>`;
  mountComments(el("comments-root"), SITE_CONFIG.disqusShortname, {
    identifier: `${state.repo.slug}:${row[F.path]}`,
    url: `${location.origin}${location.pathname}?s=${encodeURIComponent(row[F.path])}`,
    title: row[F.name],
  });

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

  const copySrc = el("copy-src");
  if (copySrc) copySrc.onclick = () => copyWithFeedback(copySrc, src);
}

function renderRelLinks(ids) {
  if (!ids.length) return `<div class="rel-empty">None</div>`;
  return ids.map((id) => {
    const r = state.rows[id];
    const mod = state.catalog.modules[r[F.modIdx]];
    return `<button type="button" class="rel-link" data-jump="${id}" title="${esc(r[F.path])}">` +
      `<span class="rel-name">${esc(r[F.name])}</span><span class="rel-sub">${esc(mod)}</span></button>`;
  }).join("");
}

function renderRelationships(id) {
  const row = state.rows[id];
  const incTree = buildTransitiveTree(state.rows, F, id, "includes", MAX_TRANSITIVE_NODES);
  const calTree = buildTransitiveTree(state.rows, F, id, "callers", MAX_TRANSITIVE_NODES);

  const treeHtml = (res) => {
    if (!res.items.length) return `<div class="rel-empty">None</div>`;
    let html = res.items.map(({ id: tid, depth, cycle }) => {
      const r = state.rows[tid];
      const indent = "  ".repeat(depth) + (depth ? "└ " : "");
      return `<div class="tree-row"><span class="tree-indent">${indent}</span>` +
        `<button type="button" class="rel-link" data-jump="${tid}" title="${esc(r[F.path])}">` +
        `<span class="rel-name">${esc(r[F.name])}${cycle ? " ↺" : ""}</span>` +
        `<span class="rel-sub">${esc(state.catalog.modules[r[F.modIdx]])}</span></button></div>`;
    }).join("");
    if (res.truncated) html += `<div class="rel-empty">…capped at ${MAX_TRANSITIVE_NODES} nodes</div>`;
    return html;
  };

  const simHtml = row[F.similar].length
    ? row[F.similar].map(([tid, pct]) => {
        const r = state.rows[tid];
        const mod = state.catalog.modules[r[F.modIdx]];
        return `<button type="button" class="rel-link" data-jump="${tid}" title="${esc(r[F.path])}">` +
          `<span class="rel-name">${esc(r[F.name])}</span>` +
          `<span class="rel-sub">${esc(mod)}</span>` +
          `<span class="sim-pct">${pct}%</span></button>`;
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
  initCrtToggle();
  const initialPath = readUrl();
  const resp = await fetch("./data/catalog.json");
  const catalog = await resp.json();
  F = createFieldMap(catalog.fields);
  state.catalog = catalog;
  state.repo = resolveRepo(catalog, location);
  el("repo-link").href = state.repo.repoUrl;
  el("wiki-link").href = state.repo.wikiUrl;
  state.rows = catalog.rows;

  const built = buildSearchIndex(catalog, F);
  state.byPath = built.byPath;
  state.searchIndex = built.searchIndex;

  el("corpus-stats").textContent = `${catalog.rows.length.toLocaleString()} scripts`;
  populateFilters();

  const input = el("search-input");
  input.value = state.query;
  updateModeUi();

  let timer = 0;
  input.addEventListener("input", () => {
    state.query = input.value;
    clearTimeout(timer);
    timer = setTimeout(runSearch, state.mode === "code" ? 120 : 15);
  });

  input.addEventListener("keydown", (e) => {
    if (e.key === "Escape") {
      e.preventDefault();
      if (input.value) {
        input.value = "";
        state.query = "";
        clearTimeout(timer);
        runSearch();
      } else {
        input.blur();
      }
    }
  });

  for (const m of ["lookup", "code"]) {
    el(`mode-${m}`).addEventListener("click", () => {
      state.mode = m;
      updateModeUi();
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
    const active = document.activeElement;
    const tag = active?.tagName;
    const inField = tag === "INPUT" || tag === "SELECT" || tag === "TEXTAREA" || active?.isContentEditable;

    if ((e.key === "/" && !inField) || ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "k")) {
      e.preventDefault();
      input.focus();
      input.select();
      return;
    }

    if (!inField && !e.altKey && !e.ctrlKey && !e.metaKey && (e.key === "ArrowDown" || e.key === "ArrowUp")) {
      if (!state.matches.length) return;
      e.preventDefault();
      const curIdx = state.selectedId === null ? -1 : state.matches.indexOf(state.selectedId);
      const nextIdx = e.key === "ArrowDown"
        ? (curIdx < 0 ? 0 : Math.min(curIdx + 1, state.matches.length - 1))
        : (curIdx < 0 ? 0 : Math.max(curIdx - 1, 0));
      const nextId = state.matches[nextIdx];
      if (nextIdx >= state.shown) {
        state.shown = nextIdx + PAGE_SIZE;
        renderList();
      }
      if (nextId !== state.selectedId) {
        selectScript(nextId, null);
      }
      const rowBtn = el("result-list").querySelector(`.row-item[data-id="${nextId}"]`);
      if (rowBtn) rowBtn.scrollIntoView({ block: "nearest", behavior: "smooth" });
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
