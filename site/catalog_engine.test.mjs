import test from "node:test";
import assert from "node:assert/strict";

import {
  buildSearchIndex,
  buildTransitiveTree,
  createFieldMap,
  decodeUrlState,
  encodeUrlState,
  highlightLine,
  quickSearch,
  resolveRepo,
} from "./catalog_engine.js";

test("createFieldMap adapts cleanly to permuted catalog.fields order", () => {
  const fields = ["path", "name", "id", "treeIdx", "modIdx", "contIdx", "flags", "retailSha", "srcSha", "includes", "callers"];
  const catalog = {
    fields,
    trees: ["K1/Data", "TSL/Vanilla"],
    modules: ["scripts.bif", "m01"],
    containers: ["", "scripts.bif"],
    rows: [
      ["K1/Data/scripts.bif/h_a.nss", "h_a.nss", 0, 0, 0, 1, 1, "abc123", "def456", [1], []],
      ["TSL/Vanilla/Modules/m01/s.nss", "s.nss", 1, 1, 1, 0, 0, "", "789012", [], [0]],
    ],
  };
  const F = createFieldMap(catalog.fields);
  const { byPath, searchIndex } = buildSearchIndex(catalog, F);
  assert.equal(byPath.get("K1/Data/scripts.bif/h_a.nss"), 0);
  assert.deepEqual(quickSearch(catalog, searchIndex, F, { headersOnly: true }), [0]);
  assert.deepEqual(quickSearch(catalog, searchIndex, F, { query: "abc123" }), [0]);
  assert.deepEqual(quickSearch(catalog, searchIndex, F, { treeFilter: "TSL/Vanilla" }), [1]);
});

test("buildTransitiveTree handles cycles and maxNodes cap", () => {
  const F = createFieldMap(["includes"]);
  const rows = [
    [[1]],
    [[0, 2]],
    [[3]],
    [[]],
  ];
  const full = buildTransitiveTree(rows, F, 0, "includes", 10);
  assert.deepEqual(full.items, [
    { id: 1, depth: 0, cycle: false },
    { id: 0, depth: 1, cycle: true },
    { id: 2, depth: 1, cycle: false },
    { id: 3, depth: 2, cycle: false },
  ]);
  assert.equal(full.truncated, false);
  const capped = buildTransitiveTree(rows, F, 0, "includes", 2);
  assert.equal(capped.items.length, 2);
  assert.equal(capped.truncated, true);
});

test("highlightLine turns resolved #include into clickable link and escapes HTML", () => {
  const html = highlightLine('#include "k_inc_generic" // <tag>', new Map([["k_inc_generic", 42]]));
  assert.match(html, /data-inc="42"/);
  assert.match(html, /&lt;tag&gt;/);
});

test("resolveRepo prefers catalog.repo, falls back to github.io, then default", () => {
  assert.equal(
    resolveRepo({ repo: "alice/fork", branch: "dev" }).blobBase,
    "https://github.com/alice/fork/blob/dev/"
  );
  assert.equal(
    resolveRepo({ repo: "" }, { hostname: "bob.github.io", pathname: "/kotor-scripts/" }).repoUrl,
    "https://github.com/bob/kotor-scripts"
  );
  assert.equal(
    resolveRepo({}, { hostname: "localhost", pathname: "/" }).slug,
    "kolto-labs/kotor-decompiled-scripts"
  );
});

test("URL state round-trips through encodeUrlState and decodeUrlState", () => {
  const F = createFieldMap(["path"]);
  const rows = [["K1/Modules/m01/s.nss"]];
  const url = encodeUrlState(
    { selectedId: 0, query: "door", mode: "code", treeFilter: "K1/Modules", moduleFilter: "m01", headersOnly: true, line: 12 },
    rows,
    F,
    "/"
  );
  const [qs, hash] = url.split("#");
  const parsed = decodeUrlState(qs, hash ? "#" + hash : "");
  assert.equal(parsed.selectedPath, "K1/Modules/m01/s.nss");
  assert.equal(parsed.query, "door");
  assert.equal(parsed.mode, "code");
  assert.equal(parsed.treeFilter, "K1/Modules");
  assert.equal(parsed.moduleFilter, "m01");
  assert.equal(parsed.headersOnly, true);
  assert.equal(parsed.line, 12);
});
