// Line diff (Myers O(ND)) plus side-by-side row pairing and context folding.
// Pure functions, no DOM.

// Returns ops as [type, aIdx, bIdx] with type "eq" | "del" | "add".
// del has bIdx -1, add has aIdx -1. `approximate` is true when the change was
// too large to diff exactly and the middle was reported as one replace.
export function diffLines(a, b, maxD = 2000) {
  const n = a.length;
  const m = b.length;
  let s = 0;
  while (s < n && s < m && a[s] === b[s]) s++;
  let ea = n;
  let eb = m;
  while (ea > s && eb > s && a[ea - 1] === b[eb - 1]) {
    ea--;
    eb--;
  }

  const ops = [];
  for (let i = 0; i < s; i++) ops.push(["eq", i, i]);

  const A = a.slice(s, ea);
  const B = b.slice(s, eb);
  let approximate = false;
  const mid = myers(A, B, maxD);
  if (mid === null) {
    approximate = true;
    for (let i = 0; i < A.length; i++) ops.push(["del", s + i, -1]);
    for (let j = 0; j < B.length; j++) ops.push(["add", -1, s + j]);
  } else {
    for (const [t, i, j] of mid) ops.push([t, i < 0 ? -1 : s + i, j < 0 ? -1 : s + j]);
  }

  for (let k = 0; k < n - ea; k++) ops.push(["eq", ea + k, eb + k]);
  return { ops, approximate };
}

function myers(A, B, maxD) {
  const N = A.length;
  const M = B.length;
  if (N === 0) return B.map((_, j) => ["add", -1, j]);
  if (M === 0) return A.map((_, i) => ["del", i, -1]);

  const max = Math.min(N + M, maxD);
  const off = max + 1;
  const V = new Int32Array(2 * max + 3);
  const trace = [];
  let found = -1;

  for (let d = 0; d <= max && found < 0; d++) {
    for (let k = -d; k <= d; k += 2) {
      let x;
      if (k === -d || (k !== d && V[off + k - 1] < V[off + k + 1])) x = V[off + k + 1];
      else x = V[off + k - 1] + 1;
      let y = x - k;
      while (x < N && y < M && A[x] === B[y]) {
        x++;
        y++;
      }
      V[off + k] = x;
      if (x >= N && y >= M) found = d;
    }
    trace.push(V.slice(off - d, off + d + 1));
  }
  if (found < 0) return null;

  const out = [];
  let x = N;
  let y = M;
  for (let d = found; d > 0; d--) {
    const prev = trace[d - 1];
    const at = (j) => prev[j + (d - 1)];
    const k = x - y;
    const prevK = k === -d || (k !== d && at(k - 1) < at(k + 1)) ? k + 1 : k - 1;
    const prevX = at(prevK);
    const prevY = prevX - prevK;
    while (x > prevX && y > prevY) {
      out.push(["eq", x - 1, y - 1]);
      x--;
      y--;
    }
    if (x === prevX) {
      out.push(["add", -1, y - 1]);
      y--;
    } else {
      out.push(["del", x - 1, -1]);
      x--;
    }
  }
  while (x > 0 && y > 0) {
    out.push(["eq", x - 1, y - 1]);
    x--;
    y--;
  }
  return out.reverse();
}

// Turns ops into display rows: equal lines, and change rows that pair the
// i-th removed line of a block with the i-th added line.
export function pairRows(ops) {
  const rows = [];
  let dels = [];
  let adds = [];
  const flush = () => {
    const len = Math.max(dels.length, adds.length);
    for (let i = 0; i < len; i++) {
      rows.push({ kind: "chg", a: i < dels.length ? dels[i] : -1, b: i < adds.length ? adds[i] : -1 });
    }
    dels = [];
    adds = [];
  };
  for (const [t, i, j] of ops) {
    if (t === "eq") {
      flush();
      rows.push({ kind: "eq", a: i, b: j });
    } else if (t === "del") dels.push(i);
    else adds.push(j);
  }
  flush();
  return rows;
}

export function diffStats(ops) {
  let added = 0;
  let removed = 0;
  for (const [t] of ops) {
    if (t === "add") added++;
    else if (t === "del") removed++;
  }
  return { added, removed };
}

// Groups rows into visible runs and folded runs of unchanged lines, keeping
// `context` lines around each change.
export function foldRows(rows, context = 3) {
  const keep = new Uint8Array(rows.length);
  for (let i = 0; i < rows.length; i++) {
    if (rows[i].kind !== "chg") continue;
    const lo = Math.max(0, i - context);
    const hi = Math.min(rows.length - 1, i + context);
    for (let j = lo; j <= hi; j++) keep[j] = 1;
  }
  const segs = [];
  let i = 0;
  while (i < rows.length) {
    let j = i;
    while (j < rows.length && keep[j] === keep[i]) j++;
    segs.push({ folded: !keep[i], rows: rows.slice(i, j) });
    i = j;
  }
  return segs;
}
