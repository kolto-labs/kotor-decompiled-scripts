import { m as ct, a as oa, b as na } from "./rng-JhUDgJxK.js";
import { W as ea, F as sa, B as ra, c as _, r as m, X as C, l as O, a as Y, s as q, b as st, M as w, d as Jt, e as wt, k as ca, f as la, g as ia, h as da, n as ha, i as fa, j as ua, m as Ka, o as Fa } from "./index-Cn-hO3ln.js";
const k = Object.freeze({
  void: "#05070a",
  kolto: "#19e3c1",
  cyan: "#5ad8ff",
  phos: "#7dff9a",
  amber: "#ffb000",
  mag: "#ff4fd8",
  rim: "#1f3d47",
  white: "#e8fbff"
}), g = {
  waterTop: "#0b3244",
  waterMid: "#072535",
  waterLow: "#041722",
  abyss: "#03131c",
  ridgeFar: "#062b3a",
  ridgeNear: "#04202c",
  sediment: "#0a2a36",
  sedimentHi: "#13404f",
  sedimentLo: "#051a23",
  metalHi: "#5d8fa3",
  metal: "#2a5566",
  metalLo: "#10303d",
  glass: "#05222f",
  kolto: "#4fe3ee",
  lamp: "#ffd27a"
};
function Z(t, a) {
  const s = t.length, o = Math.max(...t.map((i) => i.length)), n = document.createElement("canvas");
  n.width = o, n.height = s;
  const e = n.getContext("2d");
  t.forEach((i, r) => {
    for (let d = 0; d < i.length; d++) {
      const u = a[i[d]];
      u && (e.fillStyle = u, e.fillRect(d, r, 1, 1));
    }
  });
  const c = document.createElement("canvas");
  c.width = o, c.height = s;
  const l = c.getContext("2d");
  return l.translate(o, 0), l.scale(-1, 1), l.drawImage(n, 0, 0), { r: n, l: c, w: o, h: s };
}
const vt = {
  K: "#0c171c",
  W: "#d3e0e3",
  S: "#8fa6ad",
  D: "#4c626b",
  V: "#0f3440",
  H: "#9ff0ff",
  L: "#ffd27a",
  T: "#5f7880",
  Y: "#c9a24a"
}, At = [
  "....KKKK....",
  "...KSWWWK...",
  "..KSWWVVVK..",
  "..KSWVHVVKL.",
  "..KSWVVVVK..",
  "...KSWWWK...",
  ".KKKDSSDDK..",
  "KTTKSWWWSK..",
  "KTTKSWWWSWK.",
  "KTTKSYWWSWK.",
  "KTTKSWWSSDK.",
  ".KKKDDDDDK.."
], ma = ["...KSW.SWK..", "...KSW.SWK..", "...KSW.SWK..", "...KSD.SDK..", "..KKKK.KKKK.", "..KKKK.KKKK."], pa = ["...KSWSWK...", "..KSW..SWK..", "..KSW..SWK..", ".KSD....SDK.", ".KKK....KKKK", ".KKK....KKK."], xa = ["...KSWWWWK..", "...KSWKSWK..", "..KSWK.SWK..", "..KSDK.SDK..", ".KKKK..KKKK."], Gt = {
  K: "#0d1a1e",
  A: "#86bcae",
  B: "#57938a",
  C: "#2f5d58",
  E: "#081215",
  e: "#d9fbff",
  R: "#5a5378",
  r: "#3a3552",
  G: "#b8954a"
}, Nt = [
  "....KKKKK.....",
  "...KBAAAAK....",
  "..KBAAAAAAK...",
  "..KBAAAEEAK...",
  "..KBAAAEeAAK..",
  "..KCBAAAAAAK..",
  "...KCBBAAAAK..",
  "...KCBBBBBAK..",
  "....KCBCBCK...",
  "....KC.C.CK...",
  "...KGGGGGGK...",
  "..KRRRRRRRRK..",
  "..KrRRRRRRRK..",
  "..KrRRRRRRAK..",
  "..KrRRRRRRAK..",
  "..KrRRGRRRRK..",
  "..KrRRGRRRRK..",
  "..KrRRGRRRRK..",
  "..KrrRGRRRRK..",
  "..KrrRRRRRRK..",
  "...KrrRRRRK..."
], ba = ["...KCC.CCK....", "...KKK.KKK...."], Sa = ["....KCCCC.....", "....KKKKK....."], ka = [
  ".........KKKK...............",
  ".......KKSSSSKK.............",
  "..KKKKKSSSSSSSSKKKKKKK......",
  ".KSSSSSSSSSSSSSSSSSSSSKK....",
  "KSSSSSHSSSSSSSSSSSSWWWSSK...",
  "KDSSSSSSSSSSSSSSSSSWWWSSSK..",
  ".KDDDDSSSSSSSSSSSSSSSSSSSSL.",
  "..KKDDDDDDDDDDDDDDDDDDDDKK..",
  "....KK..KK..........KK......"
], ya = [
  ".....................F..............",
  "....................FFF.............",
  "...................FFFF.............",
  "F.........FFFFFFFFFFFFFFFFFF........",
  "FF.....FFFFFFFFFFFFFFFFFFFFFFFFF....",
  ".FFF.FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF.",
  "..FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF",
  ".FFF..FFFFFFFFFFFFFFFFFFFFFFFFFFFF..",
  "FF.......FFFFFFFFF.FFFFFFFFFF.......",
  "F...............FF.......FF........."
], Ma = [
  ".....................F..............",
  "....................FFF.............",
  "...................FFFF.............",
  "..........FFFFFFFFFFFFFFFFFF........",
  ".......FFFFFFFFFFFFFFFFFFFFFFFFF....",
  "FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF.",
  ".FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF",
  "FF....FFFFFFFFFFFFFFFFFFFFFFFFFFFF..",
  ".........FFFFFFFFF.FFFFFFFFFF.......",
  "................FF.......FF........."
], Yt = [".KK.", "KMMK", "KccK", "KccK", "KMMK", "KMMK", ".KK."], zt = { K: "#0c171c", M: "#7d97a1", c: g.kolto };
let xt = null;
function wa() {
  if (xt) return xt;
  const t = { F: "#021018" };
  return xt = {
    walkA: Z([...At, ...ma], vt),
    walkB: Z([...At, ...pa], vt),
    kneel: Z([...At, ...xa], vt),
    selA: Z([...Nt, ...ba], Gt),
    selB: Z([...Nt, ...Sa], Gt),
    sub: Z(ka, { K: "#0a171d", S: "#3d5560", D: "#22323a", W: g.lamp, H: "#7d97a1", L: "#fff4c0" }),
    sharkA: Z(ya, t),
    sharkB: Z(Ma, t),
    can: Z(Yt, zt),
    canEmpty: Z(Yt, { ...zt, c: "#173a46" })
  }, xt;
}
function gt(t, a, s) {
  const o = document.createElement("canvas");
  o.width = o.height = t;
  const n = o.getContext("2d"), e = n.createRadialGradient(t / 2, t / 2, 0, t / 2, t / 2, t / 2);
  return e.addColorStop(0, `rgba(${a},${s})`), e.addColorStop(0.45, `rgba(${a},${s * 0.35})`), e.addColorStop(1, `rgba(${a},0)`), n.fillStyle = e, n.fillRect(0, 0, t, t), o;
}
const K = {
  W: 320,
  H: 176,
  deck: 56,
  wl: ea,
  fl: sa,
  vx: 170,
  h1: 118,
  h2: 224,
  panel: 196,
  st: [258, 282, 306],
  hatch: 252,
  sbx: 112,
  pk: 104,
  dc: 188,
  stack: 132,
  ov: 157,
  off: 206,
  bay: [234, 254, 274, 304],
  ch: 31,
  gap: 289,
  con: 218,
  band: ra,
  sch: [0.1, 0.45],
  cl: [0.06, 0.3]
};
function va(t, a, s) {
  const o = s === 2 ? K.wl - 2 : 0, n = s === 1 ? K.wl + 16 : K.H - o, e = a - n, c = s === 1 ? (i) => i + e : (i) => i - o + (i > K.wl ? e * _((i - K.wl) / (K.fl - K.wl), 0, 1) : 0), l = (i) => {
    if (s === 1) return i - e;
    let r = 0, d = K.H;
    for (let u = 0; u < 12; u++) {
      const F = (r + d) / 2;
      c(F) < i ? r = F : d = F;
    }
    return r;
  };
  return { W: t, H: a, ox: Math.floor((t - K.W) / 2), y0: o, extra: e, crop: s, Y: c, iy: l };
}
const Q = (t, a) => Z(t, a), ht = { K: "#0a171d", S: "#3d5560", D: "#22323a", H: "#7d97a1", W: k.cyan, N: "#cfe9f2", M: k.mag }, Dt = { ...ht, W: k.mag, N: k.mag }, Aa = { K: "#020304", S: "#161f26", D: "#0c1317", H: "#2a3a44", W: k.mag, N: k.mag, M: k.mag };
let bt = null;
function Bt() {
  if (bt) return bt;
  const t = [
    "..........KKKKKKKK............",
    "........KKSSSSSSSSKK..........",
    ".....KKKSSSSSSSSSSSSKKK.......",
    "..KKKSSSSSSSSSSSSSSSSSSKKK....",
    ".KSSSSSSSSSSSSSSSSSSSSSSSSKK..",
    "KSSSSHHSSSSSSSSSSSSSSWWSSSSSK.",
    "KDSSSSSSSSSSSSSSSSSSSSSSSSSDKN",
    ".KDDDDDDDDDDDDDDDDDDDDDDDDDK..",
    "..KKKKKKKKKKKKKKKKKKKKKKKKK...",
    "....K.K..............K.K.....",
    "....K.K..............K.K....."
  ], a = [
    "......KKKKKK........",
    "....KKSSSSSSKK......",
    "..KKSSSSHHSSSSKK....",
    ".KSSSSSSSSSSSSWWK...",
    "KDSSSSSSSSSSSSSSSKN.",
    ".KDDDDDDDDDDDDDDK...",
    "..KKKKKKKKKKKKKK....",
    "....K..K....K..K...."
  ], s = [
    "....KKKKKK....",
    "..KKSSSHSSKK..",
    ".KSSSSSSSSWWK.",
    "KDSSSSSSSSSSDK",
    ".KKKKKKKKKKKK.",
    "...K......K..."
  ], o = a.map((l, i) => i === 4 ? l.replace(/S/g, "M") : l), n = document.createElement("canvas");
  n.width = 160, n.height = 64;
  const e = document.createElement("canvas");
  return bt = {
    s: wa(),
    ships: [Q(t, ht), Q(a, ht), Q(s, ht)],
    shipsM: [Q(t, Dt), Q(a, Dt), Q(s, Dt)],
    dark: Q(o, Aa),
    speeder: Q(
      ["......KKKKKK....", "..KKKKSSSSSSKK..", "KSSSSSSSSSSSSSMK", ".KDDDDDDDDDDDDK.", "..KKKKKKKKKKKK.."],
      ht
    ),
    racer: Q([".KSSK.", "KSSSWK", ".KKKK."], ht),
    droid: Q(
      ["...KKK...", "..KSSSK..", ".KSHSSSK.", ".KSSWSSK.", ".KSSSSDK.", "..KDDDK..", "...KKK...", "..K.K.K.."],
      { K: "#0a171d", S: "#3d5560", D: "#22323a", H: "#7d97a1", W: k.amber }
    ),
    cloak: Q(
      [
        "...kkkk..",
        "..kKKKKk.",
        "..kKKKKk.",
        "..kKKKKk.",
        "..kKKKKk.",
        ".kKKKKKKk",
        ".kKKKKKKk",
        "kKKKKMKKk",
        "kKKKKKKKk",
        "kKKKKKKKk",
        "kKKKKKKKk",
        "kKKKKKKKk",
        ".kKKKKKk.",
        ".kk...kk."
      ],
      { K: "#0b0f14", k: "#1c2831", M: k.mag }
    ),
    glowT: gt(48, "25,227,193", 0.5),
    glowA: gt(40, "255,176,0", 0.5),
    glowW: gt(40, "232,251,255", 0.6),
    tmp: n,
    tmp2: e
  }, bt;
}
const b = (t, a, s, o, n, e) => {
  t.fillStyle = a, t.fillRect(Math.round(s), Math.round(o), n, e);
}, ga = (() => {
  const t = [], a = (s, o, n, e, c, l, i) => {
    for (let r = 0; r < e; r++) for (let d = 0; d < n; d++) t.push([s + d * c, o + r * l, i]);
  };
  return a(68, K.deck - 20, 4, 2, 7, 9, 0), a(102, K.deck - 17, 1, 1, 0, 0, 1), a(114, K.deck - 17, 3, 1, 5, 0, 0), a(156, K.deck - 22, 4, 2, 11, 8, 0), a(204, K.deck - 9, 1, 1, 0, 0, 1), t;
})(), qt = [226, 246, 266, 286, 300];
function Da(t) {
  const a = document.createElement("canvas");
  a.width = t.W, a.height = t.H;
  const s = a.getContext("2d"), o = Math.max(0, t.Y(K.wl) - 1), n = t.ox + 6, e = t.ox + 314, c = s.createLinearGradient(n - 40, 0, n + 18, 0);
  c.addColorStop(0, "rgba(3,19,28,1)"), c.addColorStop(1, "rgba(3,19,28,0)"), s.fillStyle = c, s.fillRect(0, o, n + 18, t.H - o);
  const l = s.createLinearGradient(e - 18, 0, e + 40, 0);
  return l.addColorStop(0, "rgba(3,19,28,0)"), l.addColorStop(1, "rgba(3,19,28,1)"), s.fillStyle = l, s.fillRect(e - 18, o, t.W - e + 18, t.H - o), a;
}
function Wa(t, a) {
  const s = document.createElement("canvas");
  s.width = t.W, s.height = t.H;
  const o = s.getContext("2d"), n = t.Y, e = (y) => t.ox + y, { deck: c, wl: l, fl: i } = K, r = o.createLinearGradient(0, 0, 0, n(c));
  r.addColorStop(0, "#04111b"), r.addColorStop(1, "#0d3a52"), o.fillStyle = r, o.fillRect(0, 0, t.W, n(l) + 1);
  const d = ct(7);
  for (let y = 0; y < 46; y++) {
    const A = Math.floor(d() * t.W), D = Math.floor(d() * Math.max(1, n(c) - 14));
    b(o, d() < 0.3 ? "#9ff0ff" : "#3d6f84", A, D, 1, 1);
  }
  const u = o.createLinearGradient(0, n(l), 0, t.H);
  u.addColorStop(0, g.waterTop), u.addColorStop(0.35, g.waterMid), u.addColorStop(0.8, g.waterLow), u.addColorStop(1, g.abyss), o.fillStyle = u, o.fillRect(0, n(l), t.W, t.H - n(l));
  const F = ct(11);
  o.globalAlpha = 0.07;
  for (let y = 0; y < 6; y++) {
    const A = F() * t.W, D = 6 + F() * 10;
    o.fillStyle = k.cyan, o.beginPath(), o.moveTo(A, n(l)), o.lineTo(A + D, n(l)), o.lineTo(A + D * 3 - 20, n(i)), o.lineTo(A + D * 2 - 28, n(i)), o.fill();
  }
  o.globalAlpha = 1;
  const f = ct(5);
  for (let y = 0; y < t.W; y += 3) {
    const A = 8 + 8 * Math.sin(y * 0.03) + f() * 3;
    b(o, g.ridgeFar, y, n(i) - A - 10, 3, A + 12);
    const D = 4 + 5 * Math.sin(y * 0.07 + 2) + f() * 2;
    b(o, g.ridgeNear, y, n(i) - D, 3, D + 2);
  }
  b(o, g.sediment, 0, n(i), t.W, t.H - n(i));
  const h = ct(13);
  for (let y = 0; y < 90; y++)
    b(o, h() < 0.5 ? g.sedimentHi : g.sedimentLo, h() * t.W, n(i) + 1 + h() * Math.max(1, t.H - n(i)), 1 + (h() < 0.3 ? 1 : 0), 1);
  const p = e(K.vx);
  o.fillStyle = k.void, o.beginPath(), o.moveTo(p - 26, n(i) + 3), o.lineTo(p + 26, n(i) + 3), o.lineTo(p + 46, t.H), o.lineTo(p - 46, t.H), o.fill(), b(o, g.sedimentHi, p - 28, n(i) + 2, 6, 1), b(o, g.sedimentHi, p + 22, n(i) + 2, 6, 1), b(o, "#0c3a47", p - 1, n(i) - 1, 3, 5);
  const H = o.createLinearGradient(0, n(i), 0, t.H);
  H.addColorStop(0, "rgba(3,19,28,0)"), H.addColorStop(1, "rgba(3,19,28,0.85)"), o.fillStyle = H, o.fillRect(0, n(i), t.W, t.H - n(i));
  const x = n(c), B = n(l);
  b(o, g.metalLo, 0, x, t.W, 4), b(o, g.metal, 0, x, t.W, 1), b(o, "#0c2733", 0, x + 4, t.W, B - x + 10);
  for (let y = 0; y < t.W; y += 9) b(o, "#10303d", y, x + 5, 1, B - x + 8);
  b(o, "#07151d", 0, B + 10, t.W, 1);
  const P = ct(21);
  for (let y = -t.ox - 20; y < 340 + t.ox + 20; y += 1)
    if (!(y >= 0 && y < 320) && P() < 0.045) {
      const A = 12 + Math.floor(P() * 16), D = 14 + Math.floor(P() * 22);
      b(o, "#0a2231", e(y), x - D, A, D), b(o, "#10303d", e(y), x - D, A, 1);
      for (let z = 0; z < 4; z++) P() < 0.6 && b(o, "#c9a24a", e(y) + 2 + P() * (A - 4), x - D + 3 + Math.floor(P() * (D - 6)), 1, 2);
      y += A;
    }
  const E = (y, A, D, z = "#102f3e") => {
    b(o, z, e(y), x - D, A, D), b(o, g.metal, e(y), x - D, A, 1), b(o, g.metalLo, e(y), x - 1, A, 1);
  };
  E(4, 54, 34, "#12384a"), b(o, "#0a2231", e(2), x - 38, 58, 4), b(o, g.metal, e(2), x - 38, 58, 1);
  for (let y = 0; y < 6; y++) b(o, "#1d4a5c", e(8 + y * 9), x - 34, 3, 34);
  b(o, "#07151d", e(7), x - 21, 48, 14), E(64, 30, 24), E(98, 30, 20), b(o, k.void, e(103), x - 11, 7, 11), b(o, "#5a3a10", e(102), x - 12, 9, 1), E(152, 48, 26), b(o, k.void, e(180), x - 17, 16, 17), b(o, g.metal, e(179), x - 18, 18, 1), E(202, 8, 12, "#0f2a37"), b(o, "#1d4a5c", e(205), x - 30, 1, 18);
  const M = (y, A) => {
    b(o, "#6f8791", e(y), A, 6, 7), b(o, "#3f5a66", e(y), A + 2, 6, 1), b(o, "#3f5a66", e(y), A + 5, 6, 1), b(o, "#9bb3bc", e(y), A, 6, 1), b(o, "#0c171c", e(y), A + 7, 6, 1);
  };
  for (const [y, A] of [[132, 0], [139, 0], [146, 0], [132, 1], [139, 1], [146, 1]]) M(y, x - 7 * (A + 1));
  for (const y of K.bay.slice(0, 3))
    b(o, g.metalHi, e(y - 9), x - 1, 18, 2), b(o, "#7a8f99", e(y - 9), x - 1, 18, 1), b(o, g.metal, e(y - 10), x - 14, 2, 14), b(o, g.metal, e(y - 10), x - 14, 6, 1);
  const W = K.bay[3];
  b(o, "#0a1a22", e(W - 14), x - 20, 28, 20), b(o, g.metal, e(W - 14), x - 20, 28, 1), b(o, k.void, e(W - 10), x - 14, 20, 14), b(o, g.metalHi, e(W - 11), x - 1, 22, 2), b(o, k.mag, e(W - 1), x - 23, 3, 2);
  for (const y of qt)
    b(o, g.metal, e(y), x - 9, 1, 9), b(o, "#7d97a1", e(y - 1), x - 10, 3, 2);
  if (b(o, g.metal, e(K.con - 2), x - 5, 5, 5), b(o, "#0a1a22", e(K.con - 1), x - 5, 3, 2), b(o, g.metalHi, e(K.sbx - 5), B - 1, 11, 6), b(o, k.void, e(K.sbx - 4), B, 9, 4), b(o, "#5a3a10", e(K.sbx - 5), B - 1, 11, 1), b(o, g.metal, e(155), B + 8, 2, 12), b(o, "#7d97a1", e(154), B + 19, 4, 2), a[0] !== "T") {
    const y = K.st;
    for (let A = 0; A < 3; A++) {
      const D = y[A];
      b(o, "#12384a", e(D - 11), n(i) - 16, 22, 17), b(o, g.metalHi, e(D - 11), n(i) - 16, 22, 1), b(o, g.metal, e(D - 11), n(i) - 15, 1, 16), b(o, "#0a2231", e(D - 11), n(i) - 3, 22, 4), b(o, g.sedimentHi, e(D - 12), n(i) - 1, 24, 2);
    }
    b(o, "#07151d", e(K.hatch - 6), n(i) - 12, 7, 9), b(o, g.metalHi, e(K.hatch - 7), n(i) - 13, 9, 1), b(o, g.metal, e(K.st[1] - 6), n(i) - 14, 12, 8), b(o, "#07151d", e(K.st[1] - 5), n(i) - 13, 10, 6);
  }
  return { base: s, murk: Da(t), f: t };
}
function Ta(t, a, s, o, n, e, c) {
  t.save(), t.translate(a, s);
  const l = 1 - e;
  if (t.globalAlpha = Math.max(l, 0), l > 0) {
    b(t, "#1d4a5c", -14, -9, 28, 9), b(t, g.metalHi, -14, -9, 28, 1), b(t, g.metal, -14, -8, 1, 8), b(t, "#0a2231", -14, -2, 28, 3), b(t, g.metalLo, -12, 1, 6, 2), b(t, g.metalLo, 6, 1, 6, 2), b(t, "#174459", -9, -16, 14, 7), b(t, g.metalHi, -9, -16, 14, 1), b(t, g.glass, -7, -14, 6, 3), b(t, "#2a5566", 5, -12, 8, 2), b(t, "#2a5566", 11, -12, 2, 8), b(t, "#0b2533", 11, -5, 3, 3);
    const i = o ? 6 : 4, r = o ? 8 : 5, d = c ? 0.45 + 0.4 * n : 0.12;
    b(t, "#3a2a10", -13, -9 - r, i, r), t.globalAlpha = Math.max(l, 0) * d, b(t, k.amber, -13, -9 - r, i, r), t.globalAlpha = Math.max(l, 0), b(t, "#7d97a1", -13, -9 - r, i, 1);
  }
  if (t.globalAlpha = e, e > 0) {
    const i = (1 - e) * 3;
    t.translate(0, i), t.rotate(-0.16), b(t, "#102f3e", -14, -7, 28, 7), b(t, "#1d4a5c", -14, -7, 28, 1), b(t, "#0a2231", -10, -12, 9, 5), t.rotate(0.16), b(t, "#174459", 8, -5, 6, 4), b(t, "#0b2533", -18, -2, 5, 2), b(t, "#0b2533", 15, -3, 4, 3), b(t, "#3a2a10", 2, -10, 4, 3), b(t, "#102f3e", -4, -4, 7, 3), b(t, k.void, -2, -1, 5, 2);
  }
  t.restore();
}
const { deck: G, wl: N, fl: T, vx: J, H: St } = K, pt = (t) => ct(t.r() * 4294967296 >>> 0), V = (t, a, s, o, n, e = {}) => t.add(a, Y(s, o, n, e.y ?? G, t.nid(), e)), Ha = w.sep | w.align | w.coh | w.wander | w.band | w.avoid | w.ptr, mt = (t, a = 3) => t.e.variant.bay ?? Math.min(a - 1, Math.floor(t.e.variant.u * a)), ot = (t, a) => {
  t.ph += 1.6 * Math.hypot(t.vx, t.vy) * a / 8, t.fr = Math.floor(t.ph) & 1;
}, Xt = st(K.sch), nt = (t, a, s, o, n = {}) => t.add(a, Y("firaxa", "shark", s, o, t.nid(), { mode: Ha, rnd: pt(a), gid: a.e.uid, z: 1, vmax: 8, fmax: 6, lo: Xt[0], hi: Xt[1], ...n })), Ct = (t, a, s, o) => t.actors.some((n) => o.includes(n.kind) && Math.hypot(n.x - a, n.y - s) < 24), rt = (t) => _((t + 20) / 30, 0, 1) * _((340 - t) / 30, 0, 1);
function Et(t, a, s, o, n, e) {
  const c = [], l = Math.abs(a - t), i = Math.max(o * 0.9 - s, 1), r = l / n > i ? Math.min(n * 1.5, l / i) : n, d = l / r;
  let u = s, F = 0;
  for (; (u + d <= o * 0.93 || c.length === 0) && (c.push({ a: u, b: u + d, x0: F ? a : t, x1: F ? t : a, c: F ? 0 : 1 }), u += d + 0.8, F ^= 1, !(!e && F)); )
    ;
  return c;
}
function It(t, a, s = !0) {
  let o = t[0];
  for (const n of t) {
    if (a < n.a) return { x: o === n ? n.x0 : o.x1, c: 0, o: s ? 0 : 1 };
    if (a <= n.b) {
      const e = (a - n.a) / (n.b - n.a), c = O(n.x0, n.x1, e);
      return { x: c, c: n.c, o: s ? Math.min(_(Math.abs(c - n.x0) / 7, 0, 1), _(Math.abs(c - n.x1) / 7, 0, 1)) : 1 };
    }
    o = n;
  }
  return { x: o.x1, c: 0, o: s ? 0 : 1 };
}
function R(t, a) {
  if (t <= a[0]) return a[1];
  for (let s = 2; s < a.length; s += 2)
    if (t <= a[s]) return O(a[s - 1], a[s + 1], q((t - a[s - 2]) / (a[s] - a[s - 2])));
  return a[a.length - 1];
}
const at = (t, a, s, o, n) => t.walk(a, s - a.x, o, n), jt = (t, a, s = 0.32) => {
  for (const o of a.e.marks) if (t.t >= o.at && t.t < o.at + s) return 1;
  return 0;
}, kt = (t, a, s, o, n = 1) => t.put(C.crate, a, s, o, t.env.state === "R3" ? 0 : n);
function Wt(t, a, s, o, n, e, c, l) {
  const i = a.e.duration, r = Math.sign(n - o) || 1, d = Array.from({ length: s }, (u, F) => {
    const f = V(t, a, "loader", "suit", o, { acc: e, alpha: 0 });
    return { a: f, legs: Et(o, n - r * F * 3, 0.4 + F * l, i, t.gait("loader", f.id).speed, c) };
  });
  return (u, F) => {
    const f = u * i;
    for (const h of d) {
      const p = It(h.legs, f);
      t.walk(h.a, p.x - h.a.x, F, "loader"), h.a.alpha = p.o, h.a.carry = p.c && p.o > 0.1 ? 1 : 0;
    }
  };
}
function Ut(t, a, s) {
  let o = 0, n = 0;
  const e = [];
  if (s && t.open < 1) {
    const [l, i] = st(K.sch);
    for (let r = 0; r < 6; r++)
      e.push(nt(t, a, 90 + a.r() * 140, l + a.r() * (i - l), { alpha: 0, fade: 1, sc: 0.55, vx: 4, gid: -50 }));
  }
  return (l, i) => {
    const r = s ? t.open : 0;
    if (e.length) {
      t.group(e, i, st(K.sch));
      for (const F of e)
        F.x > 350 ? F.x = -30 : F.x < -30 && (F.x = 350), ot(F, i), F.tm += i, F.alpha = 0.33 * (1 - r) * m(F.tm, 0, 1.5), r >= 1 && (F.dead = 1);
      r >= 1 && (e.length = 0);
    }
    if (s && r > 0.5) {
      if (n -= i, n <= 0) {
        n = 0.5 + a.r() * 2.6;
        for (let F = 1 + Math.floor(a.r() * 3); F > 0; F--) c(1);
      }
    } else
      for (o += i * O(5.5, 1.5, r); o >= 1; )
        o -= 1, c(a.r() < r ? 1 : 0);
    const d = t.env.pointer(), u = t.parts;
    for (let F = u.length - 1; F >= 0; F--) {
      const f = u[F];
      f.y += f.vy * i, f.x += (Math.sin(f.y * 0.21 + f.a * 6) * 2.2 + f.vx) * i, d && d.active && Math.hypot(f.x - d.x, f.y - d.y) < 30 ? f.vx += (0.2 * d.vx - f.vx) * i / 0.8 : f.vx *= 1 - i / 0.8, f.y <= f.top && (u[F] = u[u.length - 1], u.pop());
    }
  };
  function c(l) {
    if (t.parts.length > 140) return;
    const i = a.r(), r = l ? i < 5e-3 : i < 0.04, d = {
      x: J + (a.r() - 0.5) * 3,
      y: T - 1,
      vx: 0,
      vy: -(7 + a.r() * 4) * (l ? 0.6 : 1),
      r: a.r() < 0.22 ? 2 : 1,
      top: r ? N + 2 : T - (l ? 6 + a.r() * 28 : Math.min(Jt - 6, -22 * Math.log(1 - a.r()))),
      col: l,
      a: a.r()
    };
    t.parts.push(d);
  }
}
function Ca(t, a, s, o, n) {
  const [e, c] = st(K.sch), l = a.e.variant.side, i = 60 + a.r() * 200, r = Array.from(
    { length: s },
    () => nt(t, a, i + (a.r() - 0.5) * 70, e + a.r() * (c - e), { alpha: 0, sc: n, vx: l * 4, vy: 0 })
  ), d = r.map(() => o * (0.8 + 0.2 * a.r()));
  return (u, F) => {
    t.group(r, F, [e, c]);
    for (let f = 0; f < r.length; f++) {
      const h = r[f], p = h.x > 350 ? -30 : h.x < -30 ? 350 : 0;
      p && !Ct(t, p, h.y, "selkath droid harvester") && (h.x = p), ot(h, F), h.tm += F, h.alpha = d[f] * m(h.tm, 0, 1.5) * rt(h.x);
    }
  };
}
function Tt(t, a, s) {
  return t.add(a, Y("giant", "giant", 0, 0, t.nid(), { sc: 3.4, z: 0, mask: 0.5, ...s }));
}
function Lt(t, a, s, o, n, e = {}) {
  return t.add(a, Y("ship", "ship" + n, s, o, t.nid(), { z: 3, ...e }));
}
const et = [11, 8, 6], yt = (t) => t ? K.h2 : K.h1;
function Ht(t, a, s, o, n = {}) {
  const e = a.e.variant.side, c = Lt(t, a, s, -30, o, { alpha: 0, ...n }), l = G - et[o];
  return {
    a: c,
    pos(i, r, d) {
      const u = q(m(i, r, d));
      c.x = s + e * 70 * (1 - u) ** 2, c.y = O(-30, l, 1 - (1 - u) ** 2), c.dir = e > 0 ? -1 : 1;
    }
  };
}
const ft = {
  V1: { lay: 2, run: (t, a) => Ut(t, a, !1) },
  V1x: { lay: 2, run: (t, a) => Ut(t, a, !0) },
  F1: { lay: 2, run: (t, a) => Ca(t, a, 5 + Math.floor(4 * a.r()), 0.33, 0.55) },
  A1: { lay: 1 },
  A2: { lay: 1 },
  A3: {
    lay: 1,
    run(t, a) {
      const s = V(t, a, "selkath", "sel", 40 + a.r() * 240, { rnd: pt(a) }), o = pt(a);
      let n = s.x, e = 1, c = 0, l = 1, i = -99;
      return (r, d) => {
        const u = t.gait("selkath", s.id);
        if (c > 0) {
          c -= d, s.dir = l;
          return;
        }
        const F = t.env.pointer();
        if (F && F.active && t.t - i >= 20 && o() < 0.03 * t.lat.Q * d) {
          i = t.t, c = 0.8, l = F.x < s.x ? -1 : 1;
          return;
        }
        if (e > 0) {
          e -= d;
          return;
        }
        const f = n - s.x;
        if (Math.abs(f) < 1) {
          do
            n = 12 + a.r() * 296;
          while (Math.abs(n - s.x) < 40);
          e = (1 + a.r() * 2) * u.linger + (a.r() < u.hesitate ? 0.4 + 0.8 * a.r() : 0);
          return;
        }
        t.walk(s, Math.sign(f) * Math.min(Math.abs(f), u.speed * d), d, "selkath");
      };
    }
  },
  V2: {
    lay: 2,
    run(t, a) {
      const s = a.e.duration, o = a.e.variant.side, n = a.r() < 0.5 ? 2 : 3, [e, c] = st(K.band), l = 2 + 2 * a.r(), i = _(140 / (0.78 * s - l), 5, 8), r = J - 70 * o, d = J + 70 * o, u = Array.from({ length: n }, () => ({ xp: J + o * (-10 + 20 * a.r()), t2: l + a.r(), yc: O(e, c, 0.3 + 0.4 * a.r()), ph: a.r() * 6 }));
      return (F) => {
        const f = F * s;
        for (const h of u) {
          if (!h.a) {
            for (let x = 0; x < 5 && !h.a; x++) {
              const B = r + o * x * 6, P = h.yc + 3 * Math.sin(B * 0.07 + h.ph), E = Math.abs(h.xp - B), M = Math.abs(d - h.xp), W = Math.max(i, (E + M) / (s - f - h.t2));
              s - f - h.t2 < 0 || W > 8 || Ct(t, B, P, "firaxa harvester") || (h.a = t.add(a, Y("harvester", "selw", B, P, t.nid(), { alpha: 0, dir: o, z: 1 })), h.xs = B, h.off = f, h.t1 = E / W, h.t2 += h.t1, h.t3 = h.t2 + M / W);
            }
            if (!h.a) continue;
          }
          const p = f - h.off, H = p < h.t1 ? O(h.xs, h.xp, _(p / h.t1, 0, 1)) : p < h.t2 ? h.xp + o * (p - h.t1) * 0.3 : O(h.xp + o * (h.t2 - h.t1) * 0.3, d, _((p - h.t2) / (h.t3 - h.t2), 0, 1));
          h.a.x = H, h.a.y = h.yc + 3 * Math.sin(H * 0.07 + h.ph), h.a.fr = Math.floor(f * 1.6) & 1, h.a.alpha = 0.5 * Math.min(m(p, 0, 2), 1 - m(p, h.t3 - 2, h.t3));
        }
      };
    }
  },
  A4: {
    lay: 1,
    ax: K.stack + 10,
    run(t) {
      const a = [[132, 2], [139, 2], [146, 2], [125, 0], [125, 1], [118, 0], [118, 1], [125, 2]];
      return (s) => {
        const o = Math.floor(s * 9), n = 1 - m(s, 0.92, 1);
        for (let e = 0; e < Math.min(o, a.length); e++) {
          const c = (e + 1) / 9, l = 1 - m(s, c, c + 0.025);
          kt(t, a[e][0], G - 7 * (a[e][1] + 1) - l * 8, n * (1 - l * 0.6), Math.floor(t.t * 2 + e) & 1);
        }
        t.k.port = Math.floor(s * 9) & 1 ? 1 : 0;
      };
    }
  },
  A5: { lay: 1, run: (t, a) => Wt(t, a, a.r() < 0.5 ? 2 : 3, K.dc, K.bay[mt(a)], k.amber, !0, 2.4) },
  A6: { lay: 1, run: (t, a) => Wt(t, a, a.r() < 0.5 ? 2 : 3, K.dc, K.bay[3], k.mag, !0, 2.4) },
  D1: {
    lay: 1,
    run(t, a) {
      a.hold = 3;
      const s = a.e.duration, o = Math.floor(a.r() * 3), n = Ht(t, a, K.bay[mt(a)], o), e = 1 + a.hold / s;
      return (c) => {
        n.pos(c, 0, 0.5), n.a.alpha = m(c, 0, 0.04) * (1 - m(c, e - 0.2, e)), c < 0.5 && t.put(C.lamp, n.a.x, n.a.y + et[o] + 1, 1, 0, 0, k.cyan), t.k.fee = jt(t, a);
      };
    }
  },
  D2: {
    lay: 1,
    run(t, a) {
      const s = a.e.variant.side, o = a.r() < 0.4, n = K.bay[o ? 3 : Math.min(2, Math.floor(a.e.variant.u * 3))], e = Math.floor(a.r() * 3), c = Lt(t, a, n, G - et[e], e, { alpha: 0, sp: (o ? "shipm" : "ship") + e }), l = t.mark(a, "liftoff");
      return (i) => {
        const r = m(i, l, 0.92);
        c.alpha = m(i, 0, 0.06), c.x = n + s * 34 * r * r, c.y = O(G - et[e], -50, r * r), c.dir = s > 0 ? 1 : -1, kt(t, c.x - 3, c.y - 5, c.alpha), kt(t, c.x + 3, c.y - 5, c.alpha), r > 0 && r < 1 && t.put(C.lamp, c.x, c.y + et[e] + 1, 1, 0, 0, o ? k.mag : k.cyan);
      };
    }
  },
  F2: {
    lay: 2,
    run(t, a) {
      const s = a.e.variant.side, [o, n] = st(K.cl), e = [0, 1, 2, 3].map(() => o + a.r() * (n - o)), c = s > 0 ? -34 : 354, l = s > 0 ? 354 : -34, i = Math.abs(l - c), r = (x) => [O(c, l, x), wt(e[0], e[1], e[2], e[3], x) + 2 * Math.sin(x * 9)], d = _(t.t - a.e.startAt, 0, a.e.duration) / a.e.duration, [u, F] = r(d), f = 0.85 + 0.3 * t.lat.E, h = Math.max(15.5 * f, i / a.e.duration * 1.12), p = nt(t, a, u, F, { mode: w.seek | w.avoid | w.ptr, vmax: h / f, fmax: 14, alpha: 0.5, dir: s, vx: s * h, lo: N + 3, hi: n + 10 }), H = [N + 3, n + 10];
      return (x, B) => {
        const [P, E] = r(_(x + 8 / i, 0, 1.2));
        p.tx = P, p.ty = E, t.group([p], B, H), ot(p, B), p.alpha = 0.5 * rt(p.x);
      };
    }
  },
  A7: {
    lay: 1,
    run(t, a) {
      a.hold = 6;
      const s = a.e.duration, o = a.r() < 0.5, n = o ? k.mag : k.amber, e = K.bay[o ? 3 : mt(a)], c = V(t, a, "crew", "suit", K.dc - 70, { acc: n }), l = V(t, a, "selkath", "sel", K.dc - 2, { dir: -1 }), i = V(t, a, "loader", "suit", K.dc, { acc: n, alpha: 0 }), r = t.mark(a, "tick"), d = Et(K.dc, e, r * s + 0.8, s + a.hold, t.gait("loader", i.id).speed, !1);
      return (u, F) => {
        const f = u * s, h = r * s;
        at(t, c, R(f, [0, K.dc - 70, 0.3 * s, K.dc - 22, h + 0.8, K.dc - 22, h + 2.6, K.dc - 40]), F, "suit"), f > h ? c.dir = -1 : c.dir = 1, f > 0.25 * s && f < h + 0.2 && t.put(C.card, c.x + 5, G - 24, f > h ? 1 : 0.7), f >= h && t.put(C.tick, l.x - 2, G - 30, m(f, h, h + 0.15) * (1 - m(f, h + 1.6, h + 2.4)));
        const p = It(d, f);
        at(t, i, p.x, F, "loader"), i.alpha = p.o, i.carry = p.c && p.o > 0.1 ? 1 : 0;
      };
    }
  },
  S1: {
    lay: 3,
    run(t, a) {
      const s = t.add(a, Y("sub", "sub", K.sbx, N + 3, t.nid(), { alpha: 0, z: 2 }));
      return (o, n) => {
        const e = O(o, q(o), 0.7), c = wt(K.sbx, 100, 215, K.hatch - 6, e), l = wt(N + 3, 130, 70, T - 18, e);
        s.vx = (c - s.x) / n, s.vy = (l - s.y) / n, s.x = c, s.y = l, s.dir = s.vx < 0 ? -1 : 1, s.alpha = m(o, 0, 0.05) * (1 - m(o, 0.94, 1)), t.k.mon = Math.abs(c - 156) < 26 ? Math.floor(t.t * 4) & 1 : 0;
      };
    }
  },
  S2: {
    lay: 2,
    run(t, a) {
      const s = a.e.duration, o = [0, 1, 2].map((r) => {
        const d = V(t, a, "crew", "suit", 262 - r * 6, { y: T, alpha: 0 });
        return { a: d, legs: Et(262 - r * 6, 232 - r * 6, r * 0.9, s * 1.6, t.gait("suit", d.id).speed * 0.8, !0) };
      }), [n, e] = [T - 52, T - 3], c = Array.from(
        { length: 5 },
        (r, d) => nt(t, a, 250 + (a.r() - 0.5) * 60, n + a.r() * (e - n), {
          mode: w.orbit | w.sep | w.avoid | w.ptr,
          vmax: 10,
          r: 20 + d % 2 * 4,
          lo: n,
          hi: e,
          alpha: 0,
          sc: 0.75,
          gid: a.e.uid
        })
      ), l = t.mark(a, "flash");
      let i = 0;
      return (r, d) => {
        const u = r * s;
        let F = 0;
        for (const h of o) {
          const p = It(h.legs, u, !1);
          at(t, h.a, p.x, d, "suit"), h.a.alpha = m(u, 0, 1) * (1 - m(r, 0.95, 1)), F += h.a.x;
        }
        F /= o.length;
        const f = o[0].a;
        r >= l && r < l + 0.3 / s && t.put(C.flash, f.x + f.dir * 9, T - 12, 5, 1, 0, k.white), i === 0 && r >= l && (i = 2), i > 0 && (i -= d);
        for (const h of c) {
          h.cx = F, h.cy = T - 28;
          const p = r >= l && i > 0;
          h.mode = p ? w.flee | w.avoid : w.orbit | w.sep | w.avoid | w.ptr, h.fmax = p ? 18 : 6, h.vmax = p ? 16 : 10;
        }
        t.group(c, d, [n, e]);
        for (const h of c)
          ot(h, d), h.tm += d, h.alpha = 0.55 * m(h.tm, 0, 1.2) * (1 - m(r, 0.94, 1));
      };
    }
  },
  S3: {
    lay: 2,
    ax: K.panel,
    run(t) {
      return (a) => {
        t.k.ga = m(a, 0.1, 0.5) * 0.85 - m(a, 0.6, 0.9) * 0.3, t.k.gb = m(a, 0.2, 0.65) * 0.7 - m(a, 0.65, 0.9) * 0.25, t.k.pod = 0.5 + 0.5 * Math.sin(a * 18);
      };
    }
  },
  D3: {
    lay: 1,
    run(t, a) {
      const s = a.e.variant.side, o = t.add(a, Y("ship", "speeder", 0, N - 7, t.nid(), { z: 3, alpha: 0 }));
      return (n) => {
        const e = n * n * 0.35 + n * 0.65;
        o.x = s > 0 ? O(-40, 360, e) : O(360, -40, e), o.y = N - 7 + Math.sin(n * 40) * 0.8, o.dir = s > 0 ? 1 : -1, o.alpha = rt(o.x);
        for (let c = 1; c < 5; c++) t.put(C.dust, o.x - o.dir * c * 5, N - 3 + (c & 1), 0.5 / c, 1, 0, k.cyan);
      };
    }
  },
  F3: {
    lay: 2,
    run(t, a) {
      const s = a.e.duration, o = a.e.variant.side, n = N + Jt * (0.25 + 0.12 * a.r()), e = o > 0 ? -60 : 380, c = o > 0 ? 64 : 256, l = t.add(a, Y("droid", "droid", e, n, t.nid(), { z: 2, alpha: 0 })), [i, r] = st(K.sch), d = t.marks(a, "chase1").concat(t.marks(a, "chase2")), u = Array.from(
        { length: 4 },
        (F, f) => nt(t, a, o > 0 ? 250 + f * 14 : 70 - f * 14, i + a.r() * (r - i), {
          mode: w.seek | w.sep | w.avoid,
          vmax: 14,
          fmax: 10,
          alpha: 0,
          sc: 0.7,
          gid: a.e.uid
        })
      );
      return (F, f) => {
        const h = F * s, p = R(h, [0, e, 0.28 * s, c, 0.46 * s, c + o * 6, 0.52 * s, c, 0.84 * s, e]);
        l.vx = (p - l.x) / f, l.x = p, l.y = n + Math.sin(h * 3) * 1.5, l.dir = o > 0 ? 1 : -1, l.alpha = rt(l.x) * 0.9, l.fr = Math.floor(h * 6) & 1;
        const H = F > 0.3 && F < 0.86;
        for (const x of u)
          x.tm += f, x.mode = H && Math.hypot(x.x - l.x, x.y - l.y) > 14 ? w.seek | w.sep | w.avoid : w.wander | w.sep | w.avoid | w.band, x.lo = i, x.hi = r, x.tid = H ? l.id : -1, x.tx = l.x, x.ty = l.y, x.alpha = 0.5 * m(x.tm, 0, 1.2) * (1 - m(F, 0.92, 1)) * rt(x.x);
        t.group(u, f, [i, r]);
        for (const x of u) ot(x, f);
        for (let x = 0; x < d.length; x++)
          if (Math.abs(F - d[x]) < 0.4 / s) {
            t.put(C.lamp, l.x, l.y - 4, 1, 0, 0, k.amber);
            break;
          }
      };
    }
  },
  C1: {
    lay: 1,
    run(t, a) {
      const s = a.e.duration, o = K.gap, n = V(t, a, "crew", "suit", 274, { acc: k.amber, alpha: 0 }), e = V(t, a, "crew", "suit", 304, { acc: k.mag, alpha: 0, dir: -1 }), c = [0, 1].map((i) => V(t, a, "selkath", "sel", K.off + 4 - i * 8, { alpha: 0 })), l = t.mark(a, "security") * s;
      return (i, r) => {
        const d = i * s, u = m(d, 0.84 * s, 0.96 * s);
        at(t, n, R(d, [0, 274, 0.16 * s, o - 7, l + 0.3, o - 7, l + 1.4, o - 13, 0.84 * s, o - 13, 0.96 * s, 274]), r, "suit"), at(t, e, R(d, [0, 304, 0.16 * s, o + 7, l + 0.3, o + 7, l + 1.4, o + 13, 0.84 * s, o + 13, 0.96 * s, 304]), r, "suit"), n.dir = d < 0.84 * s ? 1 : -1, e.dir = d < 0.84 * s ? -1 : 1, n.alpha = m(d, 0, 0.8) * (1 - m(u, 0.8, 1)), e.alpha = m(d, 0, 0.8) * (1 - m(u, 0.8, 1));
        for (let F = 0; F < 2; F++) {
          const f = c[F];
          at(t, f, R(d, [0, K.off + 4 - F * 8, l - 2.6, K.off + 4 - F * 8, l, o - 24 - F * 10, 0.86 * s, o - 24 - F * 10, 0.97 * s, K.off]), r, "selkath"), f.dir = d < 0.86 * s ? 1 : -1, f.alpha = m(d, l - 2.6, l - 2.2) * (1 - m(d, 0.95 * s, s));
        }
        t.k.cam = 1;
      };
    }
  },
  D4: {
    lay: 1,
    ax: 160,
    run(t, a) {
      const s = Array.from({ length: 10 }, (n, e) => 22 + e * 30), o = t.add(a, Y("ship", "racer", -10, N - 4, t.nid(), { z: 3, alpha: 0 }));
      return (n, e) => {
        const c = n < 0.5 ? n / 0.5 : (n - 0.5) / 0.5, l = n < 0.5 ? 1 : -1, i = l > 0 ? O(-10, 330, c) : O(330, -10, c);
        o.vx = (i - o.x) / e, o.x = i, o.y = N - 4 + Math.sin(i * 0.2) * 1.2, o.dir = l, o.alpha = m(n, 0, 0.03) * (1 - m(n, 0.94, 1));
        for (let r = 0; r < s.length; r++) {
          const d = s[r];
          let u = n >= 0.5 || i > d ? 0.9 : 0.15;
          n >= 0.5 && Math.abs(i - d) < 14 && (u = 1), n > 0.94 && (u = Math.floor(t.t * 8) & 1 ? 1 : 0.25), t.put(C.lamp, d, N + 1, u, 0, 0, r & 1 ? k.amber : k.cyan);
        }
      };
    }
  },
  V3: {
    lay: 2,
    run(t, a) {
      const s = a.e.variant.side, o = Tt(t, a, { x: s > 0 ? 82 : 238, y: St - 4, alpha: 0, dir: s > 0 ? 1 : -1, sc: 3.4 });
      return (n) => {
        o.alpha = (0.5 + 0.08 * Math.sin(n * 16)) * Math.min(m(n, 0, 0.2), 1 - m(n, 0.8, 1));
      };
    }
  },
  F4: {
    lay: 2,
    run(t, a) {
      const [s, o] = [T - 60, T - 3], n = [0, 1].map(yt), e = Array.from(
        { length: 6 },
        (c, l) => nt(t, a, n[l & 1] + (a.r() - 0.5) * 50, s + a.r() * (o - s), {
          mode: w.orbit | w.sep | w.avoid | w.ptr,
          vmax: 10,
          r: 22 + (a.r() - 0.5) * 12,
          lo: s,
          hi: o,
          alpha: 0,
          sc: 0.75,
          gid: a.e.uid + (l & 1) * 0.5,
          cx: n[l & 1],
          cy: T - 31
        })
      );
      return (c, l) => {
        t.group(e, l, [s, o]);
        for (const i of e)
          ot(i, l), i.tm += l, i.alpha = 0.55 * m(i.tm, 0, 1.5) * (1 - m(c, 0.9, 1));
        t.k.pod = 0.5 + 0.5 * Math.sin(c * 20);
      };
    }
  },
  S4: {
    lay: 2,
    ax: K.h1 + 20,
    run(t, a) {
      const s = K.h1 + 20, o = V(t, a, "crew", "suit", s, { y: T, alpha: 0, dir: 1 }), [n, e] = [T - 60, T - 10], c = Array.from(
        { length: 5 },
        () => nt(t, a, s + 36 + a.r() * 40, n + a.r() * (e - n), {
          mode: w.seek | w.sep | w.avoid,
          vmax: 9,
          alpha: 0,
          sc: 0.75,
          gid: a.e.uid,
          lo: n,
          hi: e
        })
      ), l = t.mark(a, "pulse");
      let i = -1;
      return (r, d) => {
        o.alpha = m(r, 0, 0.05) * (1 - m(r, 0.96, 1)), i < 0 && r >= l && (i = 0), i >= 0 && (i += d);
        for (const u of c) {
          u.tm += d, u.tx = s + 14, u.ty = T - 24;
          const F = Math.hypot(u.x - s, u.y - (T - 12)), f = 60 * Math.min(i, 1), h = i >= 0 && F < f + 6 && i < 1.8;
          u.mode = h ? w.flee | w.avoid : i > 1.8 ? w.wander | w.sep | w.avoid | w.band : w.seek | w.arrive | w.sep | w.avoid, u.cx = s, u.cy = T - 12, u.fmax = h ? 18 : 6, u.vmax = h ? 20 * (1 - F / 90 + 0.3) : 9, u.alpha = 0.55 * m(u.tm, 0, 1.2) * (1 - m(r, 0.9, 1));
        }
        t.group(c, d, [n, e]);
        for (const u of c) ot(u, d);
        i >= 0 && (t.put(C.ring, s, T - 12, 60 * Math.min(i, 1), 0.7 * (1 - m(i, 0.5, 1.1)), 0, k.cyan), i > 0.35 && t.put(C.ring, s, T - 12, 60 * Math.min(i - 0.35, 1), 0.35 * (1 - m(i - 0.35, 0.5, 1.1)), 0, k.cyan));
      };
    }
  },
  A8: {
    lay: 1,
    run(t, a) {
      const s = a.e.duration, o = a.e.variant.side, n = 264, e = Lt(t, a, n + o * 50, G - 16, 2, { alpha: 0, dir: o > 0 ? -1 : 1 }), c = [0, 1].map((l) => V(t, a, "selkath", "sel", K.off + 6 - l * 9, { alpha: 0 }));
      return (l, i) => {
        const r = l * s, d = m(l, 0, 0.2);
        e.x = O(n + o * 50, n, q(d)) + o * 60 * m(l, 0.86, 1), e.y = G - 6 - 12 * (1 - q(m(l, 0, 0.2))) - 2 * Math.sin(r * 2) * (1 - d * 0.6), e.alpha = m(l, 0, 0.05) * (1 - m(l, 0.95, 1));
        for (let u = 0; u < 2; u++) {
          const F = c[u];
          at(t, F, R(r, [0, K.off + 6 - u * 9, 0.18 * s, K.off + 6 - u * 9, 0.4 * s, n - 16 - u * 9, 0.62 * s, n - 16 - u * 9, 0.9 * s, K.off]), i, "selkath"), F.dir = r < 0.62 * s ? 1 : -1, F.alpha = m(l, 0.16, 0.2) * (1 - m(l, 0.94, 1));
        }
        l > 0.45 && l < 0.9 && kt(t, c[0].x + c[0].dir * 7, G - 12, c[0].alpha);
      };
    }
  },
  D5: {
    lay: 1,
    run(t, a) {
      const s = a.e.duration, o = a.e.variant.side, n = K.bay[3], e = Ht(t, a, n, 1), c = t.mark(a, "landed"), l = V(t, a, "crew", "cloak", n, { alpha: 0 }), i = t.add(a, Y("ship", "speeder", n - 24, G - 5, t.nid(), { z: 3, alpha: 0 }));
      return e.a.sp = "ship1d", (r, d) => {
        const u = r * s;
        e.pos(r, 0, c), e.a.alpha = m(r, 0, 0.04) * (1 - m(r, 0.78, 0.88)), r < c && t.put(C.lamp, e.a.x, e.a.y + et[1] + 1, 1, 0, 0, k.mag);
        const F = c * s + 1;
        at(t, l, R(u, [0, n, F, n, F + 0.2 * s, n - 22]), d, "suit"), l.dir = -1, l.alpha = m(u, F, F + 0.6) * (1 - m(u, F + 0.2 * s, F + 0.2 * s + 0.8)), i.alpha = m(r, 0.1, 0.2);
        const f = m(r, 0.62, 0.97);
        i.x = n - 24 + o * O(0, 380, f * f), i.y = O(G - 5, N - 7, q(m(f, 0, 0.15))), i.dir = o > 0 ? 1 : -1, i.alpha *= rt(i.x);
      };
    }
  },
  C2: {
    lay: 1,
    ax: K.ch,
    run(t, a) {
      const s = a.e.state === "T3" ? 2 : a.e.state[0] === "T" ? 1 : 0, o = t.mark(a, "verdict");
      return (n) => {
        t.k.hall = m(n, 0, 0.12) * (1 - m(n, 0.9, 1)), t.k.vd = n >= o ? s : 0;
        for (let e = 0; e < 5; e++) {
          const c = 0.1 + e * 0.045;
          t.put(C.judge, K.ch - 16 + e * 8, G - 15, m(n, c, c + 0.04) * (1 - m(n, 0.9, 0.97)));
        }
      };
    }
  },
  F5: {
    lay: 2,
    run(t, a) {
      if (t.env.state === "R1") return;
      const s = a.e.duration, o = a.e.variant.side, [n, e] = st(K.sch), c = (n + e) / 2, l = Y("selkath", "selw", 0, c, t.nid(), { alpha: 0, dir: o, z: 1 }), i = J - o * 70, r = J + o * 70, d = Array.from(
        { length: 8 },
        () => nt(t, a, J + (a.r() - 0.5) * 80, n + a.r() * (e - n), { alpha: 0, sc: 0.7, vx: -o * 3 })
      );
      return (u, F) => {
        const f = m(u, 0.04, 0.96);
        l.x = O(i, r, f), l.y = c + 2 * Math.sin(f * 14), l.fr = Math.floor(u * s * 1.6) & 1, !l.ru && !Ct(t, l.x, l.y, "firaxa harvester") && t.add(a, l), l.alpha = 0.8 * Math.min(m(u, 0, 0.12), 1 - m(u, 0.88, 1)), t.group(d, F, [n, e]);
        for (const h of d)
          ot(h, F), h.tm += F, h.alpha = 0.5 * m(h.tm, 0, 1.5) * (1 - m(u, 0.92, 1)) * rt(h.x);
      };
    }
  },
  S5: {
    lay: 2,
    ax: K.h2 + 26,
    run(t) {
      const a = K.h2 + 26;
      return (s) => {
        const o = m(s, 0.15, 0.75);
        t.k.pod = 0.5 + 0.5 * Math.sin(s * 30);
        for (let n = 0; n < 5; n++) {
          const e = 7 + n % 2 * 2, c = Math.round(o * (6 + n % 3 * 2));
          t.put(C.rect, a + n * 5 - 10, T - c, e - 2, c, 1, "#46606b"), t.put(C.rect, a + n * 5 - 10, T - c, e - 2, 1, 1, "#6f8c97");
        }
        for (let n = 0; n < 6; n++) {
          const e = (s * 3 + n / 6) % 1;
          t.put(C.dust, a - 6 + n * 4 + Math.sin(e * 6 + n) * 2, T - 4 - e * 14, 0.4 * (1 - e) * Math.min(1, s * 6) * (1 - m(s, 0.85, 1)), 1, 0, "#7d97a1");
        }
      };
    }
  },
  "R1-a": {
    lay: 2,
    run(t, a) {
      const s = a.e.duration, o = a.e.variant.side, n = yt(o > 0 ? 1 : 0), e = T - 10, c = n > J ? 1 : -1, l = Tt(t, a, { alpha: 0, dir: -c }), [i, r] = [t.mark(a, "ram", 0), t.mark(a, "ram", 1)], d = n + c * 30;
      return (u) => {
        l.alpha = 0.85 * Math.min(m(u, 0, 0.1), 1 - m(u, 0.9, 1));
        const F = [0, n + c * 150, i, d, i + 0.17, n + c * 90, r, d, 1, n + c * 130], f = [0, St + 24, i, e, i + 0.17, e + 12, r, e, 1, St + 34];
        l.x = R(u, F), l.y = R(u, f);
        const h = (p) => Math.max(0, 1 - Math.abs(u - p) * s * 1.8) * (u >= p ? 1 : 0.4);
        t.k.shake = Math.max(h(i), h(r)), t.k.w0 = 1 - 0.7 * t.k.shake, t.k.w1 = 1 - 0.7 * t.k.shake, t.k.w2 = 1 - 0.7 * t.k.shake;
      };
    }
  },
  "R1-b": {
    lay: 2,
    ax: 160,
    run(t, a) {
      const s = t.mark(a, "scream");
      return (o) => {
        const n = Math.max(0, 1 - Math.abs(o - s - 0.1) * 5);
        t.k.tint = n, t.k.w0 = t.k.w1 = t.k.w2 = 1 + 2.5 * n;
      };
    }
  },
  "R1-c": {
    lay: 2,
    run(t, a) {
      const [s, o] = [T - 62, T - 3], n = Array.from(
        { length: 14 },
        (e, c) => nt(t, a, yt(c & 1) + (a.r() - 0.5) * 60, s + a.r() * (o - s), {
          mode: w.orbit | w.sep | w.avoid | w.ptr,
          vmax: 16,
          fmax: 9,
          r: 22 + (a.r() - 0.5) * 12,
          lo: s,
          hi: o,
          alpha: 0,
          sc: 0.8,
          gid: a.e.uid + (c & 1) * 0.5,
          cx: yt(c & 1),
          cy: T - 32
        })
      );
      return (e, c) => {
        t.group(n, c, [s, o]);
        for (const l of n)
          ot(l, c), l.tm += c, l.alpha = 0.6 * m(l.tm, 0, 1.5) * (1 - m(e, 0.92, 1));
      };
    }
  },
  "R1-d": {
    lay: 2,
    ax: K.st[0],
    run(t, a) {
      const s = a.e.duration, o = t.marks(a, "dark"), n = t.add(a, Y("droid", "droid", K.st[0] - 22, T - 8, t.nid(), { alpha: 0, z: 2 }));
      let e = 0, c = 3;
      const l = pt(a);
      return (i, r) => {
        const d = 1 - m(i, 0.94, 1);
        t.k.w0 = 1 - q(m(i, o[0], o[0] + 0.03)) * d, t.k.w1 = 1 - q(m(i, o[1], o[1] + 0.03)) * d, t.k.w2 = 1 - q(m(i, o[2], o[2] + 0.03)) * d, n.alpha = m(i, 0, 0.06) * (1 - m(i, 0.94, 1)), l() < r * 2 && (c = -c * (0.6 + l())), e += c * r, t.k.spin = e, n.x = K.st[0] - 22 + Math.sin(i * s * 0.9) * 3;
      };
    }
  },
  "R1-e": {
    lay: 2,
    ax: K.st[2],
    run(t, a) {
      const s = pt(a);
      let o = 0, n = 0.3;
      return (e, c) => {
        n -= c, n <= 0 && (o = 1 - o, n = o ? 0.15 + s() * 0.35 : 0.2 + s() * 0.8), t.k.ctl = o * Math.min(m(e, 0, 0.08), 1 - m(e, 0.92, 1));
      };
    }
  },
  "R1-f": {
    lay: 2,
    ax: K.st[1],
    run(t) {
      return (a) => {
        const s = Math.min(m(a, 0, 0.12), 1 - m(a, 0.88, 1));
        for (let o = 0; o < 2; o++) {
          const n = (a * 1.4 + o * 0.5) % 1;
          t.put(C.rect, K.st[1] - 5 + n * 8, T - 13 + (o ? 1 : 0), 3, 5 - o, s, k.void);
        }
      };
    }
  },
  "R1-g": {
    lay: 2,
    run(t, a) {
      const s = a.e.variant.side, o = t.add(a, Y("sub", "sub", K.hatch, T - 16, t.nid(), { alpha: 0, z: 2, dir: -1 })), n = t.mark(a, "lightsOut");
      return (e, c) => {
        const l = R(e, [0, K.hatch, 0.5, K.hatch - 70 - s * 6, 1, K.hatch - 108]), i = R(e, [0, T - 16, 0.5, T - 52, 1, T - 40]);
        o.vx = (l - o.x) / c, o.x = l, o.y = i, o.dir = -1, o.lit = e < n ? 1 : 0, o.alpha = m(e, 0, 0.06) * (e < n ? 1 : 0.7 - 0.7 * m(e, n + 0.2, 1)), e >= n && e < n + 0.18 && t.put(C.flash, 322, T - 34, 3 + 6 * m(e, n, n + 0.05), 0.5 * (1 - m(e, n + 0.05, n + 0.18)), 0, k.white);
      };
    }
  },
  "R2-a": {
    lay: 2,
    ax: K.h2,
    run(t, a) {
      const s = t.mark(a, "flash");
      return (o) => {
        if (t.open = o, t.k.pod = o < s ? 0.5 + 0.5 * Math.sin(o * o * 220) : 0, o >= s && o < s + 0.18) {
          const n = m(o, s, s + 0.18);
          t.put(C.flash, K.h2, T - 12, 6 + 24 * n, 0.55 * (1 - n), 0, "#ffd9a0"), t.put(C.ring, K.h2, T - 10, 8 + 46 * n, 0.3 * (1 - n), 0, k.amber);
        }
      };
    }
  },
  "R2-b": {
    lay: 2,
    run(t, a) {
      const s = a.e.variant.side, o = Tt(t, a, { alpha: 0, dir: s, sc: 3, mask: 0.55, x: s > 0 ? 60 : 262 });
      return (n) => {
        o.alpha = 0.55 * Math.min(m(n, 0, 0.15), 1 - m(n, 0.8, 1)), o.y = O(T - 12, St + 30, q(n)), o.x = (s > 0 ? 60 : 262) + s * 14 * n, o.fr = Math.floor(n * 8) & 1;
      };
    }
  },
  "R2-c": {
    lay: 3,
    run(t, a) {
      const s = t.mark(a, "ring"), o = V(t, a, "selkath", "sel", K.con - 7, { dir: 1, alpha: 0 });
      return (n) => {
        if (o.alpha = m(n, 0, 0.1) * (1 - m(n, 0.92, 1)), t.k.cons = 1, n >= s && n < s + 0.45) {
          const e = (n - s) / 0.45;
          t.put(C.ring, J, T - 3, 70 * e, 0.45 * (1 - e), 0, k.cyan), t.put(C.ring, K.con, G - 11, 1 + 3.5 * e, 0.9, 0, k.phos);
        }
      };
    }
  },
  "R2-d": {
    lay: 1,
    ax: K.dc,
    run(t, a) {
      const s = t.mark(a, "doors"), o = [0, 1].map((n) => V(t, a, "loader", "suit", K.dc - 14 - n * 11, { acc: n ? k.mag : k.amber, alpha: 0 }));
      return (n) => {
        t.k.door = m(n, s, s + 0.06) * (1 - m(n, 0.84, 0.92));
        for (let e = 0; e < 2; e++)
          o[e].alpha = m(n, 0.05 + e * 0.04, 0.1 + e * 0.04) * (1 - m(n, 0.93, 1)), o[e].dir = Math.floor(n * 6 + e) & 1 ? 1 : -1;
      };
    }
  },
  "R3-a": {
    lay: 2,
    ax: K.h2,
    run(t) {
      return (a) => {
        t.open = a;
        for (let s = 0; s < 9; s++) {
          const o = m(a, s * 0.05, s * 0.05 + 0.5);
          o <= 0 || o >= 1 || t.put(C.dust, O(K.h2 - 6, J + 2, o), T - 14 + 8 * o + Math.sin(o * 5 + s) * 2, 0.8 * Math.sin(o * Math.PI), 2 + s % 3, 0, k.void);
        }
      };
    }
  },
  "R3-b": {
    lay: 1,
    run(t, a) {
      const s = a.e.variant.side, o = K.bay[mt(a)], n = Math.floor(a.r() * 3), e = Ht(t, a, o, n);
      return (c) => {
        const l = m(c, 0.55, 0.95);
        e.pos(Math.min(c, 0.45), 0, 0.45), c > 0.55 && (e.a.x = o + s * 34 * l * l, e.a.y = O(G - et[n], -50, l * l)), e.a.alpha = m(c, 0, 0.04), (c < 0.45 || l > 0 && l < 1) && t.put(C.lamp, e.a.x, e.a.y + et[n] + 1, 1, 0, 0, k.cyan);
      };
    }
  },
  "R3-c": { lay: 1, run: (t, a) => Wt(t, a, 2, K.pk, K.bay[mt(a)], k.amber, !1, 3) },
  "R3-d": {
    lay: 1,
    ax: 205,
    run(t, a) {
      return () => {
        t.k.fee = jt(t, a);
      };
    }
  },
  "R3-e": {
    lay: 1,
    run(t, a) {
      const s = a.e.duration, o = a.e.variant.side, n = [0, 1].map((l) => V(t, a, "selkath", "sel", 90 + l * 70 + a.r() * 20, { alpha: 0, dir: o })), e = [0, 1].map((l) => V(t, a, "crew", "suit", o > 0 ? -6 - l * 14 : 326 + l * 14, { acc: l ? k.mag : k.amber, alpha: 0 })), c = [0, 0];
      return (l, i) => {
        const r = l * s;
        for (let d = 0; d < 2; d++) {
          const u = e[d];
          at(t, u, o > 0 ? O(-6 - d * 14, 326, m(r, 0.4, s - 0.4)) : O(326 + d * 14, -6, m(r, 0.4, s - 0.4)), i, "suit"), u.dir = o, u.alpha = m(r, 0, 0.5) * (1 - m(r, s - 0.5, s));
        }
        for (let d = 0; d < 2; d++) {
          const u = n[d];
          u.alpha = m(l, 0, 0.08) * (1 - m(l, 0.94, 1));
          const F = Math.abs(e[0].x - u.x), f = Math.abs(e[1].x - u.x);
          F < 30 || f < 30 ? c[d] = 2 : c[d] = Math.max(0, c[d] - i), c[d] > 0 && (u.dir = (f < F ? e[1].x : e[0].x) < u.x ? 1 : -1);
        }
      };
    }
  },
  "T1-a": {
    lay: 1,
    run(t, a) {
      const s = t.mark(a, "token"), o = V(t, a, "selkath", "sel", K.dc - 12, { dir: 1, alpha: 0 }), n = K.bay[3];
      return (e) => {
        o.alpha = m(e, 0, 0.06) * (1 - m(e, 0.94, 1));
        const c = m(e, 0.1, s);
        if (e > 0.1 && e <= s + 0.04) {
          const l = O(n - 6, K.dc - 7, c);
          t.put(C.token, l, G - 10 - 4 * Math.sin(c * Math.PI), 1 - m(e, s, s + 0.04), Math.floor(t.t * 6) & 1);
        }
      };
    }
  }
}, Mt = 1 / 60, Ea = 16, $t = (t, a) => ct(oa((na(t, "motion") ^ Math.imul(a, 2654435761)) >>> 0));
function ta(t, a, s, o) {
  const n = (f) => (la(f), t.state === "R2" && (f.wreck = m(r.open, 0.3, 0.7)), t.state === "R3" && (f.dark = r.open), f), e = { state: t.state, bandY: [0, 0], pointer: null, T: 0, mE: 1 }, c = { state: t.state, frameW: K.W, frameH: K.H, ventX: K.vx, wl: K.wl, fl: K.fl };
  let l = 0, i = !1;
  const r = {
    env: t,
    t: -1,
    steps: 0,
    idle: 1,
    open: t.state === "R2" || t.state === "R3" ? t.reduced() ? 1 : 0 : 1,
    lat: t.lat(),
    actors: [],
    parts: [],
    fx: [],
    nfx: 0,
    k: ca(),
    runs: /* @__PURE__ */ new Map(),
    nid: () => l++,
    add(f, h) {
      return h.ru = f.e.uid, f.own.push(h), r.actors.push(h), h;
    },
    put(f, h, p, H = 0, x = 0, B = 0, P = "") {
      let E = r.fx[r.nfx++];
      E ? (E.t = f, E.x = h, E.y = p, E.a = H, E.b = x, E.c = B, E.col = P) : r.fx.push(E = { t: f, x: h, y: p, a: H, b: x, c: B, col: P });
    },
    group(f, h, p) {
      e.bandY[0] = p[0], e.bandY[1] = p[1], e.pointer = t.pointer(), e.T = r.lat.T, e.mE = 0.85 + 0.3 * r.lat.E;
      for (let H = 0; H < f.length; H++) {
        const x = f[H];
        x.dead || (x.kind === "firaxa" && x.hi >= 1e8 && (x.lo = p[0], x.hi = p[1]), fa(x, r.actors, h, e));
      }
    },
    gait: (f, h) => da(r.lat, f, ha(t.seed, h), r.idle),
    walk(f, h, p, H) {
      f.x += h, h !== 0 && (f.dir = h < 0 ? -1 : 1), ia(f, Math.abs(h), p, H, r.lat, t.beat(), Math.abs(h) / p);
    },
    mark(f, h, p = 0) {
      let H = 0;
      for (const x of f.e.marks)
        if (x.name === h && H++ === p) return _((x.at - f.e.startAt) / f.e.duration, 0, 1);
      return 0.5;
    },
    marks(f, h) {
      const p = [];
      for (const H of f.e.marks) H.name === h && p.push(_((H.at - f.e.startAt) / f.e.duration, 0, 1));
      return p;
    },
    seat(f) {
      for (const h of r.runs.values()) if (h.e.id === f && !h.amb) return h;
      return null;
    },
    primary(f) {
      const h = r.runs.get(f);
      if (!h) return null;
      for (const p of h.own) if (!p.dead && p.alpha > 0.05) return p;
      return null;
    },
    start(f) {
      r.runs.has(f.uid) || t.reduced() || r.runs.set(f.uid, { e: f, r: $t(t.seed, f.uid), own: [], tick: null, end: null, live: !1, amb: !1, hold: 0 });
    },
    end(f) {
      const h = r.runs.get(f.uid);
      h && f.cut && d(h);
    },
    reset() {
      n(r.k);
      for (const f of [...r.runs.values()]) f.amb || d(f);
    },
    advance(f) {
      if (r.t < 0)
        return r.t = f, u(), 0;
      let h = 0;
      for (; r.t + Mt <= f; ) {
        if (h >= Ea) {
          r.dbg && r.dbg.skipped++, r.t = f;
          break;
        }
        h++, r.t += Mt, F();
      }
      return h;
    }
  };
  n(r.k);
  function d(f) {
    (f.e.id === "R2-a" || f.e.id === "R3-a") && (r.open = 1), f.end?.();
    for (const h of f.own) h.dead = 1;
    r.runs.delete(f.e.uid);
  }
  function u() {
    s.forEach((f, h) => {
      const p = {
        uid: -(h + 1),
        id: f,
        tier: "ambient",
        phase: "start",
        state: t.state,
        startAt: r.t,
        duration: 1 / 0,
        marks: [],
        cues: [],
        variant: { u: 0, side: 1 }
      };
      r.runs.set(p.uid, { e: p, r: $t(t.seed, p.uid), own: [], tick: null, end: null, live: !1, amb: !0, hold: 0 });
    });
  }
  function F() {
    if (r.steps++, r.nfx = 0, t.reduced()) return;
    r.lat = t.lat(), n(r.k), r.idle = ua(r.idle, r.lat.P, Mt);
    for (const h of r.runs.values()) {
      const p = h.e;
      if (!(r.t < p.startAt)) {
        if (!h.amb && r.t >= p.startAt + p.duration + h.hold) {
          d(h);
          continue;
        }
        h.live || (h.live = !0, h.tick = a[p.id].run?.(r, h) ?? null), h.tick?.(p.duration === 1 / 0 ? 0 : Math.max(0, (r.t - p.startAt) / p.duration), Mt);
      }
    }
    if (Ka(r.actors, c), t.state === "R3" && r.open >= 1 && !i) {
      i = !0;
      for (let h = 0; h < r.parts.length; h++) r.parts[h].col = 1;
    }
    let f = 0;
    for (let h = 0; h < r.actors.length; h++) {
      const p = r.actors[h];
      p.dead || (r.actors[f++] = p);
    }
    r.actors.length = f;
  }
  return r;
}
const Qt = (t) => {
  let a = Math.imul(t | 0, 2654435761) >>> 0;
  return a ^= a >>> 15, a = Math.imul(a, 739982445) >>> 0, ((a ^ a >>> 12) >>> 0) / 4294967296;
}, v = (t, a, s, o, n, e, c = 1) => {
  t.globalAlpha = c, t.fillStyle = a, t.fillRect(Math.round(s), Math.round(o), n, e), t.globalAlpha = 1;
};
function Ia(t, a, s, o) {
  const n = s.f, e = Bt(), c = a.k, l = a.env.state, i = o ? 0 : a.steps / 60, r = (M) => n.ox + M, d = n.Y, { deck: u, wl: F, fl: f } = K;
  t.imageSmoothingEnabled = !1, t.drawImage(s.base, 0, 0);
  for (let M = -n.ox; M < n.W; M += 1) {
    const W = d(F) + Math.round(Math.sin(M * 0.11 + i * 0.9) * 0.7);
    (M + n.ox) % 2 === 0 && v(t, k.cyan, M + n.ox, W, 1, 1, 0.35);
  }
  ga.forEach(([M, W, y], A) => {
    (o ? l !== "R1" && Qt(A) > 0.35 : Math.sin(i * 0.05 * (1 + A % 5 * 0.2) + A * 1.7) > -0.4) && v(t, y ? k.cyan : "#ffd27a", r(M), d(W), 3, 3, 0.85);
  });
  const h = 0.2 + 0.7 * c.hall, p = c.vd === 1 ? k.phos : c.vd === 2 ? k.amber : "#d8b86a";
  v(t, p, r(7), d(u - 21), 48, 14, h);
  for (let M = 0; M < 6; M++) v(t, "#1d4a5c", r(7 + M * 9), d(u - 21), 1, 14);
  v(t, "#12384a", r(7), d(u - 8), 48, 2);
  const H = c.door * 8;
  H > 0 && (v(t, g.metal, r(180), d(u - 17), H, 17), v(t, g.metal, r(196) - H, d(u - 17), H, 17), v(t, g.metalHi, r(180) + H - 1, d(u - 17), 1, 17), v(t, g.metalHi, r(196) - H, d(u - 17), 1, 17)), v(t, "#5a3a10", r(103), d(u - 11), 7, 11, 0.9), v(t, "#ffd27a", r(104), d(u - 10), 5, 9, 0.18);
  const x = e.s, B = c.port ? x.selB : x.selA;
  t.drawImage(B.l, r(K.ov) - 7, d(u) - B.h), t.drawImage(x.selA.r, r(K.off) - 7 + 8, d(u) - x.selA.h), c.fee && (t.globalAlpha = 0.5, t.drawImage(e.glowA, r(205) - 8, d(u - 31) - 8, 16, 16), t.globalAlpha = 1), v(t, c.fee ? k.amber : "#5a3a10", r(204), d(u - 32), 3, 3);
  const P = 0.55 + 0.45 * Math.sin(i * 2);
  v(t, k.mag, r(K.bay[3] - 1), d(u - 23), 3, 2, o ? 1 : P);
  const E = o ? 3 : i / (c.cam ? 0.9 : 4.2) * 5;
  if (qt.forEach((M, W) => {
    const y = (E - W * 0.7 * (c.cam ? 0.2 : 1)) % 5 + 5 < 5.35, A = o ? W % 2 === 0 : (Math.floor(E - W) % 5 + 5) % 5 === 0;
    (y || A) && v(t, k.phos, r(M), d(u - 9), 1, 1, 0.9);
  }), c.cons && v(t, k.phos, r(K.con - 1), d(u - 5), 3, 2, 0.9), v(t, c.mon ? k.phos : "#2a5566", r(154), d(F + 19), 4, 2), l[0] !== "T") {
    const M = c.shake > 0.3 ? ((a.steps >> 1 & 1) * 2 - 1) * c.shake * 1.5 : 0;
    t.save(), t.translate(M, 0);
    const W = l !== "R3";
    for (let D = 0; D < 2; D++) {
      const z = D ? K.h2 : K.h1, tt = D && l === "R2" ? c.wreck : 0, ut = c.pod > 0 ? c.pod : l === "R0" || l === "R1" ? 0.5 + 0.5 * Math.sin(i * 1.6 + D * 2) : 0.3, lt = W && !(l === "R2" && D === 0 && a.open >= 1) && !(l === "R2" && tt > 0.5);
      Ta(t, r(z), d(f) + 1, D === 1, ut, tt, lt);
    }
    for (let D = 0; D < 3; D++) {
      const z = K.st[D], tt = D === 0 ? c.w0 : D === 1 ? c.w1 : c.w2, ut = l === "R1" ? o ? 0 : 0.35 + 0.65 * (Qt(Math.floor(i * 7) * 3 + D) > 0.35 ? 1 : 0) : l === "R3" ? 0.6 : 1, lt = _(ut * tt, 0, 1.6);
      for (let S = 0; S < 3; S++)
        D === 1 && S === 1 || (v(t, k.cyan, r(z - 8 + S * 6), d(f) - 12, 3, 3, Math.min(1, lt) * 0.9), lt > 1 && v(t, k.white, r(z - 8 + S * 6), d(f) - 12, 3, 3, lt - 1));
    }
    const y = _((l === "R1" ? o ? 0 : 0.5 : 1) * c.w1, 0, 1);
    v(t, "#5a8aa0", r(K.st[1] - 5), d(f) - 13, 10, 6, 0.65 * y), c.ctl && (t.globalAlpha = 0.5, t.drawImage(e.glowW, r(K.st[2] + 1) - 6, d(f) - 14, 12, 12), t.globalAlpha = 1, v(t, k.white, r(K.st[2]) + 1, d(f) - 9, 2, 2)), v(t, k.amber, r(K.hatch) - 3, d(f) - 15, 2, 2, o || Math.floor(i / 0.7) & 1 ? 1 : 0.35);
    const A = r(K.panel);
    v(t, g.metal, A - 4, d(f) - 6, 9, 6), v(t, "#07151d", A - 3, d(f) - 5, 7, 3), v(t, k.phos, A - 2, d(f) - 5 + 3 - Math.round(c.ga * 3), 2, Math.max(0, Math.round(c.ga * 3)), 0.9), v(t, k.phos, A + 1, d(f) - 5 + 3 - Math.round(c.gb * 3), 2, Math.max(0, Math.round(c.gb * 3)), 0.9), t.restore();
  }
  c.dark < 0.5 && (t.globalAlpha = 0.4, t.drawImage(e.glowT, r(K.vx) - 18, d(f) - 20, 36, 36), t.globalAlpha = 1), v(t, c.dark > 0.5 ? k.rim : k.kolto, r(K.vx), d(f) - 1, 1, 4);
  for (const M of o ? [] : a.parts) {
    const W = r(M.x), y = d(M.y);
    M.col === 0 ? (t.globalAlpha = 0.85, t.fillStyle = k.kolto, t.fillRect(Math.round(W), Math.round(y), M.r, M.r), M.r === 2 && v(t, "#c9fbff", W, y, 1, 1, 0.9), t.globalAlpha = 1) : (v(t, k.rim, W - 1, y - 1, M.r + 2, M.r + 2, 0.9), v(t, k.void, W, y, M.r, M.r));
  }
  for (let M = 0; M < 4; M++)
    for (const W of a.actors) W.z === M && !W.dead && W.alpha > 0.01 && La(t, W, a, s);
  for (let M = 0; M < a.nfx; M++) Ba(t, a.fx[M], s);
  if (t.globalAlpha = 1, t.drawImage(s.murk, 0, 0), c.tint > 0.02) {
    const M = e.tmp2;
    M.width < n.W && (M.width = n.W), M.height < n.H && (M.height = n.H);
    const W = M.getContext("2d");
    W.globalCompositeOperation = "source-over", W.clearRect(0, 0, n.W, n.H), W.drawImage(t.canvas, 0, 0), W.globalCompositeOperation = "source-atop", W.fillStyle = "rgba(210,240,255,0.55)", W.fillRect(0, 0, n.W, n.H), t.globalCompositeOperation = "lighter", t.globalAlpha = 0.24 * c.tint;
    const y = Math.round(2 * c.tint);
    t.drawImage(M, 0, 0, n.W, n.H, -y, 0, n.W, n.H), t.drawImage(M, 0, 0, n.W, n.H, y, 0, n.W, n.H), t.globalCompositeOperation = "source-over", t.globalAlpha = 1, v(t, k.white, 0, 0, n.W, n.H, 0.04 * c.tint);
  }
}
function La(t, a, s, o) {
  const n = o.f, e = Bt(), c = n.ox + a.x, l = n.Y(a.y), i = e.s;
  switch (t.globalAlpha = _(a.alpha, 0, 1), a.sp) {
    case "shark": {
      const r = a.fr ? i.sharkB : i.sharkA;
      t.drawImage(a.dir > 0 ? r.r : r.l, Math.round(c - r.w * a.sc / 2), Math.round(l - r.h * a.sc / 2), Math.round(r.w * a.sc), Math.round(r.h * a.sc));
      break;
    }
    case "giant": {
      const r = a.fr ? i.sharkB : i.sharkA, d = Math.round(r.w * a.sc), u = Math.round(r.h * a.sc), F = e.tmp, f = F.getContext("2d");
      f.globalCompositeOperation = "source-over", f.clearRect(0, 0, F.width, F.height), f.imageSmoothingEnabled = !1, f.drawImage(a.dir > 0 ? r.r : r.l, 0, 0, d, u);
      const h = Math.round(a.mask * d);
      f.globalCompositeOperation = "destination-out", f.fillRect(a.dir > 0 ? 0 : d - h, 0, h, u), t.drawImage(F, 0, 0, d, u, Math.round(c - d / 2), Math.round(l - u / 2), d, u);
      break;
    }
    case "sel": {
      const r = a.fr ? i.selB : i.selA;
      t.drawImage(a.dir > 0 ? r.r : r.l, Math.round(c - r.w / 2), Math.round(l - r.h));
      break;
    }
    case "selw": {
      const r = a.fr ? i.selB : i.selA;
      if (t.save(), t.translate(Math.round(c), Math.round(l)), t.rotate(a.dir > 0 ? Math.PI / 2 : -Math.PI / 2), t.drawImage(r.r, -Math.round(r.w / 2), -Math.round(r.h / 2)), t.restore(), a.kind === "harvester") {
        const d = r.h, u = Math.round(d * 0.45), F = a.dir > 0 ? c - d / 2 : c + d * 0.05;
        for (let f = 0; f < 3; f++) v(t, "#062433", F + f * 2, l - 8 + f * 2, u - f * 4, 16 - f * 4, 0.3 * (a.alpha / 0.5));
      }
      break;
    }
    case "suit": {
      const r = a.fr ? i.walkB : i.walkA, d = Math.round(c - 6), u = Math.round(l - 18);
      t.drawImage(a.dir > 0 ? r.r : r.l, d, u), a.acc && (t.fillStyle = a.acc, t.fillRect(d + 5, u + 8, 2, 1), t.fillRect(d + (a.dir > 0 ? 9 : 2), u + 3, 1, 1)), a.carry && aa(t, c + a.dir * 7 - 2, l - 13, 1, s.env.state !== "R3");
      break;
    }
    case "cloak": {
      const r = e.cloak;
      t.drawImage(a.dir > 0 ? r.r : r.l, Math.round(c - r.w / 2), Math.round(l - r.h));
      break;
    }
    case "sub": {
      const r = i.sub, d = Math.round(c - r.w / 2), u = Math.round(l - r.h / 2);
      a.lit && (t.globalAlpha = 0.14 * a.alpha, t.fillStyle = "#ffd27a", t.beginPath(), t.moveTo(c + a.dir * 14, l + 1), t.lineTo(c + a.dir * 44, l - 9), t.lineTo(c + a.dir * 44, l + 11), t.fill(), t.globalAlpha = a.alpha), t.drawImage(a.dir > 0 ? r.r : r.l, d, u), a.lit || (t.fillStyle = "#22323a", t.fillRect(d + (a.dir > 0 ? 19 : 6), u + 4, 3, 2), t.fillRect(d + (a.dir > 0 ? 26 : 1), u + 6, 2, 1));
      break;
    }
    case "droid": {
      const r = e.droid;
      t.drawImage(r.r, Math.round(c - 4), Math.round(l - 4)), s.k.spin && v(t, k.amber, c + Math.cos(s.k.spin) * 4, l - 5 + Math.sin(s.k.spin) * 3, 2, 1);
      break;
    }
    default: {
      const r = a.sp.charCodeAt(a.sp.length - 1) - 48, d = a.sp === "ship1d" ? e.dark : a.sp === "speeder" ? e.speeder : a.sp === "racer" ? e.racer : a.sp[4] === "m" ? e.shipsM[r] : e.ships[r];
      t.drawImage(a.dir > 0 ? d.r : d.l, Math.round(c - d.w / 2), Math.round(n.Y(a.y)));
    }
  }
  t.globalAlpha = 1;
}
function aa(t, a, s, o, n) {
  const e = Math.round(a), c = Math.round(s);
  v(t, "#6f8791", e, c, 6, 7, o), v(t, "#9bb3bc", e, c, 6, 1, o), v(t, "#3f5a66", e, c + 2, 6, 1, o), v(t, "#3f5a66", e, c + 5, 6, 1, o), n && v(t, k.kolto, e + 2, c + 3, 2, 2, o * 0.9);
}
function Ba(t, a, s) {
  const o = s.f, n = Bt(), e = o.ox + a.x, c = o.Y(a.y);
  switch (a.t) {
    case C.ring:
      t.globalAlpha = _(a.b, 0, 1), t.strokeStyle = a.col, t.lineWidth = 1, t.beginPath(), t.arc(e, c, Math.max(0.5, a.a), 0, Math.PI * 2), t.stroke(), t.globalAlpha = 1;
      break;
    case C.flash: {
      const l = Math.max(2, a.a);
      t.globalAlpha = _(a.b, 0, 1), t.drawImage(a.col === k.amber || a.col === "#ffd9a0" ? n.glowA : n.glowW, e - l, c - l, l * 2, l * 2), t.globalAlpha = 1;
      break;
    }
    case C.tick:
      for (const [l, i] of [[0, 3], [1, 4], [2, 3], [3, 2], [4, 1]]) v(t, k.phos, e + l, c + i, 1, 1, a.a);
      break;
    case C.card:
      v(t, "#cfe9f2", e, c, 6, 4, a.a), v(t, k.phos, e, c + 3, 6, 1, a.a);
      break;
    case C.token:
      v(t, k.mag, e - 1, c - 1, 3, 3, a.a), a.b && v(t, k.white, e, c - 1, 1, 1, a.a);
      break;
    case C.lamp:
      t.globalAlpha = _(a.a, 0, 1) * 0.3, t.fillStyle = a.col, t.fillRect(Math.round(e) - 1, Math.round(c) - 1, 4, 4), v(t, a.col, e, c, 2, 2, _(a.a, 0, 1));
      break;
    case C.dust:
      t.globalAlpha = _(a.a, 0, 1), t.fillStyle = a.col, t.beginPath(), t.arc(e, c, Math.max(0.5, a.b), 0, Math.PI * 2), t.fill(), a.col === k.void && (t.strokeStyle = k.rim, t.stroke()), t.globalAlpha = 1;
      break;
    case C.rect:
      v(t, a.col, e, c, a.a, a.b, a.c);
      break;
    case C.crate:
      aa(t, e, c, a.a, a.b);
      break;
    case C.judge:
      v(t, k.void, e, c + 3, 5, 6, a.a), v(t, "#0c171c", e + 1, c, 3, 3, a.a);
      break;
  }
}
const Oa = ["R0", "R1", "R2", "R3", "T1", "T2", "T3"], Rt = { all: 0, city: 1, rift: 2 }, _a = [K.H, K.wl + 16, K.H - K.wl + 2], Pa = {
  R0: ["V1", "F1", "A1", "A2", "A3"],
  R1: ["V1", "F1", "A1", "A2", "A3"],
  R2: ["V1", "F1", "A1", "A2", "A3"],
  R3: ["V1x", "A1", "A2", "A3"],
  T: ["V1", "F1", "A1", "A2", "A3"]
}, Zt = /* @__PURE__ */ new Map();
function Va(t) {
  let a = Zt.get(t);
  if (a) return a;
  const s = Oa.indexOf(t), o = { E: 0.15, T: 0.2, F: 0.5, Q: 0.2, P: 1 }, n = {
    seed: 1802464372 + s * 2654435761 >>> 0,
    state: t,
    lat: () => o,
    beat: () => null,
    pointer: () => null,
    reduced: () => !1
  };
  a = ta(n, ft, Pa[t[0] === "T" ? "T" : t]), a.open = 1;
  for (let e = 0; e <= 8; e++) a.advance(e);
  return Zt.set(t, a), a;
}
function Ya(t) {
  const { bus: a, director: s, clock: o, latent: n } = t, e = s.world(), c = { E: 0, T: 0, F: 0, Q: 0, P: 1 }, l = { x: 0, y: 0, vx: 0, active: !1 }, i = { bpm: 0, pos: 0 }, r = /* @__PURE__ */ new Set(), d = /* @__PURE__ */ new Set(), u = (S) => e.state[0] === "T" ? Rt.rift : S;
  let F = a.frame().env.reducedMotion, f = null, h = !1, p = 0, H = 0, x = 0, B = !1;
  const P = {
    seed: e.seed,
    state: e.state,
    lat() {
      const S = n.get();
      return c.E = S.energy.slow, c.T = S.tension.slow, c.F = S.focus.slow, c.Q = S.curiosity.slow, c.P = S.presence, c;
    },
    beat() {
      const S = t.beat?.();
      return S ? (i.bpm = S.bpm, i.pos = Fa(S), i) : null;
    },
    pointer: () => f && l.active ? l : null,
    reduced: () => F
  }, E = ta(P, ft, e.ambient), M = [
    s.on((S) => S.phase === "start" ? E.start(S) : E.end(S)),
    a.on("reducedMotion", (S) => {
      if (F = S.on, F) {
        E.reset(), E.open = 1;
        for (const I of r) A(I);
      } else tt();
    }),
    o.onVisibility((S) => {
      S && tt();
    })
  ];
  function W(S) {
    S.bg && (S.bg.base.width = S.bg.base.height = S.bg.murk.width = S.bg.murk.height = 0, S.bg = null);
  }
  function y(S) {
    const I = u(S.crop), U = Math.max(1, devicePixelRatio || 1), $ = S.canvas.clientWidth * U, L = S.canvas.clientHeight * U;
    if ($ < 8 || L < 8) return !1;
    const it = _a[I];
    let X = _(Math.floor(Math.min($ / K.W, L / it)), 1, 4 * Math.ceil(U));
    X = Math.max(X, Math.ceil($ / 640));
    const Kt = Math.ceil($ / X), dt = Math.ceil(L / X);
    return (S.canvas.width !== Kt || S.canvas.height !== dt || !S.bg) && (W(S), S.canvas.width = Kt, S.canvas.height = dt, S.canvas.style.imageRendering = "pixelated", S.bg = Wa(va(Kt, dt, I), e.state)), !0;
  }
  function A(S) {
    !S.ok || !S.bg || Ia(S.g, F ? Va(e.state) : E, S.bg, F);
  }
  function D() {
    const S = a.frame().pointer;
    if (f = null, l.active = !1, !!S.inside)
      for (const I of r) {
        if (I.id !== S.inside || !I.bg) continue;
        const U = I.canvas.getBoundingClientRect(), $ = (S.x * innerWidth - U.left) / U.width * I.bg.f.W - I.bg.f.ox, L = I.bg.f.iy((S.y * innerHeight - U.top) / U.height * I.bg.f.H), it = o.now(), X = Math.max(it - p, 1e-3);
        l.vx += (($ - H) / X - l.vx) * 0.3, H = $, p = it, l.x = $, l.y = L, l.active = S.fine && (S.still >= 1.5 || S.speed < 0.05), f = I;
      }
  }
  function z() {
    if (F || o.hidden()) {
      h = !1;
      return;
    }
    let S = !1;
    for (const I of r) I.vis && I.ok && (S = !0);
    if (!S) {
      h = !1;
      return;
    }
    if (requestAnimationFrame(z), D(), !!E.advance(o.now()) && !(a.frame().env.tier === "lite" && x++ & 1))
      for (const I of r) I.vis && A(I);
  }
  function tt() {
    if (!(h || F || o.hidden())) {
      for (const S of r)
        if (S.vis && S.ok) {
          h = !0, requestAnimationFrame(z);
          return;
        }
    }
  }
  const ut = (S) => Object.keys(ft).filter((I) => S === 0 || ft[I].lay & S || ft[I].lay === 3);
  return {
    mount(S, I) {
      const U = S.getContext("2d", { alpha: !1 });
      if (!U || I.signal?.aborted) return { dispose() {
      }, redraw() {
      } };
      const $ = Rt[I.crop ?? "all"], L = { id: I.id, canvas: S, g: U, crop: $, bg: null, vis: typeof IntersectionObserver > "u", ok: !1, io: null, ro: null };
      r.add(L);
      const it = I.host ?? S;
      typeof IntersectionObserver < "u" && (L.io = new IntersectionObserver((j) => {
        L.vis = j[j.length - 1].isIntersecting, tt();
      }), L.io.observe(it));
      const X = () => {
        L.ok = y(L), L.ok && A(L), tt();
      };
      typeof ResizeObserver < "u" && (L.ro = new ResizeObserver(X), L.ro.observe(S));
      const Kt = s.views.register({
        id: I.id,
        renders: ut(u($)),
        visible: () => L.vis && L.ok,
        screenX(j) {
          const _t = E.primary(j.uid), Pt = _t ? _t.x : ft[j.id].ax;
          if (Pt === void 0 || !L.bg) return null;
          const Vt = L.canvas.getBoundingClientRect();
          return Vt.left + (L.bg.f.ox + Pt) / L.bg.f.W * Vt.width;
        },
        rect() {
          const j = L.canvas.getBoundingClientRect();
          return { left: j.left, top: j.top, right: j.right, bottom: j.bottom };
        }
      }), dt = (j) => {
        j.preventDefault(), L.ok = !1, W(L);
      };
      S.addEventListener("contextlost", dt), S.addEventListener("contextrestored", X);
      let Ot = !1;
      const Ft = () => {
        Ot || (Ot = !0, Kt(), L.io?.disconnect(), L.ro?.disconnect(), S.removeEventListener("contextlost", dt), S.removeEventListener("contextrestored", X), I.signal?.removeEventListener("abort", Ft), r.delete(L), d.delete(Ft), W(L), f === L && (f = null));
      };
      return d.add(Ft), I.signal?.addEventListener("abort", Ft), X(), { dispose: Ft, redraw: X };
    },
    dispose() {
      if (!B) {
        B = !0;
        for (const S of M) S();
        for (const S of d) S();
        h = !1;
      }
    }
  };
}
export {
  Ya as createScene
};
