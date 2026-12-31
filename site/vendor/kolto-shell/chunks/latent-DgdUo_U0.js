import { E as L, d as B, n as C, s as P, g as W, e as O, c as q } from "./shell-DZI94hoE.js";
import { n as D, s as H } from "./rng-JhUDgJxK.js";
const X = ["energy", "tension", "focus", "curiosity"], F = [0.15, 0.2, 0.5, 0.2], G = [1.5, 1, 4, 6], J = [45, 30, 90, 120], _ = 0.06, K = 0.25, Q = 16, j = 12 * Math.PI / 180;
function N(n) {
  return Object.freeze({ value: F[n], fast: F[n], slow: F[n], band: 0 });
}
const st = Object.freeze({
  t: 0,
  energy: N(0),
  tension: N(1),
  focus: N(2),
  curiosity: N(3),
  presence: 1
}), I = [
  [[0.3, 1, 0], [0.15, 2, 0], [0.2, 5, 0], [0.2, 8, 0], [0.1, 7, 0], [0.05, 12, 0]],
  [[0.3, 3, 0], [0.15, 2, 0], [0.2, 9, 0], [0.15, 6, 5], [0.2, 4, 1]],
  [[0.35, 11, 0], [0.2, -1, 0], [0.15, 16, 0], [0.15, 4, 0], [0.15, -12, 0]],
  [[0.25, 13, 0], [0.2, 14, 0], [0.25, 15, 0], [0.15, 10, 0], [0.15, 4, 1]]
], R = [
  [[0.45, 8, 0], [0.3, 5, 0], [0.15, 12, 0], [0.1, 7, 0]],
  [[0.5, 9, 0], [0.3, 6, 5], [0.2, 8, 0]],
  [[0.45, 11, 0], [0.25, -8, 0], [0.15, 16, 0], [0.15, -12, 0]],
  [[0.35, 13, 0], [0.25, 14, 0], [0.4, 10, 0]]
];
function V(n, e = {}) {
  const r = () => n ? n() : 0.5, o = n !== null && e.jitter !== !1, p = n !== null && e.rotate !== !1, i = n !== null && e.drift !== !1, a = (c) => c.map((u) => {
    const s = new Float64Array(u.length);
    let d = 0;
    for (let t = 0; t < u.length; t++) {
      const l = r();
      s[t] = o ? u[t][0] * (1 + 0.15 * (2 * l - 1)) : u[t][0], d += s[t];
    }
    for (let t = 0; t < u.length; t++) s[t] /= d;
    return s;
  }), k = a(I), g = a(R), v = (2 * r() - 1) * j, S = (2 * r() - 1) * j, f = new Float64Array(4), w = new Float64Array(4);
  for (let c = 0; c < 4; c++) {
    const u = r(), s = r();
    f[c] = G[c] * (o ? 0.85 + 0.3 * u : 1), w[c] = J[c] * (o ? 0.85 + 0.3 * s : 1);
  }
  const m = new Float64Array(4);
  for (let c = 0; c < 4; c++) {
    const u = n ? D(n) : 0;
    m[c] = i ? _ * u : 0;
  }
  const h = p ? v : 0, A = p ? S : 0;
  return {
    fine: k,
    coarse: g,
    rot: [Math.cos(h), Math.sin(h), Math.cos(A), Math.sin(A)],
    tauFast: f,
    tauSlow: w,
    d0: m,
    sd: i ? _ : 0
  };
}
function U(n, e) {
  return n === 0 ? e >= 0.4 ? 1 : 0 : n === 1 ? e >= 0.7 ? 2 : e <= 0.3 ? 0 : 1 : e <= 0.6 ? 1 : 2;
}
function Y(n, e = 0) {
  const r = new Uint8Array(4);
  for (let o = 0; o < 4; o++) r[o] = U(0, F[o]);
  return {
    t: e,
    fast: Float64Array.from(F),
    slow: Float64Array.from(F),
    value: Float64Array.from(F),
    d: Float64Array.from(n.d0),
    band: r,
    bandAt: new Float64Array(4).fill(-1 / 0)
  };
}
const b = new Float64Array(4);
function Z(n, e, r, o, p, i, a, k, g) {
  const v = p ? I : R, S = p ? e.fine : e.coarse;
  for (let t = 0; t < 4; t++) {
    const l = v[t], M = S[t];
    let x = 0;
    for (let y = 0; y < l.length; y++) {
      const E = l[y][1], z = l[y][2];
      x += M[y] * (z > 0 ? (1 - r[E]) * r[z] : E > 0 ? r[E] : 1 - r[-E]);
    }
    const T = o * x + (1 - o) * F[t];
    n.fast[t] = O(n.fast[t], T, i, e.tauFast[t]), n.slow[t] = O(n.slow[t], T, i, e.tauSlow[t]), b[t] = 0.55 * n.slow[t] + 0.45 * n.fast[t] - 0.5;
  }
  if (k && e.sd > 0 && i > 0) {
    const t = Math.exp(-0.006666666666666667 * i), l = e.sd * Math.sqrt(1 - t * t);
    for (let M = 0; M < 4; M++) n.d[M] = n.d[M] * t + l * D(k);
  }
  const [f, w, m, h] = e.rot, A = f * b[0] - w * b[1], c = w * b[0] + f * b[1], u = m * b[2] - h * b[3], s = h * b[2] + m * b[3], d = K * i;
  for (let t = 0; t < 4; t++) {
    const x = q((t === 0 ? A : t === 1 ? c : t === 2 ? u : s) + 0.5 + n.d[t]) - n.value[t];
    n.value[t] += x > d ? d : x < -d ? -d : x;
    const T = n.band[t], y = U(T, n.value[t]);
    y !== T && a - n.bandAt[t] >= Q && (n.band[t] = y, n.bandAt[t] = a, g?.(t, y, T));
  }
  n.t = a;
}
function $(n, e) {
  e[1] = n.pointer.speed, e[2] = n.pointer.accel, e[3] = n.pointer.jerk, e[4] = n.pointer.straightness, e[5] = n.clicks.fast, e[6] = n.clicks.regularity, e[7] = n.keys.rate, e[8] = n.scroll.speed, e[9] = n.scroll.reversals, e[10] = n.scroll.newDepth, e[11] = C(n.dwell.section, 40), e[12] = n.route.rate, e[13] = n.route.newRoutes, e[14] = n.route.entropy, e[15] = n.pointer.hover, e[16] = n.reading;
}
function tt(n, e) {
  const r = V(e), o = Y(r), p = new Float64Array(17), i = (s) => ({
    value: o.value[s],
    fast: o.fast[s],
    slow: o.slow[s],
    band: o.band[s]
  }), a = {
    t: 0,
    energy: i(0),
    tension: i(1),
    focus: i(2),
    curiosity: i(3),
    presence: 1
  }, k = [a.energy, a.tension, a.focus, a.curiosity], g = new L(), v = new L(), S = new L(), f = new L(), w = new Int8Array(4).fill(-1);
  let m = [], h = NaN, A = 0;
  const c = (s, d, t) => {
    w[s] = t;
  };
  function u(s) {
    $(s, p);
    const d = Number.isNaN(h) ? 0 : Math.max(0, s.t - h);
    h = s.t, Z(o, r, p, s.presence.p, s.pointer.fine, d, s.t, e, c), a.t = s.t, a.presence = s.presence.p;
    for (let t = 0; t < 4; t++) {
      const l = k[t];
      l.value = o.value[t], l.fast = o.fast[t], l.slow = o.slow[t], l.band = o.band[t];
    }
    for (let t = 0; t < 4; t++) {
      if (w[t] < 0) continue;
      const l = w[t];
      w[t] = -1, f.emit(X[t], o.band[t], l);
    }
    g.emit(a), A % 4 === 0 && v.emit(a), A % 20 === 0 && S.emit(a), A++;
  }
  return {
    get: () => a,
    subscribe(s, d) {
      const t = d?.hz ?? 5;
      return (t === 20 ? g : t === 1 ? S : v).on(s);
    },
    onBand: (s) => f.on(s),
    start() {
      m.length > 0 || (m = [
        n.subscribe(u),
        n.on("visibility", (s) => {
          s.visible || (a.presence = 0);
        })
      ]);
    },
    dispose() {
      for (const s of m) s();
      m = [], g.clear(), v.clear(), S.clear(), f.clear(), B("latent");
    },
    running: () => m.length > 0
  };
}
const ot = (n) => P("latent", () => tt(W(), H(n, "latent")));
export {
  X as DIMS,
  st as NEUTRAL_LATENT,
  F as REST,
  tt as createLatent,
  $ as frameFeatures,
  ot as getLatent,
  Y as latentCore,
  V as latentParams,
  U as schmitt,
  Z as stepLatent
};
