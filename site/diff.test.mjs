import test from "node:test";
import assert from "node:assert/strict";
import { diffLines, diffStats, foldRows, pairRows } from "./diff.js";

function apply(a, b, ops) {
  const out = [];
  for (const [t, i, j] of ops) {
    if (t === "eq") {
      assert.equal(a[i], b[j]);
      out.push(a[i]);
    } else if (t === "add") out.push(b[j]);
  }
  return out;
}

function lcs(a, b) {
  const dp = Array.from({ length: a.length + 1 }, () => new Array(b.length + 1).fill(0));
  for (let i = 1; i <= a.length; i++)
    for (let j = 1; j <= b.length; j++)
      dp[i][j] = a[i - 1] === b[j - 1] ? dp[i - 1][j - 1] + 1 : Math.max(dp[i - 1][j], dp[i][j - 1]);
  return dp[a.length][b.length];
}

test("identical inputs produce only eq ops", () => {
  const a = ["a", "b", "c"];
  const { ops } = diffLines(a, [...a]);
  assert.deepEqual(diffStats(ops), { added: 0, removed: 0 });
});

test("empty sides", () => {
  assert.deepEqual(diffStats(diffLines([], ["x", "y"]).ops), { added: 2, removed: 0 });
  assert.deepEqual(diffStats(diffLines(["x"], []).ops), { added: 0, removed: 1 });
});

test("random diffs rebuild b from a and are minimal", () => {
  let seed = 7;
  const rnd = (n) => {
    seed = (seed * 1103515245 + 12345) & 0x7fffffff;
    return seed % n;
  };
  for (let t = 0; t < 300; t++) {
    const a = Array.from({ length: rnd(14) }, () => String(rnd(4)));
    const b = Array.from({ length: rnd(14) }, () => String(rnd(4)));
    const { ops, approximate } = diffLines(a, b);
    assert.equal(approximate, false);
    assert.deepEqual(apply(a, b, ops), b);
    const { added, removed } = diffStats(ops);
    const common = lcs(a, b);
    assert.equal(removed, a.length - common);
    assert.equal(added, b.length - common);
  }
});

test("a change larger than maxD falls back to a single replace", () => {
  const a = Array.from({ length: 50 }, (_, i) => `a${i}`);
  const b = Array.from({ length: 50 }, (_, i) => `b${i}`);
  const r = diffLines(a, b, 10);
  assert.equal(r.approximate, true);
  assert.deepEqual(diffStats(r.ops), { added: 50, removed: 50 });
});

test("pairRows aligns removed and added lines and foldRows keeps context", () => {
  const a = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12"];
  const b = [...a];
  b[5] = "six";
  const { ops } = diffLines(a, b);
  const rows = pairRows(ops);
  assert.equal(rows.filter((r) => r.kind === "chg").length, 1);
  assert.deepEqual(rows.find((r) => r.kind === "chg"), { kind: "chg", a: 5, b: 5 });
  const segs = foldRows(rows, 2);
  assert.equal(segs.filter((s) => s.folded).length, 2);
  assert.equal(segs.filter((s) => !s.folded).reduce((n, s) => n + s.rows.length, 0), 5);
});
