import { s as A } from "./binding-dSBoArXh.js";
const H = ["drone", "pad", "bass", "kick", "arp", "hats", "ticks", "pulse", "glint", "melody"], T = ["arp", "ticks", "pulse", "glint"], C = (...d) => {
  let t = 28841;
  for (const o of d) t = A((t ^ o) >>> 0);
  return t;
}, M = (...d) => C(...d) / 4294967296, R = (d) => d - Math.floor(d), D = (d, t, o) => (o % t + t) % t * d % t < d, q = [0, 0, Math.SQRT2 - 1, 0, 0.6180339887, Math.sqrt(3) - 1, Math.sqrt(17) - 4, Math.sqrt(19) - 4, Math.sqrt(23) - 4], P = [
  [0, 0, 0, 0, 0],
  [0, 0, 0, 0, 0],
  [32, 4, 10, 2, 5],
  [16, 2, 4, 0, 0],
  [13, 5, 9, 3, 7],
  [12, 3, 8, 4, 9],
  [7, 1, 3, 2, 6],
  [10, 2, 5, 3, 8],
  [11, 1, 3, 3, 9]
], Q = 0.8 * Math.pow(10, -9 / 20);
function W(d, t, o, i) {
  const c = 2 * o - 2 || 1, a = t % c;
  return d === 0 ? t % o : d === 1 ? o - 1 - t % o : d === 2 ? a < o ? a : c - a : Math.floor(o * R(t * q[4] + i * q[2]));
}
class z {
  constructor(t, o = !1) {
    this.seed = t, this.lite = o;
  }
  seed;
  lite;
  bars = [0];
  last;
  section(t) {
    const o = this.bars;
    for (; o[o.length - 1] <= t; ) o.push(o[o.length - 1] + 12 + Math.floor(29 * M(this.seed, 1, o.length - 1)));
    let i = 0;
    for (; o[i + 1] <= t; ) i++;
    return this.last?.i === i && this.last.n0 === o[i] ? this.last : this.last = this.recipe(i, o[i], o[i + 1] - o[i], M(this.seed, 2, i));
  }
  recipe(t, o, i, c, a) {
    const s = this.seed, u = this.lite ? 3 : 4, p = this.lite ? 6 : 9, w = H.slice(2).sort((e, y) => M(s, 4, t, H.indexOf(e)) - M(s, 4, t, H.indexOf(y))), b = a ? a.filter((e) => e !== "drone" && e !== "pad") : [], O = [...b, ...w.filter((e) => !b.includes(e))], n = Math.min(p, Math.max(u, a ? b.length + 2 : Math.round(u + (p - u) * (0.6 * c + 0.4 * M(s, 3, t))))), x = ["drone", "pad", ...O.slice(0, n - 2)];
    x.some((e) => T.includes(e)) || (x[n < p ? n : n - 1] = w.find((e) => T.includes(e)));
    const r = [], g = [], m = [];
    return P.forEach(([, e, y], f) => {
      const E = Math.round((y - e) * (0.5 * c + 0.5 * M(s, 5, t, f))), h = e + (this.lite ? Math.round(E * 0.6) : E);
      r[f] = f === 3 ? h > 3 ? 4 : 2 : h, g[f] = f === 4 && M(s, 6, t) < 0.25 ? 0.75 : f === 5 && !this.lite && M(s, 7, t) < 0.1 + 0.3 * c ? 2 : 1, m[f] = f === 3 ? 0 : 4e-3 * (2 * M(s, 8, t, f) - 1);
    }), { i: t, n0: o, len: i, e: c, set: x, k: r, r: g, push: m };
  }
  pat(t, o, i) {
    const c = this.seed, a = o.i, [s, , , u, p] = P[t], w = o.k[t], b = t === 3 ? 0 : M(c, 9, a, t), O = t < 4 ? Math.floor(o.n0 * 16 / s) : Math.floor(Math.ceil(16 * o.n0 * o.r[t]) / s), n = new Uint8Array(s);
    let x = 0, r = 0, g = 0, m = 0, e = 0;
    const y = (h) => +D(w, s, h + r), f = () => {
      r = Math.floor(s * R(x * q[t] + b));
      for (let h = 0; h < s; h++) n[h] = y(h);
      g = n.indexOf(1);
    }, E = (h) => u + Math.floor((p - u + 1) * M(c, 10, a, t, h));
    if (f(), p)
      for (let h = O + E(O); h <= i; h += E(h)) {
        const I = M(c, 11, a, t, h), N = M(c, 12, a, t, h), v = [];
        n.forEach((l, S) => l === 1 && v.push(S));
        const k = v[Math.floor(N * v.length)];
        if (I < 0.25) {
          const l = R(N * v.length) < 0.5 ? 1 : s - 1, S = n[(k + l) % s] ? n[(k + s - l) % s] ? -1 : (k + s - l) % s : (k + l) % s;
          S >= 0 && (n[k] = 0, n[S] = 1, g === k && (g = S));
        } else if (I < 0.5) {
          const l = Math.floor(N * s);
          n[l] !== 1 && (n[l] = n[l] ? 0 : 2);
        } else if (I < 0.75)
          g = k;
        else {
          const l = r;
          r = Math.floor(s * R(++x * q[t] + b));
          const S = ((r - l) % s + s) % s, j = n.slice();
          for (let G = 0; G < s; G++) n[G] = j[(G + S) % s];
          g = (g - S + s) % s;
        }
        e = 0;
        for (let l = 0; l < s; l++) e += +(+(n[l] > 0) !== y(l));
        e > 3 && (x++, f(), e = 0), m++;
      }
    return { o: n, a: g, m, j: x, h: e };
  }
  bar(t, o, i, c = this.section(t)) {
    const a = {};
    for (const s of c.set) {
      const u = H.indexOf(s), p = P[u]?.[0];
      if (!p) continue;
      const w = a[s] = [], b = c.r[u], O = u < 4;
      let n, x = -1;
      for (let r = O ? 0 : Math.ceil(o * b), g = O ? i : Math.ceil((o + i) * b); r < g; r++) {
        const m = Math.floor(O ? t * 16 / p : r / p), e = O ? t % (p / 16) * 16 + r : r - m * p;
        m !== x && (n = this.pat(u, c, x = m));
        const y = n.o[e];
        if (!y) continue;
        const f = y === 1 && (u === 5 ? r % 7 === n.a % 7 : e === n.a);
        w.push({
          s: O ? r : r / b - o,
          g: y === 2 ? Q : f ? 1 : 0.8,
          f: y === 2 ? 2 : f ? 1 : 0,
          c: m,
          q: e,
          o: u === 4 ? Math.floor(4 * R(m * q[4] + M(this.seed, 13, c.i))) : 0
        });
      }
    }
    return { n: t, sec: c, on: c.set, hits: a };
  }
}
export {
  H as IDS,
  T as LONG,
  z as Layers,
  P as SPEC,
  q as W,
  W as arpIdx,
  C as h32,
  M as u
};
