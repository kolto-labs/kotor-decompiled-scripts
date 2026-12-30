import test from "node:test";
import assert from "node:assert/strict";
import { analyze, maskCode, resolveLocal, wordAt } from "./symbols.js";

const SRC = `// void ghost() {}
/* int hidden = 1;
   void alsoHidden(); */
int GLOBAL_A = 5;
const int MAX_N = 10, OTHER = 2;
string s = "void fake() {";
struct Pair { int a; int b; };
void Proto(int n);
int Helper(int n)
{
    int local = n + 1;
    return local;
}
void Proto(int n)
{
    int x = Helper(n);
    if (x) { int inner = 2; }
}
void main()
{
    int count = 3;
    Proto(count);
}
`;

test("maskCode blanks comments and strings but keeps offsets", () => {
  const m = maskCode(SRC);
  assert.equal(m.length, SRC.length);
  assert.ok(!m.includes("ghost"));
  assert.ok(!m.includes("hidden"));
  assert.ok(!m.includes("fake"));
  assert.ok(m.includes("Helper"));
});

test("analyze finds file-scope functions, prototypes, structs, constants, variables", () => {
  const { globals } = analyze(SRC);
  assert.equal(globals.get("Helper").line, 9);
  assert.equal(globals.get("Helper").kind, "function");
  assert.equal(globals.get("main").hasBody, true);
  assert.equal(globals.get("Pair").kind, "struct");
  assert.equal(globals.get("GLOBAL_A").kind, "variable");
  assert.equal(globals.get("MAX_N").kind, "constant");
  assert.equal(globals.get("OTHER").line, 5);
  assert.ok(!globals.has("ghost"));
  assert.ok(!globals.has("hidden"));
  assert.ok(!globals.has("fake"));
  assert.ok(!globals.has("local"));
  assert.ok(!globals.has("inner"));
});

test("a function body wins over its earlier prototype", () => {
  const { globals } = analyze(SRC);
  assert.equal(globals.get("Proto").hasBody, true);
  assert.equal(globals.get("Proto").line, 14);
});

test("resolveLocal finds locals and params in the enclosing function only", () => {
  const a = analyze(SRC);
  assert.equal(resolveLocal(a, 11, "local"), 11);
  assert.equal(resolveLocal(a, 9, "n"), 9);
  assert.equal(resolveLocal(a, 22, "count"), 21);
  assert.equal(resolveLocal(a, 22, "local"), null);
});

test("wordAt expands to the identifier under the offset", () => {
  assert.equal(wordAt("x = GN_Walk(a);", 6), "GN_Walk");
  assert.equal(wordAt("x = GN_Walk(a);", 4), "GN_Walk");
  assert.equal(wordAt("x = 12;", 4), "");
  assert.equal(wordAt("a + b", 2), "");
});
