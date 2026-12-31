import { s as St, g as Vt, E as Lt, d as Nt, a as Ut } from "./shell-DZI94hoE.js";
import { p as Xt, r as _t, s as Ft, e as qt } from "./rng-JhUDgJxK.js";
import { getLatent as Gt } from "./latent-DgdUo_U0.js";
const Bt = {
  V2: [-0.3, -0.3, 0.6, 0],
  A4: [0, 0, 0.4, 0],
  A5: [0.3, 0, 0, 0],
  A6: [0.3, 0, 0, 0],
  D1: [0.2, 0, 0, 0.2],
  D2: [0.3, 0, 0, 0.1],
  F2: [0.4, 0.5, 0, 0],
  A7: [0, 0, 0.4, 0.2],
  S1: [0, 0, 0.2, 0.6],
  S2: [0.2, 0.3, 0, 0.2],
  S3: [0, 0, 0.5, 0.3],
  D3: [0.6, 0, 0, 0],
  F3: [0.3, 0.2, 0, 0.4],
  D4: [0.8, 0, -0.2, 0],
  V3: [-0.5, 0.3, 0.5, 0],
  F4: [0.3, 0.6, 0, 0],
  S4: [0.2, 0.4, 0, 0.2],
  A8: [0, 0.5, 0.2, 0],
  D5: [0, 0.3, 0, 0.5],
  C2: [-0.2, 0, 0.6, 0],
  F5: [-0.3, -0.4, 0.6, 0],
  S5: [-0.2, 0, 0.4, 0.8],
  C1: [0, 0.8, 0, 0],
  "R1-a": [0.3, 0.6, 0, 0],
  "R1-b": [0, 0.8, 0, 0],
  "R1-c": [0.5, 0.5, 0, 0],
  "R1-d": [-0.2, 0.4, 0.2, 0],
  "R1-e": [0, 0, 0.5, 0.3],
  "R1-f": [0, 0.5, 0.3, 0],
  "R1-g": [0, 0.4, 0.4, 0],
  "R2-b": [-0.4, -0.3, 0.5, 0],
  "R2-c": [0, 0, 0.4, 0.3],
  "R2-d": [-0.2, 0, 0.3, 0],
  "R3-b": [0, 0, 0.2, 0],
  "R3-c": [0.2, 0, 0, 0],
  "R3-d": [0, 0.2, 0.3, 0],
  "R3-e": [0, 0.3, 0.3, 0]
}, st = ["R0", "R1", "R2", "R3", "T1", "T2", "T3"], Kt = [85, 5, 5.5, 1.5, 2, 0.5, 0.5], k = 1, b = 2, F = 4, U = 8, Pt = 16, ot = 112, h = 127, n = (s, u, l, p, B, _, K = [], E = [], O = B, I) => ({ id: s, tier: u, lo: l, hi: p, w: B, wT: O, mask: _, cues: K, marks: E, bays: I }), X = "ambient", y = "common", R = "uncommon", S = "rare", Wt = "veryRare", yt = "oneShot", Mt = [["blink1", 0.2], ["blink2", 0.35], ["blink3", 0.5], ["blink4", 0.65], ["blink5", 0.8]], m = [
  n("V1", X, 0, 0, 0, k | b | F | ot, ["bed.vent"]),
  n("V1x", X, 0, 0, 0, U, ["bed.vent", "state.R3"]),
  n("F1", X, 0, 0, 0, k | b | F | ot, ["texture.school"]),
  n("A1", X, 0, 0, 0, h, ["bed.city"]),
  n("A2", X, 0, 0, 0, h, ["fx.tick"]),
  n("A3", X, 0, 0, 0, h),
  n("V2", y, 25, 40, 18, k | F, ["pulse.harvest"]),
  n("A4", y, 20, 20, 20, h, ["pulse.pack"]),
  n("A5", y, 15, 25, 16, h, ["pulse.load", "motif.rep"], [["mid", 0.5]], void 0, [0, 3]),
  n("A6", y, 15, 25, 16, h, ["pulse.load", "motif.sith"], [["mid", 0.5]], void 0, [3, 1]),
  n("D1", y, 15, 15, 14, h, ["motif.dock"], [["fee", 0.4]], void 0, [0, 3]),
  n("D2", y, 12, 12, 14, h, ["fx.rise"], [["liftoff", 0.15]]),
  n("F2", y, 10, 15, 12, k | b | F | ot, ["swell.firaxa"], [["peak", 0.5]]),
  n("A7", R, 10, 10, 6, h, ["motif.permit"], [["tick", 0.5]]),
  n("S1", R, 25, 25, 6, k | b, ["swell.descent"]),
  n("S2", R, 20, 20, 5, k, ["pulse.station"], [["flash", 0.5]]),
  n("S3", R, 8, 8, 5, k, ["motif.panel"]),
  n("D3", R, 10, 10, 5, h, ["fx.swoosh", "motif.sith"]),
  n("F3", R, 15, 15, 4, k | b, ["perc.skitter"], [["chase1", 0.25], ["chase2", 0.65]]),
  n("C1", R, 15, 15, 4, h, ["harm.heldDissonance"], [["security", 0.6]]),
  n("D4", R, 20, 20, 3, h, ["perc.hatFlurry"]),
  n("V3", S, 8, 8, 1.5, k, ["swell.giant"]),
  n("F4", S, 15, 15, 2, k, ["xform.quicken"]),
  n("S4", S, 6, 6, 2, k | b, ["fx.ping"], [["pulse", 0.2]]),
  n("A8", S, 15, 15, 1.5, h, ["motif.security"]),
  n("D5", S, 20, 20, 1.5, h, ["motif.sith"], [["landed", 0.35]], void 0, [3, 1]),
  n("C2", S, 15, 15, 1.5, h, ["motif.court"], [["verdict", 0.6]], 5),
  n("F5", S, 20, 20, 1, k | F, ["motif.swim"]),
  n("S5", Wt, 12, 12, 0.3, k, ["motif.ancient"]),
  n("R1-a", y, 15, 15, 14, b, ["swell.giant"], [["ram", 0.35], ["ram", 0.7]]),
  n("R1-b", R, 3, 3, 5, b, ["fx.scream"], [["scream", 0.2]]),
  n("R1-c", y, 20, 20, 12, b, ["xform.doubleTime"]),
  n("R1-d", R, 12, 12, 4, b, ["xform.dropout"], [["dark", 0.2], ["dark", 0.45], ["dark", 0.7]]),
  n("R1-e", R, 8, 8, 4, b, ["motif.panel"]),
  n("R1-f", S, 6, 6, 1.5, b, ["motif.detuned"]),
  n("R1-g", S, 10, 10, 1, b, ["xform.cutLayer"], [["lightsOut", 0.6]]),
  n("R2-a", yt, 10, 10, 0, F, ["fx.boom", "state.R2"], [["flash", 0.3]]),
  n("R2-b", S, 20, 20, 1, F, ["swell.giant"]),
  n("R2-c", R, 8, 8, 3, F, ["motif.security"], [["ring", 0.4]]),
  n("R2-d", R, 15, 15, 3, F, ["pulse.pack"], [["doors", 0.3]]),
  n("R3-a", yt, 12, 12, 0, U, ["bed.vent", "state.R3"]),
  n("R3-b", y, 12, 12, 14, U, ["fx.rise"], [["liftoff", 0.15]], void 0, [0, 3]),
  n("R3-c", y, 15, 15, 10, U, ["pulse.load"]),
  n("R3-d", R, 6, 6, 4, U, ["motif.dock"], Mt),
  n("R3-e", R, 8, 8, 4, U, ["motif.minor"]),
  n("T1-a", "rider", 0, 0, 0, Pt, ["motif.rep", "motif.sith"], [["token", 0.5]])
], jt = {
  common: [12, 22],
  uncommon: [3, 8],
  rare: [1, 2],
  veryRare: [0.2, 0.5]
}, At = [
  ["V2", 2, 0.5],
  ["A4", 3, 0.2],
  ["A6", 3, 0.5],
  ["D2", 3, 0.2],
  ["A5", 3, 0.3],
  ["A7", 3, 0.3]
];
function zt(s) {
  const u = Ft(s, "world")() * 100;
  let l = 0;
  for (let p = 0; p < st.length; p++)
    if (l += Kt[p], l >= u) return st[p];
  return "R0";
}
const Ht = 6, Yt = ["pulse", "motif", "swell", "fx"], D = new Map(m.map((s, u) => [s.id, u])), Jt = (s) => (m[s].lo + m[s].hi) / 2, Qt = (s) => {
  let u = 0;
  for (const l of m[s].cues) {
    const p = Yt.indexOf(l.slice(0, l.indexOf(".")));
    p >= 0 && (u |= 1 << p);
  }
  return u;
}, xt = m.map((s, u) => Qt(u)), it = (s, u, l) => s < u ? u : s > l ? l : s;
function Zt(s) {
  const u = s.seed >>> 0, l = s.state ?? zt(u), p = st.indexOf(l), B = 1 << p, _ = Ft(u, "events"), K = s.now ?? (() => Ut().now()), E = s.bus, O = s.latent, I = [], rt = [];
  for (let t = 0; t < m.length; t++) {
    const e = m[t];
    e.mask & B && (e.tier === "ambient" ? rt.push(e.id) : e.tier !== "oneShot" && e.tier !== "rider" && I.push(t));
  }
  const V = [];
  l === "R2" && V.push(D.get("R2-a"), D.get("R2-b")), l === "R3" && V.push(D.get("R3-a"));
  const L = {
    seed: u,
    seedCode: qt(u),
    state: l,
    flags: { koltoFlow: l === "R3" ? "dark" : "normal", koltoPrice: l === "R3" ? 3 : 1, subsidy: l === "T1" },
    ambient: Object.freeze(rt),
    current: null,
    reducedMotion: !1
  }, H = new Lt(), P = [], M = [], A = [], W = new Float64Array(m.length).fill(-1 / 0), ct = new Uint8Array(m.length), lt = new Float64Array(I.length + 1), at = new Int32Array(I.length + 1), Tt = D.get("A5"), Dt = D.get("A6"), ft = D.get("R2-b"), It = p >= 5 ? D.get("C2") : -1;
  let ut = 0, Y = NaN, J = 0, dt = 1, Q = 0, mt = -1 / 0, ht = 0, Rt = -1 / 0, pt = 0, Z = !1, T = null, $ = -1, q = 0, gt = !1, G = null, tt = null, j = [];
  const C = new Float64Array(4), kt = {
    register(t) {
      return A.push(t), () => {
        const e = A.indexOf(t);
        e >= 0 && A.splice(e, 1);
      };
    },
    anyVisibleFor(t) {
      for (let e = 0; e < A.length; e++)
        if (A[e].renders.includes(t) && A[e].visible()) return !0;
      return !1;
    },
    screenXFor(t) {
      for (let e = 0; e < A.length; e++) {
        const o = A[e];
        if (o.screenX && o.renders.includes(t.id) && o.visible()) {
          const r = o.screenX(t);
          if (r !== null) return r;
        }
      }
      return null;
    }
  }, bt = (t, e, o) => t.map(([r, i]) => {
    const a = e + i * o;
    return { name: r, at: tt ? Math.max(e, tt(a)) : a };
  });
  function et(t) {
    t.phase === "start" && (P.push(t), P.length > 32 && P.shift()), H.emit(t);
  }
  function vt(t, e, o, r, i) {
    const a = m[t], c = bt(a.id === "D1" && l === "R3" ? Mt : a.marks, o, r), g = { u: i, side: (Math.floor(i * 65536) & 1) === 0 ? -1 : 1 };
    a.bays && (g.bay = a.bays[0] + Math.floor(a.bays[1] * i));
    const x = {
      uid: ++ut,
      id: a.id,
      tier: e,
      phase: "start",
      state: l,
      startAt: o,
      duration: r,
      marks: c,
      cues: a.cues,
      variant: g
    };
    if (T = x, $ = t, q = o + r, gt = e === "oneShot", pt = xt[t], M.length = 0, M.push(x), L.current = x, et(x), a.id === "A5" && l === "T1" && i < 0.5) {
      const N = D.get("T1-a"), v = m[N], f = {
        uid: ++ut,
        id: v.id,
        tier: "rider",
        phase: "start",
        state: l,
        startAt: o,
        duration: r,
        marks: bt(v.marks, o, r),
        cues: v.cues,
        variant: { ...g },
        parent: x.uid
      };
      M.push(f), et(f);
    }
  }
  function nt(t, e) {
    if (!T) return;
    const o = T, r = $;
    for (let i = M.length - 1; i >= 0; i--) {
      const c = { ...M[i], phase: "end" };
      t && (c.cut = !0), et(c);
    }
    M.length = 0, T = null, $ = -1, L.current = null, W[r] = e, (o.tier === "rare" || o.tier === "veryRare") && (Rt = e), gt && !t && r === ft && (Z = !0);
  }
  function Ct(t, e) {
    const o = m[t], r = p >= 4 ? o.wT : o.w, [i, a] = jt[o.tier], c = Math.min(i, r), g = Math.max(a, r), x = Bt[o.id];
    let N = 0;
    if (x) for (let f = 0; f < 4; f++) N += x[f] * (C[f] - 0.5);
    let v = it(r * Math.exp(1.2 * N), c, g);
    (o.tier === "rare" || o.tier === "veryRare") && (v = it(v * (0.6 + 0.8 * e), c, g));
    for (let f = 0; f < At.length; f++) {
      const d = At[f];
      d[0] === o.id && d[1] === p && (v *= d[2]);
    }
    return xt[t] & pt && (v *= 0.6), v;
  }
  function Et(t, e, o) {
    const r = _(), i = _(), a = _();
    let c = 0, g = 0;
    for (let f = 0; f < I.length; f++) {
      const d = I[f], w = m[d];
      if (t - W[d] < 2 * Jt(d) || (w.tier === "rare" || w.tier === "veryRare") && (ct[d] || d !== It && (ht < (w.tier === "rare" ? 30 : 90) || e < 0.5 || t - Rt < 120)) || d === ft && !Z || w.id === "C1" && !(t - W[Tt] <= 60 && t - W[Dt] <= 60)) continue;
      const z = Ct(d, o);
      lt[c] = z, at[c++] = d, g += z;
    }
    const x = 25 * (2 - e);
    g += x;
    const N = r * g;
    let v = 0;
    for (let f = 0; f < c; f++)
      if (v += lt[f], v >= N) {
        const d = at[f], w = m[d], z = w.lo + i * (w.hi - w.lo);
        (w.tier === "rare" || w.tier === "veryRare") && (ct[d] = 1), vt(d, w.tier, G ? Math.max(t, G(t)) : t, z, a);
        return;
      }
  }
  function wt(t, e, o, r, i) {
    for (let c = 0; c < 4; c++) C[c] = r[c];
    Number.isNaN(Y) && (Y = J = Q = t), J = t, i !== L.reducedMotion && (L.reducedMotion = i, i ? (nt(!0, t), V.length = 0, Z = !0) : mt = t);
    let a = t;
    for (; ; ) {
      const c = Y + Ht * dt;
      if (T && q <= t && q <= c) {
        a = q, nt(!1, q);
        continue;
      }
      if (!T && !i && V.length > 0 && kt.anyVisibleFor(m[V[0]].id)) {
        const g = V.shift();
        vt(g, "oneShot", G ? Math.max(a, G(a)) : a, m[g].lo, 0);
        continue;
      }
      if (c > t) break;
      dt++, ht += e * (c - Q), Q = c, !T && !i && c >= mt && Et(c, e, o);
    }
  }
  function Ot(t) {
    const e = O.get();
    C[0] = e.energy.value, C[1] = e.tension.value, C[2] = e.focus.value, C[3] = e.curiosity.value, wt(t.t, t.presence.p, t.dwell.g, C, t.env.reducedMotion);
  }
  return {
    world: () => L,
    current: () => T,
    progress(t, e) {
      const o = e ?? K();
      return it((o - t.startAt) / t.duration, 0, 1);
    },
    on(t) {
      for (let e = 0; e < M.length; e++) t(M[e]);
      return H.on(t);
    },
    history: () => P.slice(),
    shareUrl() {
      return (typeof location < "u" ? location.origin + location.pathname : "") + "?seed=" + L.seedCode;
    },
    now: K,
    views: kt,
    advance: wt,
    setSnap(t, e = t) {
      G = t, tt = e;
    },
    start() {
      j.length > 0 || !E || !O || (E.setInsideResolver?.((t, e) => {
        for (let o = A.length - 1; o >= 0; o--) {
          const r = A[o], i = r.rect?.();
          if (i && t >= i.left && t <= i.right && e >= i.top && e <= i.bottom && r.visible()) return r.id;
        }
        return null;
      }), O.start?.(), j = [E.subscribe(Ot)]);
    },
    dispose() {
      for (const t of j) t();
      j = [], O?.dispose?.(), E?.setInsideResolver?.(null), nt(!0, J), H.clear(), Nt("director");
    }
  };
}
function ne() {
  return St("visitSeed", () => (typeof location < "u" ? Xt(location.search) : null) ?? _t());
}
const oe = (s) => St("director", () => Zt({ seed: s, state: void 0, bus: Vt(), latent: Gt(s) }));
export {
  Zt as createDirector,
  oe as getDirector,
  zt as rollWorld,
  ne as visitSeed
};
