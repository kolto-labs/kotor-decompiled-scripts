import { s as Z } from "./binding-dSBoArXh.js";
const $ = ["drone", "pad", "bass", "kick", "arp", "hats", "ticks", "pulse", "glint", "melody"], J = (...c) => {
  let i = 0;
  for (const e of c) i = Z((i ^ e) >>> 0);
  return i;
}, b = (...c) => J(...c) / 4294967296, Q = (c, i) => {
  let e = 0;
  for (const h of c) e += h;
  i *= e;
  for (let h = 0; h < c.length; h++) if ((i -= c[h]) < 0) return h;
  return c.length - 1;
}, C = [12, 16, 20, 24, 28, 32, 40], j = 0.6180339887, H = (c, i = 0, e = 1) => c < i ? i : c > e ? e : c, G = ["layers", "sub", "hr", "phrase", "plen", "reg", "pal", "dens", "colour"];
function nt(c, i = {}) {
  const e = [], h = [], I = [], k = i.visit ?? 0, K = k > 0 ? k * j % 1 * 3e3 : 0, U = Math.floor(8 * (k * (Math.SQRT2 - 1) % 1));
  let S = i.barSec ?? 240 / 116, d = -1, Y = 0, y = NaN, m = 0, E = 0, v = 0, P = "plan", q = 0;
  const R = (n) => {
    let t = 0;
    return [480, 1200, 3e3].forEach((p, o) => {
      const l = (n + K) / p, g = Math.floor(l), r = l - g;
      t += [0.5, 0.3, 0.2][o] * (b(c, 9, o, g) + (b(c, 9, o, g + 1) - b(c, 9, o, g)) * r * r * (3 - 2 * r));
    }), t;
  }, V = (n, t, p) => {
    const o = e.length, l = e[o - 1];
    I[o] = [m, E, v];
    const g = R(t), r = k < 1 && t < 180, a = r ? 0 : H(0.5 + 1.6 * (g - 0.5)), u = (s, M) => b(c, 1, o, s, M), w = C[Q(C.map((s, M) => 1 + 0.8 * (1 - 2 * a) * (M - 3) / 3), u(0, 0))], L = i.lite ? 3 : 4, z = i.lite ? 6 : 8;
    let N, T = 0;
    for (let s = 0; s < 64 && !N; s++) {
      const M = r ? L : Math.round(H(L + a * (z - L) + (u(1, s) - 0.5) * 2.2, L, z)), D = [2, 3, 4, 5, 6, 7, 8, 9].map((f) => [f, u(10 + f, s) - (f === 3 ? 0.3 * (1 - a) : 0) + (f === 9 ? 0.2 : 0)]);
      D.sort((f, O) => O[1] - f[1]);
      let B = 3;
      for (let f = 0; f < M - 2; f++) B |= 1 << D[f][0];
      const F = {
        layers: B,
        sub: Math.floor(u(2, s) * 4),
        hr: Q([2 - a, 1, 1 + a], u(3, s)),
        phrase: Math.floor(u(4, s) * 4),
        plen: 3 + Math.floor(u(5, s) * 4),
        reg: Q([1.6 - a, 1, 0.6 + a], u(6, s)),
        pal: (Math.floor(u(7, s) * 8) + U) % 8,
        dens: Math.round(H((a - 0.5) * 2 + u(8, s) - 0.5, -1, 1)),
        colour: Math.floor(u(9, s) * 3)
      };
      T = J(...G.map((f) => F[f])), (l ? G.filter((f) => F[f] !== l.recipe[f]).length : 9) >= 2 && !h.some(([f, O]) => f === T && t - O < 1200) ? N = F : s === 63 && (q++, N = F);
    }
    for (; h.length && t - h[0][1] >= 1200; ) h.shift();
    h.push([T, t]);
    const x = l ? l.centre : 0;
    l && x && (v += t - l.t0);
    const _ = i.centres?.[p] ?? [0], X = w * S;
    let A = x;
    if (x)
      (!_.includes(x) || t - m >= E || t - m + X > 720) && (A = 0, m = t);
    else if (!r && _.length > 1 && t - m >= 360 && b(c, 2, o) < 0.5) {
      const s = 360 + 240 * b(c, 3, o);
      if (t - m >= 1.5 * s && v + s + 100 <= 0.4 * (t + s + 100)) {
        const M = _.filter((D) => D);
        A = M[Math.floor(b(c, 4, o) * M.length)], m = t, E = s;
      }
    }
    e.push({ i: o, n0: n, bars: w, t0: t, recipe: N, hash: T, centre: A, from: x, arc: g, cause: P, settle: r }), P = "plan";
  }, W = (n) => {
    for (let t = e.length - 1; t > 0; t--) if (e[t].n0 <= n) return e[t];
    return e[0];
  };
  return {
    sections: e,
    get relax() {
      return q;
    },
    get barSec() {
      return S;
    },
    arc: R,
    has: (n, t) => !!(n.recipe.layers & 1 << $.indexOf(t)),
    force(n, t) {
      for (let p = e.length - 1; p >= 0; p--) {
        const o = e[p];
        if (!(o.n0 >= n)) {
          if (n < o.n0 + o.bars && (t !== "nudge" || n - o.n0 >= 8)) {
            const l = e.length - p - 1;
            l && ([m, E, v] = I[p + 1]), h.length = Math.max(0, h.length - l), e.length = I.length = p + 1, o.bars = n - o.n0, P = t;
          }
          return;
        }
      }
    },
    at(n, t, p = "") {
      y !== y && (y = t);
      const o = t - y;
      n > d && d >= 0 && (S = H((o - Y) / (n - d), 1.5, 3)), n > d && (d = n, Y = o);
      for (let r = e[e.length - 1]; !r || n >= r.n0 + r.bars; r = e[e.length - 1]) {
        const a = r ? r.n0 + r.bars : n;
        V(a, o - (n - a) * S, p);
      }
      const l = W(n);
      let g = l.centre;
      for (let r = l.i; r >= 0 && e[r].n0 > n - 16; r--) {
        const a = e[r];
        if (a.from !== a.centre) {
          g = a.from + (a.centre - a.from) * (n - a.n0) / 16;
          break;
        }
      }
      return { s: l, k: n - l.n0, arc: R(o), centre: l.centre, drone: g };
    }
  };
}
export {
  $ as DEPTH_LAYERS,
  nt as createForm,
  J as h32,
  Q as pickw,
  b as u32
};
