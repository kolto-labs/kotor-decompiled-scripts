import test from "node:test";
import assert from "node:assert/strict";
import { recordHit, resolveTop } from "./popular.js";
import { suggest, createFieldMap, buildSearchIndex, decodeUrlState, encodeUrlState, quickSearch, sortMatches, effectiveSort, planetOf } from "./catalog_engine.js";

const catalog = {
  fields: ["id", "treeIdx", "modIdx", "name", "path", "contIdx", "retailSha", "srcSha", "callers"],
  trees: ["K1/Data"], modules: ["m"], containers: [""],
  rows: [
    [0, 0, 0, "k_inc_generic.nss", "K1/Data/k_inc_generic.nss", 0, "", "", [1, 2, 3]],
    [1, 0, 0, "k_inc_gensupport.nss", "K1/Data/k_inc_gensupport.nss", 0, "", "", [1]],
    [2, 0, 0, "a_walkways.nss", "K1/Data/a_walkways.nss", 0, "", "", []],
  ],
};
const F = createFieldMap(catalog.fields);
const { byPath, searchIndex } = buildSearchIndex(catalog, F);

test("resolveTop drops paths that are not real scripts, duplicates and junk counts", () => {
  const top = [
    { path: "K1/Data/a_walkways.nss", count: 9 },
    { path: "Totally/Fake/script.nss", count: 9999 },
    { path: "K1/Data/a_walkways.nss", count: 5 },
    { path: "K1/Data/k_inc_generic.nss", count: "x" },
    { path: "K1/Data/k_inc_generic.nss", count: 3 },
    null,
  ];
  assert.deepEqual(resolveTop(top, byPath), [{ id: 2, count: 9 }, { id: 0, count: 3 }]);
  assert.deepEqual(resolveTop("nope", byPath), []);
});

test("suggest only returns catalog rows and ranks by match, then popularity", () => {
  assert.deepEqual(suggest(catalog, searchIndex, F, "k_inc_gen"), [0, 1]);
  assert.deepEqual(suggest(catalog, searchIndex, F, "k_inc_gen", new Map([[1, 50]])), [1, 0]);
  assert.deepEqual(suggest(catalog, searchIndex, F, "zzz_troll", new Map([[1, 50]])), []);
  assert.deepEqual(suggest(catalog, searchIndex, F, "", new Map([[2, 4]])), [2]);
  assert.deepEqual(suggest(catalog, searchIndex, F, ""), []);
});

test("recordHit sends once per path per session and is a no-op without an endpoint", () => {
  const store = new Map();
  const storage = { getItem: (k) => store.get(k) ?? null, setItem: (k, v) => store.set(k, v) };
  const sent = [];
  const fetchImpl = (url, init) => { sent.push([url, init.body]); return Promise.resolve({}); };
  assert.equal(recordHit("", "a", { storage, fetchImpl }), false);
  assert.equal(recordHit("https://w.example/", "K1/a.nss", { storage, fetchImpl }), true);
  assert.equal(recordHit("https://w.example/", "K1/a.nss", { storage, fetchImpl }), false);
  assert.deepEqual(sent, [["https://w.example/hit", '{"path":"K1/a.nss"}']]);
});

test("diff base round-trips through the URL", () => {
  const state = { selectedId: 2, diffBase: 0, query: "", mode: "lookup", treeFilter: "", moduleFilter: "", headersOnly: false, line: null };
  const url = encodeUrlState(state, catalog.rows, F, "/x/");
  const d = decodeUrlState(url.slice(url.indexOf("?")), "");
  assert.equal(d.selectedPath, "K1/Data/a_walkways.nss");
  assert.equal(d.diffPath, "K1/Data/k_inc_generic.nss");
});

const planetCatalog = {
  ...catalog,
  modules: ["scripts.bif", "M03AA_Taris_Lower_City_tar_m03aa"],
  planets: ["Taris", "Shared (engine and includes)"],
  modulePlanet: [1, 0],
  rows: [
    [0, 0, 0, "k_inc_generic.nss", "a", 0, "", "", [1, 2, 3], 10, []],
    [1, 0, 1, "k_ptar_a.nss", "b", 0, "", "", [2], 50, [0]],
    [2, 0, 1, "k_ptar_b.nss", "c", 0, "", "", [], 5, [0, 1]],
    [3, 0, 1, "k_ptar_c.nss", "d", 0, "", "", [1, 2], 80, []],
  ],
  fields: ["id", "treeIdx", "modIdx", "name", "path", "contIdx", "retailSha", "srcSha", "callers", "lines", "includes"],
};
const PF = createFieldMap(planetCatalog.fields);
const pIndex = buildSearchIndex(planetCatalog, PF).searchIndex;

test("planet filter keeps only scripts from modules on that planet", () => {
  assert.equal(planetOf(planetCatalog, PF, planetCatalog.rows[1]), "Taris");
  assert.deepEqual(quickSearch(planetCatalog, pIndex, PF, { planetFilter: "Taris" }), [1, 2, 3]);
  assert.deepEqual(quickSearch(planetCatalog, pIndex, PF, { planetFilter: "Shared (engine and includes)" }), [0]);
  assert.deepEqual(quickSearch(planetCatalog, pIndex, PF, { planetFilter: "Taris", query: "ptar_b" }), [2]);
});

test("sortMatches orders by usage, includes, length and planet without changing the default", () => {
  const ids = [0, 1, 2, 3];
  assert.equal(sortMatches(ids, planetCatalog, PF, "name"), ids);
  assert.deepEqual(sortMatches(ids, planetCatalog, PF, "used"), [0, 3, 1, 2]);
  assert.deepEqual(sortMatches(ids, planetCatalog, PF, "used-asc"), [2, 1, 3, 0]);
  assert.deepEqual(sortMatches(ids, planetCatalog, PF, "includes"), [2, 1, 0, 3]);
  assert.deepEqual(sortMatches(ids, planetCatalog, PF, "lines"), [3, 1, 0, 2]);
  assert.deepEqual(sortMatches(ids, planetCatalog, PF, "planet"), [1, 2, 3, 0]);
  assert.deepEqual(ids, [0, 1, 2, 3]);
});

test("planet and sort round-trip through the URL; the default sort is omitted", () => {
  const base = { selectedId: null, diffBase: null, query: "", mode: "lookup", treeFilter: "", moduleFilter: "", headersOnly: false, line: null };
  const url = encodeUrlState({ ...base, planetFilter: "Taris", sort: "used" }, planetCatalog.rows, PF, "/x/");
  const d = decodeUrlState(url.slice(url.indexOf("?")), "");
  assert.equal(d.planetFilter, "Taris");
  assert.equal(d.sort, "used");
  assert.ok(!encodeUrlState({ ...base, planetFilter: "", sort: "" }, planetCatalog.rows, PF, "/x/").includes("sort="));
  assert.ok(encodeUrlState({ ...base, planetFilter: "", sort: "name" }, planetCatalog.rows, PF, "/x/").includes("sort=name"));
});

test("browsing defaults to most used, full-text keeps relevance, an explicit choice wins", () => {
  assert.equal(effectiveSort({ sort: "", mode: "quick", query: "" }), "used");
  assert.equal(effectiveSort({ sort: "", mode: "quick", query: "k_inc" }), "used");
  assert.equal(effectiveSort({ sort: "", mode: "code", query: "GetFirstPC" }), "name");
  assert.equal(effectiveSort({ sort: "used", mode: "code", query: "GetFirstPC" }), "used");
  assert.equal(effectiveSort({ sort: "name", mode: "quick", query: "" }), "name");
});
