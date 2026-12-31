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
  planetOf,
  resolveRepo,
  SORTS,
  effectiveSort,
  sortMatches,
  suggest,
} from "./catalog_engine.js";
import { analyze, isIdentifier, KEYWORDS, resolveLocal } from "./symbols.js";
import { renderDiff } from "./diff_view.js";
import { fetchTop, recordHit, resolveTop } from "./popular.js";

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
  planetFilter: "",
  sort: "",
  expanded: new Set(),
  childLimit: new Map(),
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
  diffBase: null,
  pendingDiffPath: "",
  current: null,
  jumpStack: [],
  popularity: new Map(),
  frontIds: [],
  suggestIds: [],
  suggestIdx: -1,
};

const sourceCache = new Map();
const analysisCache = new Map();
const CACHE_LIMIT = 60;

function rawUrl(id) {
  return `./raw/${state.rows[id][F.path].split("/").map(encodeURIComponent).join("/")}`;
}

function fetchSource(id) {
  if (sourceCache.has(id)) return sourceCache.get(id);
  const p = fetch(rawUrl(id)).then((r) => {
    if (!r.ok) throw new Error(`HTTP ${r.status}`);
    return r.text();
  });
  p.catch(() => sourceCache.delete(id));
  sourceCache.set(id, p);
  if (sourceCache.size > CACHE_LIMIT) {
    const oldest = sourceCache.keys().next().value;
    sourceCache.delete(oldest);
    analysisCache.delete(oldest);
  }
  return p;
}

function analysisFor(id) {
  if (!analysisCache.has(id)) analysisCache.set(id, fetchSource(id).then(analyze));
  return analysisCache.get(id);
}

function incMapFor(id) {
  const m = new Map();
  for (const tid of state.rows[id][F.includes]) {
    m.set(state.rows[tid][F.name].replace(/\.nss$/i, "").toLowerCase(), tid);
  }
  return m;
}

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
  state.planetFilter = decoded.planetFilter;
  state.sort = SORTS.some(([v]) => v === decoded.sort) ? decoded.sort : "";
  state.headersOnly = decoded.headersOnly;
  state.line = decoded.line;
  state.pendingDiffPath = decoded.diffPath;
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

  const planetSel = el("planet-filter");
  const planetCounts = new Map();
  for (const r of state.rows) {
    const name = planetOf(state.catalog, F, r);
    planetCounts.set(name, (planetCounts.get(name) || 0) + 1);
  }
  planetSel.innerHTML = `<option value="">All planets</option>` +
    (state.catalog.planets || []).map((pl) =>
      `<option value="${esc(pl)}">${esc(pl)} (${(planetCounts.get(pl) || 0).toLocaleString()})</option>`).join("");
  planetSel.value = state.planetFilter;

  el("sort-by").innerHTML = SORTS.map(([v, label]) => `<option value="${v}">${esc(label)}</option>`).join("");
  el("sort-by").value = effectiveSort(state);

  populateModuleFilter();
  el("headers-only").checked = state.headersOnly;
}

function populateModuleFilter() {
  const modSel = el("module-filter");
  const planetIdx = state.planetFilter ? state.catalog.planets.indexOf(state.planetFilter) : -1;
  const mods = state.catalog.modules
    .map((m, i) => [m, i])
    .filter(([, i]) => planetIdx < 0 || state.catalog.modulePlanet?.[i] === planetIdx)
    .map(([m]) => m)
    .sort((a, b) => a.localeCompare(b));
  if (state.moduleFilter && !mods.includes(state.moduleFilter)) state.moduleFilter = "";
  modSel.innerHTML = `<option value="">All modules (${mods.length})</option>` +
    mods.map((m) => `<option value="${esc(m)}">${esc(m)}</option>`).join("");
  modSel.value = state.moduleFilter;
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
  const sort = effectiveSort(state);
  el("sort-by").value = sort;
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
    state.matches = sortMatches(ids, state.catalog, F, sort);
    const dt = (performance.now() - t0).toFixed(1);
    el("query-perf").textContent = `${ids.length}/${res.results.length} hits · ${dt} ms (Pagefind)`;
    renderList();
    return;
  }

  state.matches = sortMatches(quickSearch(state.catalog, state.searchIndex, F, state), state.catalog, F, sort);
  const dt = (performance.now() - t0).toFixed(1);
  el("query-perf").textContent = `${state.matches.length.toLocaleString()} hits · ${dt} ms`;
  renderList();
}

const CHILD_PAGE = 25;
const MAX_DEPTH = 6;

const shortPlanet = (name) => name.replace(/ \(.*\)$/, "");

function usedLabel(n) {
  return n ? `used by ${n.toLocaleString()}` : "unused";
}

function rowKey(parentKey, id) {
  return parentKey ? `${parentKey}>${id}` : String(id);
}

// The dependents of `id`: scripts that #include it, most-used first.
function dependentsOf(id) {
  return [...state.rows[id][F.callers]].sort((a, b) =>
    state.rows[b][F.callers].length - state.rows[a][F.callers].length || a - b);
}

function toggleHtml(key, count, open) {
  if (!count) return `<span class="row-toggle-spacer" aria-hidden="true"></span>`;
  return `<button type="button" class="row-toggle" data-key="${key}" aria-expanded="${open}" ` +
    `title="${open ? "Hide" : "Show"} the ${count.toLocaleString()} script${count === 1 ? "" : "s"} that include this one" ` +
    `aria-label="${open ? "Collapse" : "Expand"} ${count.toLocaleString()} dependent${count === 1 ? "" : "s"}">${open ? "▾" : "▸"}</button>`;
}

function childrenHtml(id, key, depth, ancestors) {
  const all = dependentsOf(id);
  const limit = state.childLimit.get(key) || CHILD_PAGE;
  const shown = all.slice(0, limit);
  let html = `<div class="row-children" role="group" aria-label="Scripts that include ${esc(state.rows[id][F.name])}">`;
  for (const cid of shown) {
    const r = state.rows[cid];
    const ckey = rowKey(key, cid);
    const cycle = ancestors.has(cid);
    const n = r[F.callers].length;
    const open = !cycle && state.expanded.has(ckey) && depth < MAX_DEPTH;
    html += `<div class="child-row" style="--depth:${depth}">` +
      (cycle ? `<span class="row-toggle-spacer" aria-hidden="true"></span>` : toggleHtml(ckey, depth < MAX_DEPTH ? n : 0, open)) +
      `<button type="button" class="child-item" data-id="${cid}" title="${esc(r[F.path])}">` +
      `<span class="row-name">${esc(r[F.name])}${cycle ? " ↺" : ""}</span>` +
      `<span class="row-meta-inline">${esc(shortPlanet(planetOf(state.catalog, F, r)) || state.catalog.modules[r[F.modIdx]])}${n ? ` · ${n.toLocaleString()} use it` : ""}</span></button></div>`;
    if (open) {
      const next = new Set(ancestors);
      next.add(cid);
      html += childrenHtml(cid, ckey, depth + 1, next);
    }
  }
  if (all.length > shown.length) {
    html += `<div class="child-row" style="--depth:${depth}"><span class="row-toggle-spacer" aria-hidden="true"></span>` +
      `<button type="button" class="child-more" data-more="${key}" data-total="${all.length}">Show ${Math.min(CHILD_PAGE * 2, all.length - shown.length).toLocaleString()} more (${(all.length - shown.length).toLocaleString()} left)</button></div>`;
  }
  return html + `</div>`;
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
    const key = String(id);
    const open = state.expanded.has(key);
    return `<div class="row-wrap">` +
      `<div class="row-line">${toggleHtml(key, calCount, open)}` +
      `<button type="button" class="row-item${sel}" data-id="${id}">` +
      `<div class="row-top"><span class="row-name">${esc(row[F.name])}</span>` +
      `<span class="${treeBadgeClass(tree)}">${esc(tree)}</span></div>` +
      `<div class="row-meta">${esc(mod)} · ${row[F.lines]}L · #inc:${incCount} · ${usedLabel(calCount)}` +
      (isHdr ? ` <span class="badge badge-hdr">HDR</span>` : "") + `</div>` +
      (excerpt ? `<div class="row-excerpt">${excerpt}</div>` : "") +
      `</button></div>` +
      (open ? childrenHtml(id, key, 1, new Set([id])) : "") +
      `</div>`;
  }).join("");

  el("collapse-all").hidden = state.expanded.size === 0;

  const more = el("show-more");
  more.hidden = slice.length >= total;
  if (!more.hidden) {
    more.textContent = `Show more (${(total - slice.length).toLocaleString()} remaining)`;
  }
}

function onListClick(e) {
  const toggle = e.target.closest(".row-toggle");
  if (toggle) {
    const key = toggle.dataset.key;
    if (state.expanded.has(key)) {
      for (const k of [...state.expanded]) if (k === key || k.startsWith(`${key}>`)) state.expanded.delete(k);
    } else state.expanded.add(key);
    const scroller = el("result-list");
    const top = scroller.scrollTop;
    renderList();
    scroller.scrollTop = top;
    return;
  }
  const more = e.target.closest(".child-more");
  if (more) {
    const key = more.dataset.more;
    state.childLimit.set(key, (state.childLimit.get(key) || CHILD_PAGE) + CHILD_PAGE * 2);
    const scroller = el("result-list");
    const top = scroller.scrollTop;
    renderList();
    scroller.scrollTop = top;
    return;
  }
  const child = e.target.closest(".child-item");
  if (child) {
    selectScript(Number(child.dataset.id), null);
    return;
  }
  const item = e.target.closest(".row-item");
  if (item) openFromSearch(Number(item.dataset.id));
}

function renderHead(id) {
  const row = state.rows[id];
  const tree = state.catalog.trees[row[F.treeIdx]];
  const cont = state.catalog.containers[row[F.contIdx]];
  const rsha = row[F.retailSha];
  const ghUrl = state.repo.blobBase + row[F.path].split("/").map(encodeURIComponent).join("/");
  const back = state.jumpStack.length
    ? `<button class="btn" id="jump-back" type="button" title="Back (Alt+Left)">← Back</button>`
    : "";

  if (state.diffBase !== null) {
    const base = state.rows[state.diffBase];
    el("viewer-head").innerHTML =
      `<div class="viewer-path"><strong>${esc(base[F.path])}</strong> <span class="muted">→</span> <strong>${esc(row[F.path])}</strong></div>` +
      `<div class="viewer-meta"><span class="badge badge-diff">DIFF</span>` +
      `<span id="diff-stats" class="muted">comparing…</span>` +
      `<button class="btn" id="diff-swap" type="button">Swap sides</button>` +
      `<button class="btn" id="diff-pick" type="button">Change base…</button>` +
      `<button class="btn" id="diff-close" type="button">Close diff</button>${back}</div>`;
    el("diff-swap").onclick = () => selectScript(state.diffBase, null, id);
    el("diff-pick").onclick = openDiffPicker;
    el("diff-close").onclick = () => selectScript(id, null);
  } else {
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
      `<button class="btn" id="diff-btn" type="button">Diff with…</button>${back}` +
      `<a href="${ghUrl}" target="_blank" rel="noopener">View on GitHub ↗</a>` +
      `</div>`;
    const copySha = el("copy-sha");
    if (copySha) copySha.onclick = () => copyWithFeedback(copySha, rsha);
    const copyLink = el("copy-link");
    if (copyLink) copyLink.onclick = () => copyWithFeedback(copyLink, location.href);
    el("diff-btn").onclick = openDiffPicker;
  }
  const backBtn = el("jump-back");
  if (backBtn) backBtn.onclick = jumpBack;
}

function scrollToLine(n) {
  state.line = n;
  syncUrl();
  const body = el("viewer-body");
  body.querySelectorAll("tr.hl").forEach((r) => r.classList.remove("hl"));
  const tr = document.getElementById(`L${n}`);
  if (tr) {
    tr.classList.add("hl");
    tr.scrollIntoView({ block: "center" });
  }
}

async function showDiff(id, baseId) {
  const body = el("viewer-body");
  let srcA;
  let srcB;
  try {
    [srcB, srcA] = await Promise.all([fetchSource(id), fetchSource(baseId)]);
  } catch (err) {
    if (state.selectedId === id) body.innerHTML = `<div class="empty-state">Failed to load source: ${esc(err.message)}</div>`;
    return;
  }
  if (state.selectedId !== id || state.diffBase !== baseId) return;
  state.current = null;
  const r = renderDiff(body, {
    srcA,
    srcB,
    nameA: esc(state.rows[baseId][F.name]),
    nameB: esc(state.rows[id][F.name]),
    incMapA: incMapFor(baseId),
    incMapB: incMapFor(id),
  });
  const stats = el("diff-stats");
  if (stats) stats.textContent = r.identical ? "identical" : `+${r.added.toLocaleString()} −${r.removed.toLocaleString()} lines`;
}

async function selectScript(id, targetLine, diffBaseId = null) {
  const row = state.rows[id];
  if (!row) return;
  hideCtxMenu();
  state.selectedId = id;
  state.diffBase = diffBaseId;
  state.line = targetLine || null;
  syncUrl();

  el("result-list").querySelectorAll(".row-item").forEach((b) => {
    b.classList.toggle("selected", Number(b.dataset.id) === id);
  });

  renderHead(id);
  renderRelationships(id);
  el("viewer-body").innerHTML = `<div class="empty-state muted">Loading source…</div>`;

  if (diffBaseId !== null) {
    await showDiff(id, diffBaseId);
    return;
  }

  let src = "";
  try {
    src = await fetchSource(id);
  } catch (err) {
    el("viewer-body").innerHTML = `<div class="empty-state">Failed to load source: ${esc(err.message)}</div>`;
    return;
  }
  if (state.selectedId !== id || state.diffBase !== null) return;

  const analysis = analyze(src);
  state.current = { id, src, analysis };

  const highlightedLines = highlightLines(src, incMapFor(id));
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
    node.addEventListener("click", (e) => {
      if (e.ctrlKey || e.metaKey) return;
      selectScript(Number(node.dataset.inc), null);
    });
  });
  el("viewer-body").querySelectorAll(".ln").forEach((td) => {
    td.addEventListener("click", () => scrollToLine(Number(td.dataset.ln)));
  });

  if (state.line) {
    const tr = document.getElementById(`L${state.line}`);
    if (tr) tr.scrollIntoView({ block: "center" });
  }

  const copySrc = el("copy-src");
  if (copySrc) copySrc.onclick = () => copyWithFeedback(copySrc, src);
}

// ---------- Go to Definition ----------

function includeOrder(rootId, cap = 40) {
  const order = [];
  const seen = new Set([rootId]);
  const walk = (id) => {
    for (const tid of state.rows[id][F.includes]) {
      if (seen.has(tid) || order.length >= cap) continue;
      seen.add(tid);
      order.push(tid);
      walk(tid);
    }
  };
  walk(rootId);
  return order;
}

async function resolveDefinition(word, lineIdx) {
  const cur = state.current;
  if (!cur || !isIdentifier(word) || KEYWORDS.has(word)) return null;

  const local = resolveLocal(cur.analysis, lineIdx, word);
  if (local) return { id: cur.id, line: local, kind: "local" };

  const own = cur.analysis.globals.get(word);
  if (own?.hasBody) return { id: cur.id, line: own.line, kind: own.kind };
  let proto = own ? { id: cur.id, line: own.line, kind: own.kind } : null;

  const order = includeOrder(cur.id);
  const analyses = await Promise.all(order.map((tid) => analysisFor(tid).catch(() => null)));
  for (let i = 0; i < order.length; i++) {
    const d = analyses[i]?.globals.get(word);
    if (!d) continue;
    const hit = { id: order[i], line: d.line, kind: d.kind };
    if (d.hasBody) return hit;
    proto = proto || hit;
  }
  return proto;
}

function pushJump(fromLine) {
  if (state.selectedId === null || state.diffBase !== null) return;
  const last = state.jumpStack[state.jumpStack.length - 1];
  const here = { id: state.selectedId, line: fromLine ?? state.line };
  if (!last || last.id !== here.id || last.line !== here.line) state.jumpStack.push(here);
  if (state.jumpStack.length > 50) state.jumpStack.shift();
}

function jumpBack() {
  const prev = state.jumpStack.pop();
  if (!prev) return;
  if (prev.id === state.selectedId && state.diffBase === null) {
    if (prev.line) scrollToLine(prev.line);
    renderHead(state.selectedId);
  } else {
    selectScript(prev.id, prev.line);
  }
}

async function goToDefinition(word, lineIdx) {
  const def = await resolveDefinition(word, lineIdx);
  if (!def) {
    showToast(`No definition of ${word} in this script or its includes. It may be an engine function from nwscript.nss.`);
    return;
  }
  pushJump(lineIdx + 1);
  if (def.id === state.selectedId && state.diffBase === null) {
    scrollToLine(def.line);
    renderHead(def.id);
  } else {
    selectScript(def.id, def.line);
  }
}

function pointInfo(x, y) {
  let node = null;
  let offset = 0;
  if (document.caretPositionFromPoint) {
    const p = document.caretPositionFromPoint(x, y);
    node = p?.offsetNode;
    offset = p?.offset ?? 0;
  } else if (document.caretRangeFromPoint) {
    const r = document.caretRangeFromPoint(x, y);
    node = r?.startContainer;
    offset = r?.startOffset ?? 0;
  }
  if (!node || node.nodeType !== 3) return null;
  const tr = node.parentElement?.closest("tr[id^='L']");
  if (!tr || !node.parentElement.closest(".lc")) return null;
  const text = node.textContent;
  const isW = (ch) => ch !== undefined && /\w/.test(ch);
  let a = offset;
  let b = offset;
  while (a > 0 && isW(text[a - 1])) a--;
  while (b < text.length && isW(text[b])) b++;
  const word = text.slice(a, b);
  return { word: isIdentifier(word) ? word : "", lineIdx: Number(tr.id.slice(1)) - 1 };
}

function selectionInfo() {
  const sel = window.getSelection();
  const word = sel?.toString().trim() || "";
  if (!isIdentifier(word)) return null;
  const tr = sel.anchorNode?.parentElement?.closest("tr[id^='L']");
  return tr ? { word, lineIdx: Number(tr.id.slice(1)) - 1 } : null;
}

// ---------- Context menu, toast ----------

function hideCtxMenu() {
  const m = el("ctx-menu");
  if (m) m.hidden = true;
}

function showToast(msg) {
  const t = el("toast");
  t.textContent = msg;
  t.hidden = false;
  clearTimeout(showToast.timer);
  showToast.timer = setTimeout(() => {
    t.hidden = true;
  }, 4500);
}

function showCtxMenu(x, y, items) {
  const m = el("ctx-menu");
  m.innerHTML = "";
  const nodes = items.map((it) => {
    const b = document.createElement("button");
    b.type = "button";
    b.setAttribute("role", "menuitem");
    b.className = "ctx-item";
    b.disabled = !!it.disabled;
    b.textContent = it.label;
    if (it.hint) {
      const h = document.createElement("span");
      h.className = "ctx-hint";
      h.textContent = it.hint;
      b.appendChild(h);
    }
    b.addEventListener("click", () => {
      hideCtxMenu();
      it.run?.();
    });
    m.appendChild(b);
    return b;
  });
  m.hidden = false;
  const w = m.offsetWidth;
  const h = m.offsetHeight;
  m.style.left = `${Math.max(4, Math.min(x, window.innerWidth - w - 4))}px`;
  m.style.top = `${Math.max(4, Math.min(y, window.innerHeight - h - 4))}px`;
  nodes[0]?.focus({ preventScroll: true });
  return nodes;
}

function onViewerContextMenu(e) {
  if (!e.target.closest(".lc") || state.diffBase !== null || !state.current) return;
  e.preventDefault();
  const info = pointInfo(e.clientX, e.clientY);
  const word = info?.word || "";
  const items = [];
  if (word) {
    items.push({ label: `Go to Definition`, hint: "F12", disabled: true });
    items.push({
      label: `Find “${word}” in all scripts`,
      run: () => {
        state.mode = "code";
        state.query = word;
        el("search-input").value = word;
        updateModeUi();
        runSearch();
      },
    });
  }
  items.push({ label: "Diff with…", run: openDiffPicker });
  const nodes = showCtxMenu(e.clientX, e.clientY, items);
  if (word) {
    const defBtn = nodes[0];
    defBtn.textContent = `Go to Definition: ${word}…`;
    resolveDefinition(word, info.lineIdx).then((def) => {
      if (el("ctx-menu").hidden) return;
      if (!def) {
        defBtn.textContent = `No definition for ${word}`;
        const sub = document.createElement("span");
        sub.className = "ctx-hint";
        sub.textContent = "engine?";
        defBtn.appendChild(sub);
        return;
      }
      const where = def.id === state.selectedId ? `line ${def.line}` : `${state.rows[def.id][F.name]}:${def.line}`;
      defBtn.textContent = `Go to Definition: ${word}`;
      const sub = document.createElement("span");
      sub.className = "ctx-hint";
      sub.textContent = where;
      defBtn.appendChild(sub);
      defBtn.disabled = false;
      defBtn.onclick = () => {
        hideCtxMenu();
        goToDefinition(word, info.lineIdx);
      };
    });
  }
}

// ---------- Diff picker ----------

function openDiffPicker() {
  if (state.selectedId === null) {
    showToast("Open a script first, then pick what to compare it with.");
    return;
  }
  const dlg = el("diff-picker");
  el("diff-picker-input").value = "";
  renderDiffPicker();
  dlg.showModal();
  el("diff-picker-input").focus();
}

function renderDiffPicker() {
  const cur = state.rows[state.selectedId];
  const q = el("diff-picker-input").value;
  let ids;
  let heading;
  if (q.trim()) {
    ids = suggest(state.catalog, state.searchIndex, F, q, state.popularity, 40);
    heading = "Matching scripts";
  } else {
    const seen = new Set();
    ids = [...cur[F.sameName], ...cur[F.similar].map((s) => s[0])].filter((i) => !seen.has(i) && seen.add(i));
    heading = ids.length ? "Same filename or similar to this script" : "Type a script name";
  }
  ids = ids.filter((i) => i !== state.selectedId).slice(0, 40);
  el("diff-picker-head").textContent = heading;
  el("diff-picker-list").innerHTML = ids.map((i) => {
    const r = state.rows[i];
    return `<li><button type="button" class="rel-link" data-pick="${i}" title="${esc(r[F.path])}">` +
      `<span class="rel-name">${esc(r[F.name])}</span><span class="rel-sub">${esc(state.catalog.modules[r[F.modIdx]])}</span></button></li>`;
  }).join("") || `<li class="rel-empty">Nothing to show</li>`;
  el("diff-picker-list").querySelectorAll("[data-pick]").forEach((b) => {
    b.addEventListener("click", () => {
      el("diff-picker").close();
      selectScript(state.selectedId, null, Number(b.dataset.pick));
    });
  });
}

// ---------- Popular scripts and autocomplete ----------

function openFromSearch(id) {
  recordHit(SITE_CONFIG.popularEndpoint, state.rows[id][F.path]);
  selectScript(id, null);
}

function fallbackFrontIds() {
  const ids = [];
  state.rows.forEach((r, i) => {
    if (r[F.flags] & 1) ids.push(i);
  });
  ids.sort((a, b) => state.rows[b][F.callers].length - state.rows[a][F.callers].length);
  return ids.slice(0, 10);
}

function renderPopularSection(usingServer) {
  const list = el("popular-list");
  if (!list) return;
  const head = el("popular-heading");
  const note = el("popular-note");
  head.textContent = usingServer ? "Most searched scripts" : "Most-included headers";
  note.textContent = usingServer
    ? "Counted once per visitor per day. Only scripts that exist in the catalog can appear."
    : "Search counts aren't available yet, so these are the headers other scripts include most.";
  list.innerHTML = state.frontIds.map((id) => {
    const r = state.rows[id];
    const count = usingServer ? state.popularity.get(id) : r[F.callers].length;
    const unit = usingServer ? (count === 1 ? "search" : "searches") : "scripts include it";
    return `<li><button type="button" class="pop-item" data-id="${id}" title="${esc(r[F.path])}">` +
      `<span class="pop-name">${esc(r[F.name])}</span>` +
      `<span class="pop-meta">${esc(state.catalog.trees[r[F.treeIdx]])} · ${count.toLocaleString()} ${unit}</span></button></li>`;
  }).join("");
  list.querySelectorAll(".pop-item").forEach((b) => {
    b.addEventListener("click", () => openFromSearch(Number(b.dataset.id)));
  });
}

async function loadPopular() {
  const top = await fetchTop(SITE_CONFIG.popularEndpoint, 30);
  const resolved = resolveTop(top, state.byPath);
  if (resolved.length) {
    state.popularity = new Map(resolved.map((r) => [r.id, r.count]));
    state.frontIds = resolved.slice(0, 10).map((r) => r.id);
    renderPopularSection(true);
  } else {
    state.frontIds = fallbackFrontIds();
    renderPopularSection(false);
  }
}

function hideSuggest() {
  state.suggestIds = [];
  state.suggestIdx = -1;
  el("suggest").hidden = true;
  el("search-input").setAttribute("aria-expanded", "false");
  el("search-input").removeAttribute("aria-activedescendant");
}

function renderSuggest() {
  const input = el("search-input");
  if (state.mode !== "lookup") return hideSuggest();
  const q = input.value.trim();
  const ids = q
    ? suggest(state.catalog, state.searchIndex, F, q, state.popularity, 8)
    : state.frontIds.slice(0, 8);
  state.suggestIds = ids;
  state.suggestIdx = -1;
  const box = el("suggest");
  if (!ids.length) return hideSuggest();
  box.innerHTML =
    `<li class="suggest-head" role="presentation">${q ? "Scripts" : (state.popularity.size ? "Most searched" : "Most-included headers")}</li>` +
    ids.map((id, i) => {
      const r = state.rows[id];
      const pop = state.popularity.get(id);
      return `<li role="option" id="sg-${i}" data-id="${id}" class="suggest-item"><span class="pop-name">${esc(r[F.name])}</span>` +
        `<span class="pop-meta">${esc(state.catalog.trees[r[F.treeIdx]])}${pop ? ` · ${pop.toLocaleString()} ${pop === 1 ? "search" : "searches"}` : ""}</span></li>`;
    }).join("");
  box.hidden = false;
  input.setAttribute("aria-expanded", "true");
  box.querySelectorAll(".suggest-item").forEach((li) => {
    li.addEventListener("mousedown", (e) => {
      e.preventDefault();
      pickSuggestion(Number(li.dataset.id));
    });
  });
}

function pickSuggestion(id) {
  const input = el("search-input");
  input.value = state.rows[id][F.name];
  state.query = input.value;
  hideSuggest();
  runSearch().then(() => openFromSearch(id));
}

function moveSuggest(delta) {
  const n = state.suggestIds.length;
  if (!n) return;
  state.suggestIdx = (state.suggestIdx + delta + n + 1) % (n + 1);
  if (state.suggestIdx >= n) state.suggestIdx = -1;
  el("suggest").querySelectorAll(".suggest-item").forEach((li, i) => {
    li.classList.toggle("active", i === state.suggestIdx);
    li.setAttribute("aria-selected", String(i === state.suggestIdx));
  });
  const input = el("search-input");
  if (state.suggestIdx >= 0) input.setAttribute("aria-activedescendant", `sg-${state.suggestIdx}`);
  else input.removeAttribute("aria-activedescendant");
}

function diffBtn(id) {
  return `<button type="button" class="rel-diff" data-diff="${id}" title="Diff this script against it" aria-label="Diff against ${esc(state.rows[id][F.name])}">⇄</button>`;
}

function renderRelLinks(ids, withDiff = false) {
  if (!ids.length) return `<div class="rel-empty">None</div>`;
  return ids.map((id) => {
    const r = state.rows[id];
    const mod = state.catalog.modules[r[F.modIdx]];
    return `<div class="rel-row"><button type="button" class="rel-link" data-jump="${id}" title="${esc(r[F.path])}">` +
      `<span class="rel-name">${esc(r[F.name])}</span><span class="rel-sub">${esc(mod)}</span></button>${withDiff ? diffBtn(id) : ""}</div>`;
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
        return `<div class="rel-row"><button type="button" class="rel-link" data-jump="${tid}" title="${esc(r[F.path])}">` +
          `<span class="rel-name">${esc(r[F.name])}</span>` +
          `<span class="rel-sub">${esc(mod)}</span>` +
          `<span class="sim-pct">${pct}%</span></button>${diffBtn(tid)}</div>`;
      }).join("")
    : `<div class="rel-empty">None above 25% overlap</div>`;

  const body = el("rel-body");
  body.innerHTML =
    `<div class="rel-sec"><h3>Includes chain (${row[F.includes].length} direct)</h3>${treeHtml(incTree)}</div>` +
    `<div class="rel-sec"><h3>Used by / callers (${row[F.callers].length} direct)</h3>${treeHtml(calTree)}</div>` +
    `<div class="rel-sec"><h3>Similar scripts (${row[F.similar].length})</h3>${simHtml}</div>` +
    `<div class="rel-sec"><h3>Exact clones (${row[F.clones].length})</h3>${renderRelLinks(row[F.clones])}</div>` +
    `<div class="rel-sec"><h3>Same filename elsewhere (${row[F.sameName].length})</h3>${renderRelLinks(row[F.sameName], true)}</div>`;

  body.querySelectorAll("[data-jump]").forEach((btn) => {
    btn.addEventListener("click", () => selectScript(Number(btn.dataset.jump), null));
  });
  body.querySelectorAll("[data-diff]").forEach((btn) => {
    btn.addEventListener("click", () => selectScript(id, null, Number(btn.dataset.diff)));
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

  input.addEventListener("focus", renderSuggest);
  input.addEventListener("blur", () => setTimeout(hideSuggest, 120));
  input.addEventListener("input", renderSuggest);

  input.addEventListener("keydown", (e) => {
    const open = !el("suggest").hidden;
    if (open && (e.key === "ArrowDown" || e.key === "ArrowUp")) {
      e.preventDefault();
      moveSuggest(e.key === "ArrowDown" ? 1 : -1);
      return;
    }
    if (e.key === "Enter") {
      e.preventDefault();
      if (open && state.suggestIdx >= 0) {
        pickSuggestion(state.suggestIds[state.suggestIdx]);
      } else if (state.matches.length) {
        hideSuggest();
        openFromSearch(state.matches[0]);
      }
      return;
    }
    if (e.key === "Escape" && open) {
      e.preventDefault();
      hideSuggest();
      return;
    }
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
  el("planet-filter").addEventListener("change", (e) => {
    state.planetFilter = e.target.value;
    populateModuleFilter();
    runSearch();
  });
  el("sort-by").addEventListener("change", (e) => {
    state.sort = e.target.value;
    runSearch();
  });
  el("result-list").addEventListener("click", onListClick);
  el("collapse-all").addEventListener("click", () => {
    state.expanded.clear();
    renderList();
  });
  el("show-more").addEventListener("click", () => {
    state.shown += PAGE_SIZE;
    renderList();
  });

  el("viewer-body").addEventListener("contextmenu", onViewerContextMenu);
  el("viewer-body").addEventListener("click", (e) => {
    if (!(e.ctrlKey || e.metaKey) || !e.target.closest(".lc") || state.diffBase !== null) return;
    const info = pointInfo(e.clientX, e.clientY);
    if (info?.word) {
      e.preventDefault();
      goToDefinition(info.word, info.lineIdx);
    }
  });
  document.addEventListener("click", (e) => {
    if (!e.target.closest("#ctx-menu")) hideCtxMenu();
  });
  window.addEventListener("blur", hideCtxMenu);
  window.addEventListener("resize", hideCtxMenu);
  el("viewer-body").addEventListener("scroll", hideCtxMenu, { passive: true });
  el("diff-picker-input").addEventListener("input", renderDiffPicker);
  el("diff-picker-close").addEventListener("click", () => el("diff-picker").close());

  document.addEventListener("keydown", (e) => {
    if (e.key === "Escape") hideCtxMenu();
    if (e.key === "F12" && state.current) {
      const info = selectionInfo();
      if (info) {
        e.preventDefault();
        goToDefinition(info.word, info.lineIdx);
        return;
      }
    }
    if (e.altKey && e.key === "ArrowLeft" && state.jumpStack.length) {
      e.preventDefault();
      jumpBack();
      return;
    }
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
  state.frontIds = fallbackFrontIds();
  renderPopularSection(false);
  loadPopular();
  if (initialPath && state.byPath.has(initialPath)) {
    const base = state.pendingDiffPath && state.byPath.has(state.pendingDiffPath) ? state.byPath.get(state.pendingDiffPath) : null;
    selectScript(state.byPath.get(initialPath), state.line, base);
  }
}

init().catch((err) => {
  el("corpus-stats").textContent = `Load error: ${err.message}`;
});
