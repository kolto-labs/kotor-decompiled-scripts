import test from "node:test";
import assert from "node:assert/strict";

import {
  buildSearchIndex,
  buildTransitiveTree,
  createFieldMap,
  decodeUrlState,
  encodeUrlState,
  highlightLine,
  highlightLines,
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

test("highlightLines keeps multi-line block comments as comments without keyword/type tokens", () => {
  const src = [
    "/*",
    "    This include houses all of the stunt/render",
    "    calls for the end game. if void return for",
    "    modules sta_m45ac and sta_m45ad.",
    "*/",
    "void main() {",
    "    for (int i = 0; i < 1; i++) {}",
    "}",
  ].join("\r\n");
  const lines = highlightLines(src);
  assert.equal(lines.length, 8);
  for (let i = 0; i < 5; i++) {
    assert.match(lines[i], /^<span class="tok-com">[\s\S]*<\/span>$/);
    assert.doesNotMatch(lines[i], /tok-kw|tok-ty/);
  }
  assert.match(lines[5], /<span class="tok-ty">void<\/span>/);
  assert.match(lines[6], /<span class="tok-kw">for<\/span>/);
  assert.match(lines[6], /<span class="tok-ty">int<\/span>/);
});

test("highlightLines handles inline block comments and re-opened comments on the same line", () => {
  const src = [
    "/* comment */ int x = 1;",
    "int a = 0; /* opens",
    "still comment for void */ int b = 2; /* reopens",
    "if while */ return;",
  ].join("\n");
  const lines = highlightLines(src);
  assert.match(lines[0], /^<span class="tok-com">\/\* comment \*\/<\/span> <span class="tok-ty">int<\/span>/);
  assert.match(lines[1], /<span class="tok-ty">int<\/span>.*<span class="tok-com">\/\* opens<\/span>$/);
  assert.match(lines[2], /^<span class="tok-com">still comment for void \*\/<\/span> <span class="tok-ty">int<\/span>.*<span class="tok-com">\/\* reopens<\/span>$/);
  assert.doesNotMatch(lines[2].split("*/")[0], /tok-kw|tok-ty/);
  assert.match(lines[3], /^<span class="tok-com">if while \*\/<\/span> <span class="tok-kw">return<\/span>;$/);
});

test("highlightLines does not start block comments from // comments or string literals", () => {
  const src = [
    "// /* not a block comment",
    "int a = 1;",
    'string s = "/* also not a block comment";',
    'string t = "escaped \\" /* still string";',
    "for (int i = 0; i < 1; i++) {}",
  ].join("\n");
  const lines = highlightLines(src);
  assert.match(lines[0], /^<span class="tok-com">\/\/ \/\* not a block comment<\/span>$/);
  assert.match(lines[1], /<span class="tok-ty">int<\/span>/);
  assert.match(lines[2], /<span class="tok-str">&quot;\/\* also not a block comment&quot;<\/span>/);
  assert.match(lines[3], /<span class="tok-str">&quot;escaped \\&quot; \/\* still string&quot;<\/span>/);
  assert.match(lines[4], /<span class="tok-kw">for<\/span>/);
});

test("highlightLines treats /*/ as an unclosed block comment opener", () => {
  const lines = highlightLines("/*/ for\nvoid */ int x = 1;");
  assert.equal(lines[0], '<span class="tok-com">/*/ for</span>');
  assert.match(lines[1], /^<span class="tok-com">void \*\/<\/span> <span class="tok-ty">int<\/span>/);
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
