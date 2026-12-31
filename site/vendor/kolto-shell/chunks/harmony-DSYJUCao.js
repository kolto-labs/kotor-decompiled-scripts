import { pickw as F, u32 as $ } from "./form-CVIPKVGW.js";
const j = [
  [0.05, 0.1, 0.15, 0.25, 0.15, 0, 0.3],
  [0.2, 0, 0.15, 0.2, 0.25, 0, 0.2],
  [0.15, 0.1, 0, 0.3, 0.1, 0, 0.35],
  [0.35, 0.1, 0.1, 0, 0.15, 0, 0.3],
  [0.3, 0.1, 0.2, 0.15, 0, 0, 0.25],
  [0.5, 0, 0, 0, 0, 0, 0.5],
  [0.4, 0.05, 0.15, 0.25, 0.15, 0, 0]
], A = (r) => (r % 12 + 12) % 12, C = (r, e) => r[(e % 7 + 7) % 7] + 12 * Math.floor(e / 7), R = (r, e) => [C(r, e), C(r, e + 2), C(r, e + 4)], P = (r) => r[1] - r[0] === 3 && r[2] - r[0] === 6, x = (r, e) => r.reduce((S, a) => S + Math.min(...e.map((M) => Math.min(A(a - M), 12 - A(a - M)))), 0);
function tt(r, e) {
  const S = r.length >= 3 ? r : [57, 60, 64];
  let a = [], M = 1e9;
  for (let l = 0; l < 3; l++) {
    const k = 50 + A(55 + e[l] - 50), L = A(e[(l + 1) % 3] - e[l]), E = A(e[(l + 2) % 3] - e[l]);
    for (const h of [[k, k + Math.min(L, E), k + Math.max(L, E)], [k, k + Math.max(L, E), k + Math.min(L, E) + 12]]) {
      const B = h.reduce((v, d, o) => v + Math.abs(d - S[o]), 0);
      B < M && (M = B, a = h);
    }
  }
  return a;
}
function st(r, e, S) {
  const a = [], M = [], l = [];
  let k = 0, L = [];
  const E = (h, B, v) => {
    const d = S.at(h, B, v.state).s, o = d.recipe, m = e.states[v.state] ?? e.states[e.initial], i = e.scales[m.mode], c = d.centre, p = v.grav ?? [], H = d.n0 + d.bars - h, w = (t, n = 0) => $(r, 5, h, t, n), G = [6, 8, 10, 12].filter((t) => t <= H && (H - t === 0 || H - t >= 6)), I = G.length ? G[F(G.map((t) => [[0.5, 1, 1.5, 2], [1, 1.5, 1, 0.6], [2, 1.5, 0.7, 0.3]][o.hr][(t - 6) / 2]), w(0))] : H, J = [];
    for (let t = 0; t < I; t += I - t >= 2 && w(1, t) < [0.75, 0.45, 0.15][o.hr] ? 2 : 1) J.push(t);
    const O = J.length, Z = (t) => {
      const n = (e.chords ?? j)[t].slice(), s = m.row;
      return s && t === s[0] && (n[s[1]] = s[2]), n;
    }, U = (t) => A(c) * 8 + t, V = (t) => {
      const n = M.slice(-36).concat(t.map(U));
      for (let s = Math.max(3, n.length - t.length); s < n.length; s++)
        for (let u = Math.max(3, s - 32); u < s; u++) if (n[u] === n[s] && n[u - 1] === n[s - 1] && n[u - 2] === n[s - 2] && n[u - 3] === n[s - 3]) return !0;
      return !1;
    }, T = (t) => !P(R(i, t)), K = (t) => {
      const n = l[l.length - 1] ?? 0;
      if (!T(t) || t === n) return 0;
      let s = 0;
      for (const u of l.slice(-4)) u === t && s++;
      return Z(n)[t] * (p.includes(t + 1) ? 2.5 : 1) * 0.6 ** s * (t === l[l.length - 2] ? 0.5 : 1) * Math.exp(-0.25 * x(R(i, n), R(i, t)));
    }, W = [], z = (t) => {
      W.push(t), l.push(t), M.push(U(t)), l.length > 8 && l.shift(), M.length > 40 && M.shift();
    }, X = h === d.n0 && d.from !== c;
    let D = v.noCad ? 3 : F([0.35, 0.2, 0.2, 0.25], w(2));
    for (let t = 0; t < O - (O > 1 ? 2 : 0); t++) {
      if (!t && X) {
        const s = i.map((g) => A(g + d.from)), u = (g) => {
          const q = R(i, g).filter((b) => s.includes(A(b + c))).length;
          return T(g) && g && q > 1 ? q + w(3, g) * 0.5 : 0;
        }, f = [1, 2, 3, 4, 5, 6].reduce((g, q) => u(q) > u(g) ? q : g);
        if (u(f) > 0) {
          z(f);
          continue;
        }
      }
      let n = [0, 1, 2, 3, 4, 5, 6].map((s) => V([s]) || D === 1 && s === 3 && t === O - 3 ? 0 : K(s));
      n.some((s) => s > 0) || (k++, n = [0, 1, 2, 3, 4, 5, 6].map(K)), z(F(n, w(4, t)));
    }
    if (O > 1) {
      const t = [3, 4, 6].filter((f) => !(m.penult ?? [0, 1, 2, 5]).includes(f)), n = [[t, [0]], [[3], [0]], [t, [2, 5]], [[0, 1, 2, 3, 4, 5, 6], [4, 6]]];
      let s = [];
      for (let f = 0; f < 8 && !s.length; f++) {
        const g = (D + f) % 4, q = l[l.length - 1];
        for (const b of n[g][0]) for (const y of n[g][1]) T(b) && T(y) && b !== y && b !== q && (f > 3 || !V([b, y])) && s.push([b, y, Math.max(K(b), 0.05)]);
        s.length && (D = g), f === 3 && !s.length && k++;
      }
      const u = s[F(s.map((f) => f[2]), w(5))];
      z(u[0]), z(u[1]);
    }
    const N = [], Y = [];
    W.forEach((t, n) => {
      const s = n === O - 1 && !t, u = w(6, n), f = s || u >= [0.1, 0.35, 0.12][o.colour] ? 0 : w(7, n) < 0.5 ? 1 : 2, g = w(8, n), q = !f && g < (t ? [0, 0, 0.2][o.colour] : [0.3, 0.15, 0.5][o.colour]), b = !!m.seventh && !f && w(9, n) < [0.4, 0.2, 0.6][o.colour], y = R(i, t), Q = f === 1 ? [y[0], C(i, t + 1), y[2]] : f === 2 ? [y[0], C(i, t + 3), y[2]] : y;
      q && Q.push(C(i, t + 8)), b && Q.push(C(i, t + 6)), N.push({ deg: t, pcs: Q.map((_) => _ + c), kind: f, add9: q, sev: b }), Y.push(L = tt(L, N[n].pcs));
    }), a.push({ n0: h, len: I, si: d.i, sec: d, state: v.state, cad: D, centre: c, pivot: X, at: J, chords: N, voicings: Y }), a.length > 8 && a.shift();
  };
  return {
    get relax() {
      return k;
    },
    at(h, B, v) {
      const d = S.at(h, B, v.state).s;
      for (let o = a[a.length - 1]; o; o = a[a.length - 1]) {
        const m = S.sections[o.si], i = Math.max(0, Math.min(m === o.sec ? m.n0 + m.bars : o.n0, o.state === v.state ? 1e9 : h) - o.n0);
        if (o.len <= i) break;
        let c = o.at.length;
        for (; c && o.at[c - 1] >= i; c--)
          M.pop(), l.pop();
        if (c) {
          o.len = i, L = o.voicings[c - 1];
          break;
        }
        a.pop();
        const p = a[a.length - 1];
        L = p ? p.voicings[p.at.filter((H) => H < p.len).length - 1] : [];
      }
      for (; ; ) {
        const o = a.find((c) => h >= c.n0 && h < c.n0 + c.len && c.sec === d);
        if (o) {
          const c = h - o.n0;
          let p = o.at.length - 1;
          for (; o.at[p] > c; ) p--;
          return { chord: o.chords[p], voicing: o.voicings[p], change: o.at[p] === c, final: p === o.at.length - 1, p: o, k: c, slot: p };
        }
        const m = a[a.length - 1];
        let i = m ? m.n0 + m.len : h;
        i > h && (i = h), E(i, B - (h - i) * S.barSec, v);
      }
    }
  };
}
export {
  st as createHarmony,
  tt as lead
};
