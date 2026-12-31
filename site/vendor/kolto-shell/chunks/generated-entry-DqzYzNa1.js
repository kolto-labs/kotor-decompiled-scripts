import { s as ls, u as _, a as ot, h as ps, B as us, n as ds, m as Gt } from "./binding-dSBoArXh.js";
const C = 55, Z = (i, t) => i[(t % 7 + 7) % 7] + 12 * Math.floor(t / 7), dt = (i, t) => C + Z(i, t), N = (i) => 440 * Math.pow(2, (i - 69) / 12), P = (i, t, s) => i < t ? t : i > s ? s : i, lt = (i, t, s) => i + (t - i) * s, H = (i) => Math.pow(10, i / 20);
function ts(i, t) {
  let s = 0;
  for (let n = -7; n < 28; n++) Math.abs(dt(i, n) - t) < Math.abs(dt(i, s) - t) && (s = n);
  return s;
}
const pt = (i, t) => [Z(i, t), Z(i, t + 2), Z(i, t + 4)], fs = (i) => i[1] - i[0] === 3 && i[2] - i[0] === 6, ms = [
  [0.05, 0.1, 0.15, 0.25, 0.15, 0, 0.3],
  [0.2, 0, 0.15, 0.2, 0.25, 0, 0.2],
  [0.15, 0.1, 0, 0.3, 0.1, 0, 0.35],
  [0.35, 0.1, 0.1, 0, 0.15, 0, 0.3],
  [0.3, 0.1, 0.2, 0.15, 0, 0, 0.25],
  [0.5, 0, 0, 0, 0, 0, 0.5],
  [0.4, 0.05, 0.15, 0.25, 0.15, 0, 0]
];
function qt(i, t, s = 0, n = !1, o = !1) {
  const e = pt(i, t), c = s === 1 ? [e[0], Z(i, t + 1), e[2]] : s === 2 ? [e[0], Z(i, t + 3), e[2]] : e;
  return n && c.push(Z(i, t + 8)), o && c.push(Z(i, t + 6)), { deg: t, pcs: c, kind: s, add9: n, sev: o };
}
const gs = (i) => {
  const t = (i % 12 + 12) % 12;
  return t > 6 ? 12 - t : t;
}, bs = (i, t) => i.reduce((s, n) => s + Math.min(...t.map((o) => gs(n - o))), 0);
function tt(i, t) {
  let s = 0;
  for (const o of t) s += o;
  if (s <= 0) return 0;
  let n = i() * s;
  for (let o = 0; o < t.length; o++)
    if (n -= t[o], n < 0) return o;
  return t.length - 1;
}
const It = ["drone", "pad", "arp", "bass", "hats", "kick", "ticks", "pulse", "glint", "melody", "cuep", "cuefx"];
class ks {
  constructor(t) {
    this.P = t, this.state = t.initial, this.def = t.states[t.initial], this.m = t.scales[this.def.mode], this.cur = qt(this.m, 0);
  }
  P;
  m;
  state;
  def;
  hist = [];
  cur;
  use(t) {
    this.state = t, this.def = this.P.states[t] ?? this.def, this.m = this.P.scales[this.def.mode];
  }
  weights(t, s, n = []) {
    const o = this.m, e = (this.P.chords ?? ms)[t.deg].slice(), c = this.def.row;
    c && t.deg === c[0] && (e[c[1]] = c[2]);
    const a = pt(o, t.deg);
    return e.map((r, h) => {
      const l = pt(o, h);
      if (fs(l) || n.includes(h)) return 0;
      let u = 0;
      for (const f of this.hist.slice(-4)) f === h && u++;
      return r * (s.includes(h + 1) ? 2.5 : 1) * Math.pow(0.6, u) * Math.exp(-0.25 * bs(a, l));
    });
  }
  next(t, s, n, o, e, c, a) {
    const r = s % n, h = this.m;
    let l;
    if (a) {
      const d = pt(h, o[0] - 1), v = this.weights(this.cur, o), M = (x, S) => +S.some((E) => (E - x) % 12 === 0), g = (x) => pt(h, x).reduce((S, E) => S + M(E, a.pcs) + M(E, d), 0) + v[x];
      l = [0, 1, 2, 3, 4, 5, 6].filter((x) => v[x] > 0).sort((x, S) => g(S) - g(x))[0] ?? 0;
    } else !c && r === n - 1 ? l = 0 : !c && r === n - 2 ? l = tt(t, this.weights(this.cur, [], this.def.penult ?? [0, 1, 2, 5])) : l = tt(t, this.weights(this.cur, o));
    const u = t(), f = t(), b = t(), m = u < 0.15 + (e ? 0.15 : 0) ? f < 0.5 ? 1 : 2 : 0;
    return this.hist.push(l), this.hist.length > 8 && this.hist.shift(), this.cur = qt(h, l, m, l === 0 && m === 0 && b < 0.3, !!this.def.seventh && m === 0 && b > 0.6);
  }
}
function vs(i, t) {
  const s = t.slice(0, 4), n = [], o = (e, c) => {
    let a = C + c;
    for (let r = -48; r <= 48; r += 12) {
      const h = C + c + r;
      h >= 52 && h <= 70 && Math.abs(h - e) < Math.abs(a - e) && (a = h);
    }
    return a;
  };
  for (const e of i.length ? i : [57, 60, 64]) {
    if (!s.length) break;
    let c = 0;
    for (let a = 1; a < s.length; a++) Math.abs(o(e, s[a]) - e) < Math.abs(o(e, s[c]) - e) && (c = a);
    n.push(o(e, s[c])), s.splice(c, 1);
  }
  for (const e of s) n.push(o(60, e));
  return n.sort((e, c) => e - c);
}
function ys(i, t) {
  let s = t, n = 99;
  for (const o of i)
    for (let e = -24; e <= 36; e += 12) {
      const c = Math.abs(C + o + e - t);
      c < n && (n = c, s = C + o + e);
    }
  return s;
}
const ct = (i, t, s, n) => ((s + n) % t + t) % t * i % t < i, zt = {
  arp: 0.6180339887,
  bass: Math.SQRT2 - 1,
  hats: Math.sqrt(3) - 1,
  harvest: Math.sqrt(5) - 2,
  pack: Math.sqrt(7) - 2,
  load: Math.sqrt(11) - 3,
  station: Math.sqrt(13) - 3
}, Dt = (i) => i - Math.floor(i), Ms = [11 * Math.SQRT2, 23 * Math.sqrt(3), 37 * Math.sqrt(5), 53 * Math.sqrt(7), 79 * Math.sqrt(11), 113 * Math.sqrt(13)];
function rt(i, t, s) {
  return Math.sin(2 * Math.PI * (s / Ms[t] + i[t]));
}
const _t = (i, t, s) => ls((i ^ Math.imul(t + 1, 2654435761) ^ Math.imul(s, 2246822507)) >>> 0) / 4294967296;
function ss(i, t) {
  let s = 0;
  const n = [4, 32, 256], o = [0.5, 0.3, 0.2];
  for (let e = 0; e < 3; e++) {
    const c = t / n[e], a = Math.floor(c), r = c - a, h = r * r * (3 - 2 * r);
    s += o[e] * lt(_t(i, e, a), _t(i, e, a + 1), h);
  }
  return s;
}
function Ts(i, t) {
  const s = Math.exp(-t);
  let n = 0, o = 1;
  do
    n++, o *= i();
  while (o > s && n < 8);
  return n - 1;
}
const xt = 1e-4;
function vt(i, t) {
  const s = new Float32Array(40);
  for (let n = 1; n < 40; n++) s[n] = 2 / (n * Math.PI) * Math.sin(n * Math.PI * t);
  return i.createPeriodicWave(s, new Float32Array(40));
}
function I(i, t, s, n, o, e = 0) {
  const c = i.createGain();
  return c.gain.setValueAtTime(xt, t), c.gain.exponentialRampToValueAtTime(Math.max(s, xt * 2), t + n), e > 0 && c.gain.setValueAtTime(s, t + n + e), c.gain.exponentialRampToValueAtTime(xt, o), c;
}
function G(i, t, s, n, o) {
  const e = i.createOscillator();
  return typeof t == "string" ? e.type = t : e.setPeriodicWave(t), e.frequency.setValueAtTime(s, n), e.start(n), e.stop(o), e;
}
function Mt(i, t, s, n, o = t * 7.3 % 5) {
  const e = i.c.createBufferSource();
  e.buffer = i.noise, e.loop = !0, e.connect(n), e.start(t, o), e.stop(s);
}
function Y(i, t, s, n = 1, o = 0) {
  const e = i.createBiquadFilter();
  return e.type = t, e.Q.value = n, e.frequency.value = s, o && e.frequency.setValueAtTime(s, o), e;
}
const ws = (i, t, s) => {
  const n = s.t + s.d + 0.03, o = s.du !== void 0 ? i.wd[s.du] : s.kind === 1 ? i.w12 : i.w25, e = G(i.c, o, N(s.m), s.t, n), c = Y(i.c, "lowpass", 3e3 * (s.fe ?? 1));
  if (e.detune.value = s.c ?? 0, e.connect(c).connect(I(i.c, s.t, 0.13 * s.g, 0.012 * (s.at ?? 1), s.t + s.d, Math.max(0, s.d - 0.08))).connect(t), s.d > 0.45) {
    const a = i.c.createGain();
    a.gain.setValueAtTime(0, s.t + s.d * 0.4), a.gain.linearRampToValueAtTime(18, n), G(i.c, "sine", 5.4, s.t, n).connect(a).connect(e.detune);
  }
  if (s.x) {
    const a = G(i.c, o, N(s.m), s.t, n);
    e.detune.value = s.x[0] + (s.c ?? 0), a.detune.value = -s.x[0] + (s.c ?? 0), a.connect(c);
  }
}, xs = (i, t, s) => {
  const n = s.x ?? [60, 60, 60], o = G(i.c, s.du !== void 0 ? i.wd[s.du] : i.w25, N(n[0]), s.t, s.t + s.d + 0.02);
  for (let e = 1; e < 3; e++) o.frequency.setValueAtTime(N(n[e]), s.t + (s.s ?? 0.13) / 3 * e);
  o.detune.value = s.c ?? 0, o.connect(I(i.c, s.t, 0.06 * s.g, 4e-3 * (s.at ?? 1), s.t + s.d)).connect(t);
}, As = (i, t, s) => {
  const n = (s.kind ?? 0) / 10;
  for (const o of s.x ?? [])
    for (const [e, c] of [[i.padL, -11 - n], [i.padR, 11 + n]]) {
      const a = G(i.c, "sawtooth", N(o), s.t, s.t + s.d + 0.05);
      a.detune.value = c, a.connect(I(i.c, s.t, 0.03 * s.g, 0.45, s.t + s.d, s.d - 0.8)).connect(e);
    }
}, mt = (i, t, s) => (n, o, e) => {
  G(n.c, i(n), e.f ?? N(e.m), e.t, e.t + e.d + 0.03).connect(I(n.c, e.t, t * e.g, s * (e.at ?? 1), e.t + e.d)).connect(o);
}, Lt = (i, t, s = 1) => (n, o, e) => {
  const c = e.f ?? N(e.m);
  for (const [a, r] of [[1, 0.1], [2.76, t]]) {
    if (r <= 0) continue;
    const h = G(n.c, "sine", c * a, e.t, e.t + i + 0.1);
    h.frequency.exponentialRampToValueAtTime(c * a * s, e.t + i), h.connect(I(n.c, e.t, r * e.g, 4e-3, e.t + i)).connect(o);
  }
}, Pt = (i, t) => (s, n, o) => {
  const e = I(s.c, o.t, t * o.g, 2e-3, o.t + o.d + 0.02);
  e.connect(n);
  let c = e;
  i && (c = Y(s.c, "highpass", i)), i && c.connect(e), Mt(s, o.t, o.t + o.d + 0.03, c, o.t * 7 % 0.5);
}, Rs = (i, t, s) => {
  const n = N(s.m), o = Y(i.c, "lowpass", 1800, 2.5, s.t);
  o.frequency.exponentialRampToValueAtTime(n * 3 * (s.fe ?? 1), s.t + 0.2), G(i.c, "sawtooth", n, s.t, s.t + s.d + 0.03).connect(o).connect(I(i.c, s.t, 0.16 * s.g, 5e-3, s.t + s.d)).connect(t);
}, Ss = (i, t, s) => {
  const n = G(i.c, "sine", 420, s.t, s.t + 0.36);
  n.frequency.exponentialRampToValueAtTime(150, s.t + 0.012), n.frequency.exponentialRampToValueAtTime(44, s.t + 0.11), n.connect(I(i.c, s.t, 0.5 * s.g, 1e-3, s.t + 0.34)).connect(t), i.kicks.push(s.t), i.kicks.length > 8 && i.kicks.shift();
}, Vs = (i, t, s) => {
  const n = s.t + Math.max(0.18, s.d), o = Y(i.c, "lowpass", 200, 2, s.t);
  o.frequency.exponentialRampToValueAtTime(2400, s.t + 0.04), o.frequency.exponentialRampToValueAtTime(600, s.t + 0.18);
  for (const e of [-9, 0, 9]) {
    const c = G(i.c, "sawtooth", N(s.m), s.t, n + 0.04);
    c.detune.value = e, c.connect(o);
  }
  o.connect(I(i.c, s.t, 0.1 * s.g, 6e-3, n)).connect(t);
}, Es = (i, t, s) => {
  const [n, o, e, c] = s.x ?? [1, 1, 1, 0], a = s.f ?? 36.7, r = s.t + n + o + e, h = G(i.c, "sine", a, s.t, r + 0.05);
  c && h.frequency.exponentialRampToValueAtTime(a * Math.pow(2, c / 12), r), h.connect(I(i.c, s.t, 0.1 * s.g, n, r, o)).connect(t);
}, Nt = (i, t, s, n, o, e) => (c, a, r) => {
  const [h, l] = r.x ?? [n, o], u = Y(c.c, i, h, t, r.t);
  u.frequency.linearRampToValueAtTime(l, r.t + r.d / 2), u.frequency.linearRampToValueAtTime(e ? h : l * 1.5, r.t + r.d), Mt(c, r.t, r.t + r.d + 0.05, u), u.connect(I(c.c, r.t, s * r.g, r.d / 2, r.t + r.d)).connect(a);
}, Fs = (i, t, s) => {
  const n = N(s.m), o = G(i.c, i.w25, n, s.t, s.t + s.d + 0.05);
  o.frequency.exponentialRampToValueAtTime(n / 2, s.t + s.d);
  const e = Y(i.c, "lowpass", 2e3, 1, s.t);
  e.frequency.exponentialRampToValueAtTime(500, s.t + s.d), o.connect(e).connect(I(i.c, s.t, 0.09 * s.g, 0.4, s.t + s.d, s.d - 1)).connect(t);
}, qs = (i, t, s) => {
  const n = N(s.m), o = I(i.c, s.t, 0.1 * s.g, s.d * 0.9, s.t + s.d), e = G(i.c, i.w25, n, s.t, s.t + s.d + 0.05);
  e.frequency.exponentialRampToValueAtTime(n * 2, s.t + s.d), e.connect(o);
  const c = Y(i.c, "bandpass", 600, 1.5, s.t);
  c.frequency.exponentialRampToValueAtTime(2400, s.t + s.d), Mt(i, s.t, s.t + s.d + 0.05, c), c.connect(o), o.connect(Y(i.c, "lowpass", s.x ? s.x[0] : 12e3)).connect(t);
}, Ds = (i, t, s) => {
  const n = Y(i.c, "lowpass", 1800);
  for (let o = 0; o < 4; o++) G(i.c, "sine", N(s.m) * Math.pow(2, o * 0.3 / 12), s.t, s.t + 1.4).connect(n);
  n.connect(I(i.c, s.t, 0.07 * s.g, 0.08, s.t + 1.3, 0.6)).connect(t);
}, Wt = (i, t, s, n, o) => (e, c, a) => {
  const r = I(e.c, a.t, o * a.g, 5e-3, a.t + n), h = G(e.c, "sine", i, a.t, a.t + n + 0.1);
  h.frequency.exponentialRampToValueAtTime(t, a.t + n * 0.8), h.connect(r);
  const l = Y(e.c, "lowpass", s);
  Mt(e, a.t, a.t + n, l), l.connect(r), r.connect(c);
}, Qt = (i, t, s, n, o, e) => (c, a, r) => {
  const h = G(c.c, i, t, r.t, r.t + o + 0.02);
  h.frequency.exponentialRampToValueAtTime(s, r.t + n), h.connect(I(c.c, r.t, e * r.g, 2e-3, r.t + o)).connect(a);
}, Ls = (i, t, s) => {
  const n = Y(i.c, "highpass", 5e3);
  n.connect(t);
  const o = Math.max(0.01, (s.s ?? 0.13) / 2), e = Pt(0, 0.06);
  for (let c = s.t, a = 0; c < s.t + s.d; c += o, a++)
    _(s.x?.[0] ?? 0, a) < 0.6 && e(i, n, { ...s, t: c, d: 0.03 });
}, Xt = Lt(0.3, 0, 0.985), At = {
  lead: ws,
  arp: xs,
  pad: As,
  bassSaw: Rs,
  kick: Ss,
  stab: Vs,
  sub: Es,
  glideDown: Fs,
  rise: qs,
  cluster: Ds,
  skitter: Ls,
  ping: Xt,
  sonar: Xt,
  bass: mt(() => "triangle", 0.22, 6e-3),
  pulse12: mt((i) => i.w12, 0.1, 4e-3),
  pulse25: mt((i) => i.w25, 0.1, 4e-3),
  pulse50: mt((i) => i.w50, 0.1, 8e-3),
  clack: Qt("triangle", 330, 110, 0.07, 0.08, 0.1),
  droplet: Qt("sine", 650, 1800, 0.04, 0.07, 0.08),
  bell: Lt(1.2, 0.035),
  station: Lt(0.35, 0.03),
  hat: Pt(0, 0.1),
  tick: Pt(6e3, 0.1),
  noiseSwell: Nt("bandpass", 3, 0.1, 300, 900, !0),
  swoosh: Nt("highpass", 1, 0.12, 2e3, 6e3, !1),
  boom: Wt(45, 30, 180, 1.2, 0.1),
  impact: Wt(55, 35, 220, 0.32, 0.1)
};
function Ps(i, t) {
  return t.v === "arp" ? i.arpF : t.v === "hat" ? i.hatF : i.layer(t.l);
}
const Kt = {
  drone: -14.5,
  pad: 7.5,
  arp: 14.8,
  bass: 9,
  hats: 8,
  kick: 0,
  ticks: -4,
  pulse: -14,
  glint: -16,
  melody: -1,
  cuep: 0,
  cuefx: 0
}, U = (i, t) => {
  const s = i.createGain();
  return s.gain.value = t, s;
}, $ = (i, t, s, n = 1) => {
  const o = i.createBiquadFilter();
  return o.type = t, o.frequency.value = s, o.Q.value = n, o;
}, gt = (i, t) => {
  const s = i.createStereoPanner();
  return s.pan.value = t, s;
}, Rt = (i, t, s) => {
  const n = i.createOscillator();
  return n.type = t, n.frequency.value = s, n;
}, Bs = [0.125, 0.1875, 0.25, 0.3125, 0.375], bt = 0.05, Ut = [0, 1].map((i) => Float32Array.from({ length: 16 }, (t, s) => Math.sin(Math.PI / 2 * (i ? 1 - s / 15 : s / 15))));
function yt(i, t, s, n, o, e) {
  if (o = Math.max(o, i.currentTime), n && o < n.t + bt + 0.01) return n;
  const c = i.createGain();
  c.gain.value = 0, c.gain.setValueCurveAtTime(Ut[0], o, bt);
  const a = i.createBufferSource();
  return a.buffer = t, a.loop = !0, a.connect(c).connect(s), a.start(o, e), n && (n.g.gain.cancelScheduledValues(o), n.g.gain.setValueCurveAtTime(Ut[1], o, bt), n.s.stop(o + bt + 0.01)), { s: a, g: c, t: o };
}
function Cs(i, t, s, n) {
  const o = i.createBuffer(1, i.sampleRate * 6, i.sampleRate), e = o.getChannelData(0);
  for (let c = 0; c < e.length; c++) e[c] = t() * 2 - 1;
  return { c: i, noise: o, w12: vt(i, 0.125), w25: vt(i, 0.25), w50: vt(i, 0.5), ir: null, masterHP: s, ui: n };
}
function Os(i, t) {
  const s = i.sampleRate, n = Math.floor(s * 0.012), o = i.createBuffer(2, Math.floor(s * 1.6), s);
  for (let e = 0; e < 2; e++) {
    const c = o.getChannelData(e);
    for (let a = n; a < c.length; a++) c[a] = (t() * 2 - 1) * Math.exp(-(a - n) / s / 0.35);
  }
  return o;
}
class js {
  constructor(t, s, n, o) {
    this.P = o;
    const e = this.c = t.c;
    this.noise = t.noise, this.w12 = t.w12, this.w25 = t.w25, this.w50 = t.w50, this.wd = Bs.map((m) => vt(e, m)), this.music = U(e, 0), this.stateLP = $(e, "lowpass", 2400), this.tiltLo = $(e, "lowshelf", 200), this.tiltHi = $(e, "highshelf", 3e3);
    const c = e.createGain();
    c.connect(this.stateLP).connect(this.tiltLo).connect(this.tiltHi).connect(this.music).connect(t.masterHP);
    for (const m of It) {
      const d = U(e, H(Kt[m] + (this.rt(o.home).gain[m] ?? 0))), v = e.createGain(), M = e.createGain();
      d.connect(v).connect(M).connect(m === "hats" ? this.music : c), this.lay[m] = { a: d, b: v, c: M };
    }
    const a = U(e, 0.3);
    this.dl = e.createDelay(1), this.dr = e.createDelay(1), this.fb = [U(e, 0.35), U(e, 0.35)];
    const r = e.createChannelMerger(2);
    if (a.connect($(e, "lowpass", 2600)).connect(this.dl), this.dl.connect(r, 0, 0), this.dr.connect(r, 0, 1), this.dl.connect(this.fb[0]).connect(this.dr), this.dr.connect(this.fb[1]).connect(this.dl), r.connect(c), this.lay.melody.c.connect(a), !n) {
      const m = this.wet = U(e, H(-14)), d = e.createConvolver();
      d.buffer = t.ir ??= Os(e, s), m.connect(d).connect($(e, "lowpass", 2500)).connect(c), this.lay.pad.c.connect(m), this.lay.melody.c.connect(m);
    }
    this.padF = $(e, "lowpass", 1100), this.padF.connect(this.lay.pad.a), this.padL = gt(e, -0.6), this.padR = gt(e, 0.6), this.padL.connect(this.padF), this.padR.connect(this.padF), this.arpF = $(e, "lowpass", 800, 6), this.arpF.connect(gt(e, -0.3)).connect(this.lay.arp.a), this.hatF = $(e, "highpass", 7500), this.hatF.connect(gt(e, 0.25)).connect(this.lay.hats.a), this.droneLP = $(e, "lowpass", 600);
    const h = U(e, 1);
    this.droneLP.connect(h).connect(this.lay.drone.a);
    const l = U(e, 0.2);
    l.connect(this.droneLP);
    const u = Rt(e, "sine", N(31)), f = Rt(e, "triangle", N(43));
    u.connect(l), f.connect(U(e, H(-12))).connect(l), this.nIn = $(e, "bandpass", 240, 0.8), this.nIn.connect(U(e, H(-24))).connect(l), this.nz = yt(e, t.noise, this.nIn, null, e.currentTime, 0);
    const b = Rt(e, "sine", 0.3);
    this.tremDepth = U(e, 0), b.connect(this.tremDepth).connect(h.gain), this.srcs = [u, f, b];
    for (const m of this.srcs) m.start();
  }
  P;
  c;
  noise;
  w12;
  w25;
  w50;
  wd;
  kicks = [];
  music;
  stateLP;
  tiltLo;
  tiltHi;
  wet = null;
  lay = {};
  padL;
  padR;
  padF;
  arpF;
  hatF;
  dl;
  dr;
  fb;
  droneLP;
  tremDepth;
  srcs;
  nIn;
  nz;
  gone = !1;
  layer(t) {
    return this.lay[t].a;
  }
  rt(t) {
    return this.P.routes[t] ?? this.P.routes[this.P.home];
  }
  setRoute(t, s, n) {
    const o = this.rt(t), e = o.gain;
    for (const c of It)
      this.lay[c].a.gain.setTargetAtTime(H(Kt[c] + (c === "drone" ? o.droneDb ?? 0 : e[c] ?? 0)), s, n);
  }
  applyPar(t, s, n) {
    this.arpF.frequency.setTargetAtTime(P(t.arpHz, 200, 6e3), s, 0.3), this.padF.frequency.setTargetAtTime(P(t.padHz, 300, 3e3), s, 0.5);
    for (const e of this.fb) e.gain.setTargetAtTime(t.echoFb, s, 0.3);
    for (const e of [this.dl, this.dr]) e.delayTime.setTargetAtTime(n * 3, s, 0.2);
    this.tiltLo.gain.setTargetAtTime(-(t.tilt ?? 0), s, 4), this.tiltHi.gain.setTargetAtTime(t.tilt ?? 0, s, 4);
    const o = P(0.6 + (t.width ?? 0), 0.3, 0.9);
    this.padL.pan.setTargetAtTime(-o, s, 6), this.padR.pan.setTargetAtTime(o, s, 6), this.wet?.gain.setTargetAtTime(H(-14 + (t.send ?? 0)), s, 3);
  }
  noiseBar(t, s) {
    this.gone || (this.nz = yt(this.c, this.noise, this.nIn, this.nz, t, s));
  }
  pulse(t) {
    let s = 0;
    for (const n of this.kicks) n <= t && (s = Math.max(s, Math.exp(-(t - n) * 7)));
    return s;
  }
  duck(t, s) {
    const n = this.music.gain, o = this.c.currentTime;
    n.cancelScheduledValues(o), n.setValueAtTime(n.value, o), n.setTargetAtTime(t, o, s);
  }
  retire(t, s = 0.3) {
    if (!this.gone) {
      this.gone = !0, this.music.gain.cancelScheduledValues(t), this.music.gain.setValueAtTime(this.music.gain.value, t), this.music.gain.linearRampToValueAtTime(0, t + s), this.srcs[0].onended = () => this.music.disconnect();
      for (const n of [...this.srcs, this.nz.s]) n.stop(t + s);
    }
  }
}
class Hs {
  constructor(t, s, n) {
    this.E = t, this.R = n?.R ?? t.profile.rhythms[tt(s, t.profile.rhythms.map(() => 1))], this.permit = n?.permit ?? (s() < 0.5 ? 1 : -1);
  }
  E;
  insts = [];
  mods = [];
  live = /* @__PURE__ */ new Map();
  tracks = [];
  amb = null;
  R;
  permit;
  n = 0;
  last = 0;
  plume = 0;
  afx = null;
  junk = [];
  pk = 0;
  dk = 0;
  tex = null;
  drop(t, s) {
    t.push((n) => this.junk.push([n + 3, s]));
  }
  cap(t) {
    const s = this.insts.filter((c) => c.t1 > t + 5e-3);
    if (s.length < (this.E.ctl().lite ? 2 : 4)) return;
    const n = (c) => c.layer === "hats" ? 0 : 1, o = s.reduce((c, a) => (n(a) - n(c) || a.tg - c.tg || a.t0 - c.t0) < 0 ? a : c), e = o.dest.gain;
    e.cancelScheduledValues(t), e.setTargetAtTime(0, t, 5e-3), o.t1 = t, this.E.cut(o, t);
  }
  bt(t) {
    const s = this.E.tr.barAt(t);
    return s ? s.step * 4 : 0.52;
  }
  bar(t) {
    const s = this.E.tr.barAt(t);
    return s ? s.dur : 2.07;
  }
  when(t, s, n) {
    if (t === "now" || t === "bar") return [n];
    if (t === "beat") return [n + this.bt(n)];
    if (t === "phrase") return [this.E.tr.next];
    const o = [];
    for (const e of s.marks)
      if ((e.name === t.mark || t.each && e.name.startsWith(t.mark)) && o.push(this.E.cx(e.at) + (t.beats ?? 0) * this.bt(n)), o.length && !t.each) break;
    return o;
  }
  panX(t, s) {
    if (typeof t.pan == "number") return t.pan;
    const n = t.pan === "track" && s ? this.E.loc().screenX(s) : null;
    return n === null ? 0 : P(2 * n / Math.max(1, this.E.loc().width()) - 1, -0.6, 0.6);
  }
  bus(t, s, n, o, e, c, a = 0) {
    const { ctx: r } = this.E, h = this.E.rig(), l = r.createGain();
    l.gain.value = o * (n ? H(-9) : 1);
    const u = r.createBiquadFilter();
    u.frequency.value = n ? Math.min(e, 1200) : e;
    const f = r.createStereoPanner();
    return f.pan.value = P(this.panX(t, s) + a, -1, 1), l.connect(u).connect(f).connect(c === "hatF" ? h.hatF : h.layer(c)), s && t.pan === "track" && this.tracks.push({ e: s, p: f, dx: a }), { g: l, p: f };
  }
  poll(t) {
    if (!(t - this.last < 0.1)) {
      this.last = t, this.junk = this.junk.filter(([s, n]) => s > t || (n.disconnect(), !1)), this.tracks = this.tracks.filter((s) => this.live.has(s.e.uid));
      for (const s of this.tracks) {
        const n = this.E.loc().screenX(s.e);
        n !== null && s.p.pan.setTargetAtTime(P(P(2 * n / Math.max(1, this.E.loc().width()) - 1, -0.6, 0.6) + s.dx, -1, 1), t, 0.08);
      }
    }
  }
  onBar(t) {
    this.mods = this.mods.filter((e) => e.t1 > t.t - 1), this.insts = this.insts.filter((e) => e.t1 > t.t - 1);
    const s = this.E.score.seed, n = this.E.rig();
    this.plume && n.droneLP.frequency.setTargetAtTime(this.plume + 900 * ss(s + 7, t.n), t.t, 0.6), n.noiseBar(t.t, _(s, 17, t.n) * 6), this.tex && (this.tex.nz = yt(this.E.ctx, n.noise, this.tex.to, this.tex.nz, t.t, _(s, 17, t.n, 1) * 6));
    const o = this.afx;
    if (o) {
      const e = _(s, 13, t.n);
      if (e < (o.g.p ?? 0) && this.E.loc().visible(o.id)) {
        const c = this.E.ctx.createGain();
        c.gain.value = H(o.g.lv + 15.5), c.connect(this.E.rig().layer("cuefx")), this.junk.push([t.t + 3, c]), this.E.play({ t: t.t + Math.min(1 + 2 * Math.floor(e * 16), t.meter - 1) * t.step, v: o.g.voice, m: 0, d: 0.07, g: 1, l: "cuefx" }, c);
      }
    }
  }
  ambient(t) {
    this.endAmbient();
    const s = this.amb = [], n = this.E.specs();
    for (const o of t)
      for (const e of n[o]?.gestures ?? [])
        e.kind === "bed" ? this.bed(e, s, o) : e.kind === "fx" && e.p !== void 0 && (this.afx = { id: o, g: e });
  }
  endAmbient() {
    for (const t of this.amb ?? []) t(this.E.ctx.currentTime, !0);
    this.amb = null, this.afx = null, this.plume = 0;
  }
  bed(t, s, n) {
    const { ctx: o, tr: e, score: c } = this.E, a = this.E.rig(), r = o.currentTime, h = a.droneLP.frequency;
    if (t.layer === "drone") {
      const [l, u] = t.lp ?? [600, 600];
      if (this.plume = l === u || t.glide ? 0 : l, l === u ? h.setTargetAtTime(l, r, 0.4) : t.glide && (h.cancelScheduledValues(r), h.setValueAtTime(Math.min(l, h.value), r), h.linearRampToValueAtTime(u, r + t.glide)), t.tremolo && a.tremDepth.gain.setTargetAtTime(t.tremolo.depth * 0.5, r, 0.5), t.drips) {
        const [f, b] = t.drips, m = (d) => {
          if (this.amb !== s || a.gone) return;
          const v = ot(c.seed, 14, ++this.dk), M = o.createGain();
          M.gain.value = H(-18 + 15.5);
          const g = o.createStereoPanner();
          g.pan.value = (v() - 0.5) * 0.6, M.connect(g).connect(a.layer("cuefx")), this.junk.push([d + 3, g]), this.E.play({ t: d, v: "sonar", m: v() < 0.5 ? C : C - 5, d: 0.35, g: 1, l: "cuefx" }, M), e.at(d + f + (b - f) * v(), m, -1);
        };
        e.at(r + f, m, -1);
      }
    } else if (t.layer === "texture") {
      const l = o.createBiquadFilter();
      l.type = "bandpass", l.frequency.value = 600, l.Q.value = 4;
      const u = o.createGain();
      u.gain.value = 0.7;
      const f = o.createOscillator();
      f.frequency.value = 0.2;
      const b = o.createGain();
      b.gain.value = 0.3, f.connect(b).connect(u.gain);
      const m = o.createGain();
      m.gain.value = H(t.lv + 15.5) * 0.3;
      const d = o.createBiquadFilter();
      d.frequency.value = this.E.loc().visible(n) ? 2e4 : 1200, l.connect(u).connect(m).connect(d).connect(a.layer("cuefx"));
      const v = this.tex = { to: l, nz: yt(o, a.noise, l, null, r, 0) };
      f.start(r), this.drop(s, d), s.push((M) => {
        m.gain.setTargetAtTime(0, M, 0.2), v.nz.s.stop(M + 1.5), f.stop(M + 1.5), this.tex === v && (this.tex = null);
      });
    }
  }
  end(t, s) {
    const n = this.E, o = this.live.get(t);
    this.live.delete(t), n.tr.cancel(t);
    const e = n.ctx.currentTime;
    for (const c of o?.ends ?? []) c(s ? e : Math.max(e, n.cx(o.e.startAt + o.e.duration)), s);
  }
  start(t) {
    const s = this.E;
    if (this.live.has(t.uid)) return;
    const n = s.specs()[t.id];
    if (!n) return;
    const o = s.loc().visible(t.id);
    if (n.offscreen === "skip" && !o) return;
    const e = Math.max(s.cx(t.startAt), s.ctx.currentTime + 0.03), c = [];
    this.live.set(t.uid, { ends: c, e: t });
    for (const a of n.gestures) this.run(a, t, n, c, e, n.offscreen === "submerge" && !o);
  }
  run(t, s, n, o, e, c) {
    const a = this.E, r = a.rig(), h = this.bt(e) / 4, l = this.bar(e), u = a.cx(s.startAt + s.duration);
    if (t.kind === "state")
      a.score.setState(t.to, s.marks[0] ? a.cx(s.marks[0].at) : e);
    else if (t.kind === "transform")
      this.transform(t, s, o, e, l, u);
    else if (t.kind === "layer") {
      this.cap(e);
      const f = this.bus(n, s, c, 1e-4, 2e4, t.layer === "hats" ? "hatF" : "cuep"), b = H(t.lv + 15.5) * (c ? H(-9) : 1);
      f.g.gain.setTargetAtTime(b, e, Math.max(0.01, t.fade[0] * l / 3));
      const m = {
        id: ++this.n,
        voice: t.voice,
        layer: t.layer,
        cycle: t.cycle,
        k: t.k,
        rate: t.rate ?? 1,
        g: 1,
        t0: e,
        t1: t.bars ? e + t.bars * l : 1 / 0,
        sched: e,
        seed: _(a.score.seed, 15, s.uid),
        dest: f.g,
        tg: b
      };
      n.pan === "sweep" && (f.p.pan.setValueAtTime(-0.6, e), f.p.pan.linearRampToValueAtTime(0.6, e + (t.bars ?? 2) * l)), this.insts.push(m);
      const d = t.stop ? this.when({ mark: t.stop }, s, e)[0] : void 0;
      d !== void 0 && (m.t1 = d, f.g.gain.setTargetAtTime(0, d, 4e-3)), o.push((v, M) => {
        const g = M ? 1 : t.fade[1];
        if (this.junk.push([v + g * l + 3, f.p]), d !== void 0 && v > d) return;
        const x = Math.min(v, m.t1);
        f.g.gain.cancelScheduledValues(x), f.g.gain.setTargetAtTime(0, x, Math.max(0.01, g * l / 3)), m.t1 = Math.min(m.t1, x + g * l + 0.05);
      });
    } else if (t.kind === "swell") {
      const f = Math.max(1, u - e), b = t.env === "span" ? [f * 0.45, f * 0.1, f * 0.45] : t.env, m = this.bus(n, s, c, H(t.lv + 15.5), 2e4, "cuefx"), d = { t: e, v: t.voice, m: 0, d: b[0] + b[1] + b[2], g: 1, l: "cuefx" };
      t.voice === "sub" ? Object.assign(d, { f: 36.7, x: [...b, t.glide ?? 0] }) : t.voice === "noiseSwell" ? d.x = t.sweep : Object.assign(d, { m: a.score.harm.cur.pcs[0] + C + 12, d: Math.min(6, f) }), a.tr.at(e, () => a.play(d, m.g), s.uid), t.dip && (r.padF.detune.setTargetAtTime(1200 * Math.log2(1 - t.dip), e, f / 8), r.padF.detune.setTargetAtTime(0, e + f / 2, f / 8)), this.drop(o, m.p), o.push((v, M) => M && m.g.gain.setTargetAtTime(0, v, l / 3));
    } else if (t.kind === "motif" || t.kind === "fx") {
      const f = this.when(t.at, s, e).filter((d) => d >= a.ctx.currentTime - 0.05);
      if (!f.length) return;
      const b = this.bus(n, s, c, H(t.lv + 15.5), t.lp ?? 2e4, "cuefx", t.kind === "motif" ? t.dx ?? 0 : 0);
      this.drop(o, b.p);
      const m = (d) => a.tr.at(d.t, () => a.play(d, b.g), s.uid);
      for (const [d, v] of f.entries()) {
        if (t.kind === "motif") {
          this.motif(t, s, v, h).forEach(m);
          continue;
        }
        const M = t.pitch !== void 0 && t.pitch < 200, g = (x, S, E) => ({
          t: x,
          v: t.voice,
          m: M ? t.pitch : 62,
          f: t.pitch && !M ? t.pitch : void 0,
          d: t.dur ?? 0.3,
          g: S,
          l: "cuefx",
          s: h,
          x: t.voice === "rise" && t.lp ? [t.lp] : t.voice === "skitter" ? [ps(a.score.seed, 16, s.uid, n.gestures.indexOf(t), E)] : void 0
        });
        if (m(g(v, 1, d * 4)), t.echo) for (let x = 1; x <= 3; x++) m(g(v + x * h * 3, Math.pow(t.echo, x), d * 4 + x));
        if (t.duck)
          for (const x of ["drone", "pad"])
            r.lay[x].c.gain.setTargetAtTime(H(-4), v, 0.01), r.lay[x].c.gain.setTargetAtTime(1, v + 1.2, 0.2);
      }
    }
  }
  transform(t, s, n, o, e, c) {
    const a = this.E.rig(), r = t.bars ? o + t.bars * e : c;
    if (t.op === "heldDissonance") {
      const h = (t.until ? this.when(t.until, s, o)[0] : void 0) ?? c;
      this.mods.push({ op: "dis", t0: o, t1: h + this.bar(h) / 2 });
    } else if (t.op === "dropout") {
      const h = this.E.ctl().eBand >= 1 ? ["arp", "bass", "hats", "kick", "melody"] : ["arp", "bass", "melody"];
      this.when(t.at ?? "now", s, o).forEach((l, u) => {
        const f = a.lay[h[u % h.length]].b.gain;
        f.setTargetAtTime(0, l, 0.01), f.setTargetAtTime(1, l + e, e / 6);
      });
    } else if (t.op === "cutLayer") {
      const h = this.when(t.at ?? "now", s, o)[0], l = this.insts.find((f) => f.layer !== "hats" && f.t0 <= h && f.t1 > h), u = l ? l.dest.gain : a.lay.arp.b.gain;
      u.setTargetAtTime(0, h, 2e-3), (!l || l.t1 > h + 4 * e) && u.setTargetAtTime(l ? l.tg : 1, h + 4 * e, e / 3);
    } else
      this.mods.push({ op: t.op, t0: o, t1: r }), t.op === "part" && (a.lay.cuep.c.gain.setTargetAtTime(H(-6), o, e / 6), a.lay.cuep.c.gain.setTargetAtTime(1, r, e / 6)), n.push((h, l) => {
        if (l)
          for (const u of this.mods) u.t1 > h && (u.t1 = h);
      });
  }
  motif(t, s, n, o) {
    const e = this.E.score, c = e.harm.m, a = this.E.profile.motifs[t.motif], r = [];
    if (!a) return r;
    const h = ts(c, a.centre ?? 74) + (t.octave ?? 0) * 7, l = (u, f, b, m) => {
      r.push({ t: n + f * o, v: t.voice, m: dt(c, h + u), d: b * o, g: 1, l: "cuefx", ...m });
    };
    if (a.chord) {
      const u = [];
      for (const f of e.harm.cur.pcs) for (let b = -24; b <= 36; b += 12) C + f + b >= a.chord[0] && C + f + b <= a.chord[1] && u.push(C + f + b);
      (t.hits ?? [0]).forEach((f, b) => r.push({ t: n + f * o, v: t.voice, m: u[b % 2] ?? 60, d: o * 2, g: 1, l: "cuefx" }));
    } else if (a.dna !== void 0) {
      const u = e.mel.dna[a.dna], f = t.augment ?? 1;
      for (const b of a.take ? u.slice(0, a.take) : u) l(b.p, b.s * f, b.l * f, t.detune ? { x: [t.detune] } : void 0);
    } else {
      const u = a.ps.slice();
      let f = 0;
      const b = a.rhythm ? this.R.map((M) => (f += M) - M) : a.ss;
      a.signed && (u[0] = this.permit);
      const m = a.late, d = m ? m.states.indexOf(e.state) : -1, v = m && d >= 0 ? s.marks.find((M) => M.name === m.mark) : void 0;
      m && v && (u[m.at] = m.ps[d]), t.mode === "minor" && (u[1] = u[u.length - 1] = 1), u.forEach(
        (M, g) => l(
          M + (t.mode === "minor" ? -7 : 0),
          b[g],
          a.rhythm ? this.R[g] : a.lens?.[g] ?? a.len ?? 0,
          m && v && g === m.at ? { t: this.E.cx(v.at) } : void 0
        )
      );
    }
    return r;
  }
}
const Bt = [[1, 1, 1, 1], [2, 1, 1], [1, 1, 2], [2, 2], [3, 1], [1, 3], [4], []], Yt = Bt.map((i) => i.length), Gs = [0.55, 0.25, 0.1, 0.07, 0.03];
function es(i) {
  const t = tt(i, Gs), s = t < 4 ? t + 1 : 5 + Math.floor(i() * 3);
  return i() < 0.5 ? -s : s;
}
function ns(i) {
  if (i.length >= 3) {
    const t = i[1].p - i[0].p, s = i[2].p - i[1].p;
    if (t >= 3 && Math.abs(s) >= 2) return !0;
  }
  return i.length >= 2 && i[1].p - i[0].p >= 3 && i[0].l <= 1;
}
function kt(i) {
  for (let t = 0; t < 40; t++) {
    const s = 3 + Math.floor(i() * 4), n = [];
    let o = 0, e = 0, c = 0, a = 0, r = !0;
    for (let h = 0; h < s; h++) {
      h > 0 && (o += es(i)), c = Math.min(c, o), a = Math.max(a, o);
      const l = [1, 2, 2, 3, 4][Math.floor(i() * 5)];
      if (n.push({ p: o, s: e, l }), e += l, e > 15) {
        r = h >= 2;
        break;
      }
    }
    if (r && a - c <= 7 && !ns(n)) return n;
  }
  return [{ p: 0, s: 0, l: 2 }, { p: -1, s: 2, l: 2 }, { p: 1, s: 4, l: 4 }];
}
const Is = (i) => i.reduce((t, s) => Math.max(t, s.s + s.l), 0);
function zs(i, t, s) {
  const n = t.map((e) => ({ ...e })), o = Is(n);
  switch (s) {
    case 0: {
      const e = Math.floor(i() * 7) - 3;
      return n.map((c) => ({ ...c, p: c.p + e }));
    }
    case 1:
      return n.map((e) => ({ ...e, p: -e.p }));
    case 2:
      return n.reverse().map((e) => ({ p: e.p, s: o - e.s - e.l, l: e.l }));
    case 3:
      return n.map((e) => ({ p: e.p, s: e.s * 2, l: e.l * 2 }));
    case 4:
      return n.map((e) => ({ p: e.p, s: Math.floor(e.s / 2), l: Math.max(1, Math.floor(e.l / 2)) }));
    case 5: {
      const e = Math.floor(i() * n.length);
      if (n[e].l < 2) return n;
      const c = i() < 0.5 ? 1 : -1, a = n[e];
      return n.splice(e, 1, { p: a.p + c, s: a.s, l: 1 }, { p: a.p, s: a.s + 1, l: a.l - 1 }), n;
    }
    case 6: {
      const e = 2 + Math.floor(i() * 2), c = i() < 0.5 ? n.slice(0, e) : n.slice(-e), a = c[0].s;
      return c.map((r) => ({ ...r, s: r.s - a }));
    }
    default: {
      const e = i() < 0.5 ? 1 : -1;
      return n.concat(n.map((c) => ({ p: c.p + e, s: c.s + o, l: c.l })));
    }
  }
}
const _s = (i, t) => {
  const s = i.length, n = t.length;
  if (s === 0 || n === 0) return 0;
  let o = Array.from({ length: n + 1 }, (e, c) => c);
  for (let e = 1; e <= s; e++) {
    const c = [e];
    for (let a = 1; a <= n; a++) c[a] = Math.min(o[a] + 1, c[a - 1] + 1, o[a - 1] + (i[e - 1] === t[a - 1] ? 0 : 1));
    o = c;
  }
  return 1 - o[n] / Math.max(s, n);
}, $t = (i) => {
  const t = [];
  for (let s = 1; s < i.length; s++) t.push((i[s].p - i[s - 1].p) * 32 + i[s].l);
  return t;
};
class Ns {
  dna;
  mem = [];
  fallbacks = 0;
  recalled = -99;
  count = 0;
  lastOp = -1;
  lastMaxSim = 0;
  rm;
  constructor(t) {
    this.dna = [kt(t), kt(t), kt(t), kt(t)];
  }
  fill(t, s, n, o, e) {
    const c = this.rm;
    let a = s.length ? s[s.length - 1].p : e, r = 0, h = 0;
    for (const l of n) {
      const u = t.meters[l], f = t.onsets / Math.ceil(u / 4);
      let b = -1;
      for (let m = 0; m * 4 < u; m++) {
        const d = Bt.map((g, x) => {
          let S = Math.exp(-Math.pow(Yt[x] - f, 2) / 1.2);
          return x === b && (S *= 0.6), x === 0 && b === 0 && !t.tHigh && (S = 0), Yt[x] === 0 && f > 1.5 && (S *= 0.3), S + 0.01;
        }), v = tt(c, d);
        b = v;
        let M = m * 4;
        for (const g of Bt[v]) {
          if (M >= u) break;
          const x = l * 32 + M;
          if (!o.has(x)) {
            let S = es(c);
            r !== 0 && Math.sign(r) === Math.sign(h) && c() < 0.4 && (S = Math.sign(r) * Math.abs(S)), Math.abs(a + S - t.centre) > 7 && (S = -S), a = P(a + S, t.centre - 7, t.centre + 7), h = r, r = S, s.push({ p: a, s: l * 16 + M, l: Math.min(g, u - M) });
          }
          M += g;
        }
      }
    }
  }
  cand(t) {
    const s = this.rm, o = tt(s, [0.4, 0.3, 0.2, 0.1]), e = this.dna[o], c = t.centre + Math.floor(s() * 5) - 2, a = [], r = /* @__PURE__ */ new Set(), h = (m, d) => {
      for (const v of m) {
        const M = v.s + d * 16, g = Math.floor(M / 16);
        if (!(g > 3)) {
          a.push({ p: c + v.p, s: M, l: v.l });
          for (let x = 0; x < v.l; x++) r.add(g * 32 + (M % 16 + x));
        }
      }
    };
    h(e, 0), this.fill(t, a, [0, 1], r, c);
    const l = 1 + Ts(s, t.lambda);
    let u = e.map((m) => ({ ...m }));
    for (let m = 0; m < l; m++) {
      const d = tt(s, [1, 1, 1, 1, 1, 1, 1, 1].map((v, M) => M === this.lastOp ? 0.3 : 1));
      this.lastOp = d, u = zs(s, u, d);
    }
    h(u, 2), this.fill(t, a, [2, 3], r, a.length ? a[a.length - 1].p : c);
    const f = t.odd ? [1, 3, 4] : [0, 2, 4], b = a[a.length - 1];
    if (b) {
      const m = [0, 1, -1, 2, -2, 3, -3, 4, -4].find((d) => f.includes(((b.p + d) % 7 + 7) % 7));
      b.p += m ?? 0;
    }
    return a.sort((m, d) => m.s - d.s), a;
  }
  score(t, s) {
    let n = 0, o = 0, e = 0;
    for (const [h, l] of s.entries())
      l.s % 8 === 0 && (n++, t.chords[l.s >> 4]?.some((u) => ((u - Z(t.m, l.p)) % 12 + 12) % 12 === 0) && o++), h && (e += Math.abs(l.p - s[h - 1].p));
    const c = $t(s), a = s.length < 3 ? 0 : Math.max(0, ...this.mem.map((h) => _s(c, h))), r = 1 - e / Math.max(1, s.length - 1) / 4;
    return { s: (n ? o / n : 0.5) + 0.6 * r - 1.5 * a + 0.3, ms: a };
  }
  /** `r` is a stream addressed by the phrase's first bar, so earlier draws elsewhere never shift it. */
  phrase(t, s) {
    this.rm = s, this.count++;
    const n = this.count - this.recalled >= 8;
    let o = [], e = [];
    for (let r = 0; r < 4 && !o.length; r++) {
      e = [];
      for (let h = 0; h < 14 && e.length < 6; h++) {
        const l = this.cand(t);
        ns(l) || e.push({ n: l, ...this.score(t, l) });
      }
      if (!e.length) {
        const h = this.cand(t);
        e.push({ n: h, ...this.score(t, h) });
      }
      o = e.filter((h) => h.ms <= 0.8 || n && h.ms <= 0.92);
    }
    o.length || (o = [e.sort((r, h) => r.ms - h.ms)[0]], this.fallbacks++);
    const c = Math.max(...o.map((r) => r.s)), a = o[tt(this.rm, o.map((r) => Math.exp((r.s - c) / 0.3)))];
    return a.ms > 0.8 && (this.recalled = this.count), this.lastMaxSim = a.ms, a.n.length >= 3 && (this.mem.push($t(a.n)), this.mem.length > 24 && this.mem.shift()), a.n;
  }
}
function Ws(i, t) {
  return P(Math.round(2 + 4 * i * t), 0, 6);
}
function Qs(i, t, s, n, o) {
  const e = P(74 + n + Math.round(4 * (t - 0.5)) - Math.round(2 * s) + Math.round(2 * o), 67, 84);
  return ts(i, e);
}
const St = ["arp", "bass", "hats", "kick", "melody"], Xs = (i, t, s, n) => {
  const o = 2 * s - 2 || 1, e = t % o;
  return i === 0 ? t % s : i === 1 ? s - 1 - t % s : i === 2 ? e < s ? e : o - e : Math.floor(s * Dt(t * 0.6180339887 + n * (Math.SQRT2 - 1)));
};
class Ks {
  constructor(t, s) {
    this.seed = t, this.P = s, this.state = s.initial, this.route = s.home, this.bpm = s.states[s.initial].bpm, this.rh = ot(t, 12), this.mo = ot(t, 11), this.harm = new ks(s), this.mel = new Ns(this.mo), this.phases = [0, 1, 2, 3, 4, 5].map((n) => _(t, 1, n)), this.off = [0, 1, 2, 3, 4, 5, 6].map((n) => _(t, 1, 6 + n));
  }
  seed;
  P;
  /** Draws other modules take at frame-dependent moments (route fills). The score itself never reads it. */
  rh;
  mo;
  harm;
  mel;
  phases;
  state;
  pending = null;
  route;
  bpm;
  steps = 0;
  phrase = 0;
  chords = [];
  pads = [];
  phr = [];
  band = -1;
  kk = [6, 2, 2, 0];
  rot = [0, 0, 0];
  mute = {};
  off = [];
  pivot = !1;
  drift = 0;
  driftT = 0;
  voiced = [];
  rate = 1;
  base = -1;
  meters = [16, 16, 16, 16];
  form = null;
  planner = null;
  pendingDepth = null;
  barForms = [];
  harmBars = [];
  layers = null;
  pendingLayers = null;
  layerSection = null;
  variation = null;
  pendingVariation = null;
  phraseDuty = 2;
  phraseSend = 0;
  attachDepth(t, s) {
    this.pendingDepth = { form: t, planner: s };
  }
  attachLayers(t) {
    this.pendingLayers = t;
  }
  attachVariation(t) {
    this.pendingVariation = t;
  }
  varied(t, s, n, o, e) {
    if (!this.variation || !this.layerSection) return e;
    const c = ["drone", "pad", "bass", "kick", "arp", "hats", "ticks", "pulse", "glint", "melody"].indexOf(t), a = this.variation.micro(this.seed, t, this.layerSection.push[c] ?? 0, s, n, o, this.phrase);
    return { ...e, t: e.t + a.dt, g: e.g * Math.pow(10, a.dB / 20), c: a.ct, p: a.pan, fe: a.flt, at: a.att, du: this.phraseDuty };
  }
  rt(t) {
    return this.P.routes[t] ?? this.P.routes[this.P.home];
  }
  sd() {
    return this.harm.def;
  }
  setState(t, s = !0) {
    s === !0 ? this.apply(t) : this.pending = { s: t, after: s };
  }
  apply(t) {
    this.state = t, this.harm.use(t), this.pending = null;
  }
  setRoute(t, s) {
    if (t !== this.route)
      if (this.route = t, this.pivot = !0, this.form && this.planner) {
        this.form.force(s, "route");
        const n = s % 4;
        for (let o = n; o < 4; o++) {
          const e = s - n + o, c = this.lastPhraseT + this.phraseDurations.slice(0, o).reduce((a, r) => a + r, 0);
          this.setDepthBar(o, e, c);
        }
      } else s % 4 !== 0 && this.chords.length === 4 && this.planChords(s - s % 4, s % 4, !1);
  }
  lastPhraseT = 0;
  phraseDurations = [];
  setDepthBar(t, s, n) {
    if (!this.form || !this.planner) return;
    const o = this.form.at(s, n, this.state), e = this.rt(this.route), c = this.planner.at(s, n, { state: this.state, grav: e.grav, noCad: e.noCad });
    if (this.barForms[t] = o, this.harmBars[t] = c, this.chords[t] = c.chord, this.pads[t] = c.change, St.forEach((a) => this.mute[a] = !this.form.has(o.s, a)), this.layers && (!this.layerSection || this.layerSection.i !== o.s.i)) {
      const r = ["drone", "pad", "bass", "kick", "arp", "hats", "ticks", "pulse", "glint", "melody"].filter((h, l) => !!(o.s.recipe.layers & 1 << l));
      this.layerSection = this.layers.recipe(o.s.i, o.s.n0, o.s.bars, o.arc, r);
    }
  }
  planChords(t, s, n) {
    const o = this.rt(this.route), e = s > 0 ? o.rate : this.rate;
    this.rate = e;
    for (let c = s; c < 4; c++) {
      const a = t + c;
      if (a % e === 0 || c === s && this.pivot) {
        const r = this.pivot ? this.harm.cur : void 0;
        this.chords[c] = this.harm.next(ot(this.seed, 9, a), Math.floor(a / e), 8 / e, o.grav, n, !!o.noCad, r), this.pivot = !1, this.pads[c] = !0;
      } else
        this.chords[c] = this.chords[c - 1], this.pads[c] = !1;
    }
  }
  startPhrase(t, s, n) {
    this.pending && n >= this.pending.after && this.apply(this.pending.s), this.pendingDepth && (this.form = this.pendingDepth.form, this.planner = this.pendingDepth.planner, this.pendingDepth = null), this.pendingLayers && (this.layers = this.pendingLayers, this.pendingLayers = null, this.layerSection = null), this.pendingVariation && (this.variation = this.pendingVariation, this.pendingVariation = null);
    const o = this.rt(this.route);
    if (this.phrase = Math.floor(t / 4), this.lastPhraseT = n, this.variation) {
      const c = this.variation.phraseVar(this.seed, this.phrase, n);
      this.phraseDuty = c.duty, this.phraseSend = c.send;
    }
    this.meters = this.sd().meters ?? [16, 16, 16, 16], s.eBand + (s.lite ? 3 : 0) !== this.band && (this.band = s.eBand + (s.lite ? 3 : 0), this.kk = [lt(6, 12, s.eSlow), lt(2, 5, s.eSlow), lt(2, 8, s.eSlow), s.eBand * 2].map((c) => Math.round(c * (s.lite ? 0.6 : 1)))), this.rot = [0, 1, 2].map((c) => Math.floor(16 * Dt(this.phrase * zt[St[c]] + this.off[c])));
    const e = ss(this.seed, t);
    if (this.chords = [], this.pads = [], this.harmBars = [], this.barForms = [], this.form && this.planner) {
      this.phraseDurations = [];
      let c = n;
      for (let a = 0; a < 4; a++) {
        const r = this.meters[a];
        this.phraseDurations[a] = 60 / this.bpm / 4 * r, this.setDepthBar(a, t + a, c), c += this.phraseDurations[a];
      }
      this.rate = 1;
    } else
      St.forEach((c, a) => this.mute[c] = _(this.seed, 2, t, a) < 0.15 * e), this.rate = _(this.seed, 3, t) < 0.05 + 0.2 * e ? o.rate === 1 ? 2 : 1 : o.rate, this.planChords(t, 0, s.tBand >= 1);
    this.phr = o.dens === 0 ? [] : this.mel.phrase({
      m: this.harm.m,
      centre: Qs(this.harm.m, s.eV, s.fV, o.reg + (this.barForms[0]?.s.recipe.reg ?? 0) * 2, rt(this.phases, 4, n)),
      onsets: Ws(s.eV, Math.max(0, o.dens + (this.barForms[0]?.s.recipe.dens ?? 0) * 0.15) * (0.8 + 0.4 * e)) * (this.mute.melody ? 0.5 : 1),
      lambda: 0.5 + s.qV,
      odd: this.phrase % 2 === 1,
      meters: this.meters,
      chords: this.chords.map((c) => c.pcs),
      tHigh: s.tBand === 2
    }, ot(this.seed, 10, t));
  }
  plan(t, s, n, o) {
    const e = t % 4;
    this.base !== t - e && (this.startPhrase(t - e, n, s), this.base = t - e);
    const c = this.rt(this.route), a = this.sd(), r = this.meters[e], [h, l] = n.tempo === "follow" ? [0, 999] : us;
    this.bpm = P(this.bpm + P(P(a.bpm * (1 + 0.04 * (2 * n.eSlow - 1)), h, l) - this.bpm, -1, 1), h, l);
    const u = 60 / this.bpm / 4, f = u * r, b = this.harmBars[e], m = this.barForms[e], d = b?.chord ?? this.chords[e];
    b?.change && (this.voiced = [...b.voicing]);
    const v = [], M = this.steps, g = this.layers && this.layerSection ? this.layers.bar(t, M, r, this.layerSection) : null, x = P(0.04 + 0.1 * n.qSlow + 0.04 * rt(this.phases, 5, s), 0, 0.18), S = (y) => s + y * u + (y % 2 === 1 ? x * u : 0), E = {};
    for (const y of o) s >= y.t0 && s < y.t1 && (E[y.op] = y);
    const Tt = E.thin || a.thin || c.sparse, et = E.quicken ? 2 : 0, at = n.eBand, p = (y, w = !0) => w && !Tt && !this.mute[y] && c.gain[y] !== -60, k = (y, w) => !E.part || y.f !== 2 && (w !== "hats" || y.f === 1), R = (y) => E.quicken && y.f === 2 ? 0.8 : y.g;
    if (this.pads[e] || E.sus || E.resolve || E.dis) {
      const y = E.sus || E.resolve && s < E.resolve.t0 + (E.resolve.t1 - E.resolve.t0) / 2 ? qt(this.harm.m, d.deg, 2).pcs.map((hs) => hs + (m?.centre ?? 0)) : d.pcs;
      (E.sus || E.resolve || E.dis) && (this.voiced = vs(this.voiced, y.slice(0, 3)));
      const w = this.voiced.slice();
      d.add9 && w.push(C + d.pcs[3] + 12), d.sev && w.push(C + d.pcs[3]), E.dis && w.push(this.voiced[2] + 1), n.lite && (w.length = Math.min(w.length, 2));
      const Q = a.drift?.sd ?? 0, X = Math.exp(-Math.max(1e-3, s - this.driftT) / (a.drift?.tau ?? 30));
      this.driftT = s, this.drift = this.drift * X + 0.7 * Q * Math.sqrt(1 - X * X) * ds(ot(this.seed, 8, t));
      const nt = P(this.drift, -Q, Q) + (n.tBand === 2 ? 4 : 0), A = b ? (b.p.at[b.slot + 1] ?? b.p.len) - b.p.at[b.slot] : this.rate, it = { t: s, v: "pad", m: 0, d: f * (E.sus || E.resolve ? 1 : A) + 0.35, g: 1, l: "pad", x: w, kind: Math.round(nt * 10) };
      v.push(g ? this.varied("pad", t, 0, n.lite, it) : it);
    }
    const F = this.voiced.length ? this.voiced.slice(0, 3) : [57, 60, 64], D = [F[0] + 12, F[1] + 12, F[2] + 12, F[0] + 24], q = C + d.pcs[0], V = q - 12 * Math.ceil((q - 46) / 12), z = p("arp") && (!g || g.on.includes("arp")), j = p("bass") && (!g || g.on.includes("bass")), B = p("hats", at >= 1 || !!c.hatsOnly || !!E.doubleTime) && (!g || g.on.includes("hats")), W = p("kick", at >= 1) && (!g || g.on.includes("kick")), [Ot, wt, is] = this.kk, os = P(Ot + et, 1, 14), as = P(wt + et, 1, 14), jt = P(Math.max(is + et, E.quicken ? 6 : 0) - (E.part ? 2 : 0), 1, 14), Ht = c.half ? 2 : 1, cs = this.kk[3] === 4;
    for (let y = 0; y < r; y++) {
      const w = g?.hits.arp?.filter((A) => Math.floor(A.s) === y) ?? [], Q = g?.hits.bass?.filter((A) => Math.floor(A.s) === y && k(A, "bass")) ?? [], X = g?.hits.hats?.filter((A) => Math.floor(A.s) === y && k(A, "hats")) ?? [], nt = g?.hits.kick?.filter((A) => Math.floor(A.s) === y && k(A, "kick")) ?? [];
      if (z && (g ? w.length > 0 : y % Ht === 0 && ct(os, 16, y, this.rot[0])))
        for (const A of g ? w : [{ s: y, g: 1, o: 0, q: y, c: 0, f: 0 }]) {
          const it = g ? [D[Xs(A.o, A.q, D.length, A.c)], ...D.slice(1)] : D;
          (!g || k(A, "arp")) && v.push(this.varied("arp", t, A.s, n.lite, { t: S(A.s), v: "arp", m: 0, d: u * 0.85 * (g ? 1 : Ht), g: g ? R(A) : A.g, l: "arp", x: it, s: u }));
        }
      if (j && (g ? Q.length > 0 : ct(as, 16, y, this.rot[1])))
        for (const A of g ? Q : [{ s: y, g: 1 }]) {
          const it = at >= 1 && (y + t) % 4 === 3 ? V + (y % 8 === 3 ? 7 : 12) : V;
          v.push(this.varied("bass", t, A.s, n.lite, { t: S(A.s), v: at === 2 && !a.noSaw ? "bassSaw" : "bass", m: it, d: u * 1.6, g: g ? R(A) : A.g, l: "bass" }));
        }
      if (B && (g ? X.length > 0 : ct(jt, 16, y, this.rot[2])))
        for (const A of g ? X : [{ s: y, g: y % 4 === 2 ? 1 : 0.6, f: 0 }]) v.push(this.varied("hats", t, A.s, n.lite, { t: S(A.s), v: "hat", m: 0, d: 0.04, g: g ? R(A) : A.g, l: "hats" }));
      if (B && E.doubleTime && ct(jt, 16, y + 1, this.rot[2] + 3) && v.push({ t: S(y) + u / 2, v: "hat", m: 0, d: 0.03, g: 0.45, l: "hats" }), W && (g ? nt.length > 0 : cs ? y % 4 === 0 : y === 0 || y === 8))
        for (const A of g ? nt : [{ s: y, g: y === 0 ? 1 : 0.8 }]) v.push(this.varied("kick", t, A.s, n.lite, { t: S(A.s), v: "kick", m: 0, d: 0.3, g: g ? R(A) : A.g, l: "kick" }));
    }
    if (g) {
      const y = _(this.seed, 19, g.sec.i) < 0.5 ? "droplet" : "clack";
      for (const w of g.hits.ticks ?? []) k(w, "ticks") && p("ticks") && g.on.includes("ticks") && v.push(this.varied("ticks", t, w.s, n.lite, { t: S(w.s), v: y, m: 0, d: 0.08, g: R(w), l: "ticks" }));
      for (const w of g.hits.pulse ?? []) k(w, "pulse") && p("pulse") && g.on.includes("pulse") && v.push(this.varied("pulse", t, w.s, n.lite, { t: S(w.s), v: "station", m: C + d.pcs[0] + 36, d: 0.35, g: R(w) * 0.5, l: "pulse" }));
      for (const w of g.hits.glint ?? []) k(w, "glint") && p("glint") && g.on.includes("glint") && v.push(this.varied("glint", t, w.s, n.lite, { t: S(w.s), v: "bell", m: C + d.pcs[w.q % Math.min(3, d.pcs.length)] + 24, d: 1.2, g: R(w) * 0.35, l: "glint" }));
    }
    if (c.sparse && t % 2 === 0) {
      const y = _(this.seed, 7, t);
      if (y < 0.6) {
        const w = Math.floor(y * 20);
        v.push(this.varied("melody", t, w, n.lite, { t: S(w), v: "sonar", m: 98 + (y < 0.3 ? 0 : 7) + (m?.centre ?? 0), d: 0.35, g: 0.5, l: "melody" }));
      }
    }
    if (!this.mute.melody && c.dens > 0 && !c.sparse) {
      const y = this.harm.m;
      for (const w of this.phr) {
        const Q = w.s % 16;
        if (Math.floor(w.s / 16) !== e || Q >= r) continue;
        let X = dt(y, w.p) + (m?.centre ?? 0);
        (Q === 0 || Q === 8) && !d.pcs.some((A) => ((A + C - X) % 12 + 12) % 12 === 0) && _(this.seed, 4, t, w.s) < 0.8 && (X = ys(d.pcs, X)), n.tBand === 2 && Q % 4 === 2 && w.l <= 1 && _(this.seed, 5, t, w.s) < 0.15 && (X = dt(y, w.p - 1));
        const nt = a.jitter ? (_(this.seed, 6, t, w.s) - 0.5) * 0.06 * u : 0;
        v.push(this.varied("melody", t, w.s, n.lite, { t: S(Q) + nt, v: c.bell ? "bell" : "lead", m: X, d: w.l * u * 0.95, g: 1, l: "melody", kind: a.melKind ?? 0 }));
      }
    }
    this.steps += r;
    const ft = this.variation?.drift(this.seed, s), rs = {
      arpHz: 800 * Math.pow(2, 0.5 * rt(this.phases, 1, s)) * (1 + 0.4 * n.eV),
      padHz: (a.padMul ?? 1) * (900 + 600 * n.dl) * Math.pow(2, 0.4 * rt(this.phases, 2, s)),
      echoFb: P(0.25 + 0.15 * n.fV + 0.05 * rt(this.phases, 0, s), 0.2, 0.45),
      ...ft ? { tilt: ft.tilt, width: ft.width, send: ft.send + this.phraseSend } : {}
    };
    return { n: t, t: s, dur: f, step: u, meter: r, bpm: this.bpm, evs: v, par: rs, st: M, tones: F, root: V, pcs: d.pcs };
  }
  pulses(t, s, n, o, e, c) {
    const a = [], r = t.layer === "hats";
    for (const h of s) {
      if (h.t >= o || h.t + h.dur <= n) continue;
      const l = {};
      for (const d of c) h.t >= d.t0 && h.t < d.t1 && (l[d.op] = d);
      const u = t.rate * (l.doubleTime ? 2 : 1), f = t.cycle, b = Math.min(f - 2, Math.round(lt(t.k[0], t.k[2], e.eSlow)) + (l.quicken ? 2 : 0)), m = Math.floor(f * Dt(Math.floor(h.n / 4) * zt[t.layer] + t.seed));
      for (let d = 0, v = Math.round(h.meter * u); d < v; d++) {
        const M = h.t + d / u * h.step, g = Math.round(h.st * u) + d;
        if (M < n || M >= o || M < t.t0 || M >= t.t1 || !ct(b, f, g, m)) continue;
        const x = t.layer === "harvest" ? P(h.tones[g % 3] + 12 * Math.round((70 - h.tones[g % 3]) / 12), 67, 74) : t.layer === "load" ? h.root - 12 + g % 2 * 7 : t.layer === "station" ? C + h.pcs[g % 2 * 2] + 36 : t.layer === "pack" || r ? 0 : h.tones[g % 3] + 12;
        a.push({ t: M, v: t.voice, m: x, d: t.layer === "pack" ? 0.08 : r ? 0.025 : h.step * 1.2 / u, g: 1, l: r ? "hats" : "cuep", inst: t, s: h.step });
      }
    }
    return a;
  }
}
const Us = ["kick", "bass", "bassSaw", "sub", "pad"], Ys = { bell: 1.3, cluster: 1.4, boom: 1.3, station: 0.45, impact: 0.45, ping: 0.4, sonar: 0.4 }, Jt = (i) => i === "hats" ? 0 : i === "cuefx" ? 1 : i === "arp" ? 2 : 3;
function $s(i) {
  const { ctx: t, profile: s } = i, n = new Ks(i.seed, s), o = Cs(t, Gt(i.seed ^ 1540483477), i.master.hp, i.master.ui);
  let e = null, c = null, a = null, r = 24, h = [], l = 0, u = null, f = -9, b = 0, m = null, d = !1;
  const v = (p) => h.reduce((k, R) => R.t <= p && R.end > p ? k + R.w : k, 0), M = (p, k, R, F, D) => {
    const q = [p.t, ...h.filter((V) => V.t > p.t && V.t < R).map((V) => V.t)].sort((V, z) => V - z);
    for (const V of q)
      for (; v(V) + k > r; ) {
        const z = h.filter((B) => B.sg && B.t <= V && B.end > V && B.r <= D);
        if (!z.length) {
          if (F) break;
          return !1;
        }
        const j = z.reduce((B, W) => (W.r - B.r || W.q - B.q || W.t - B.t) < 0 ? W : B);
        j.sg.gain.setTargetAtTime(0, V, 5e-3), j.sg = null, j.end = V + 0.02;
      }
    return !0;
  }, g = (p, k) => {
    const R = At[p.v];
    if (!R || !e || e.gone) return;
    const F = t.currentTime;
    if (p.t < F - 0.01 && p.v !== "sub" && p.v !== "pad")
      return;
    h = h.filter((wt) => wt.end > F);
    const D = Us.includes(p.v), q = p.v === "pad" ? p.x?.length ?? 3 : 1, V = p.g * (k instanceof GainNode ? k.gain.value : 1), z = p.t + Math.max(p.d, Ys[p.v] ?? 0) + 0.05;
    if (!M(p, q, z, D, D ? 9 : Jt(p.l)))
      return;
    const j = D ? null : t.createGain();
    j?.connect(k);
    let B = j ?? k, W = null;
    p.p !== void 0 && (W = t.createStereoPanner(), W.pan.setValueAtTime(P(p.p, -1, 1), p.t), W.connect(B), B = W), R(e, B, p), W && window.setTimeout(() => W?.disconnect(), Math.max(1e3, (p.d + 2) * 1e3)), h.push({ t: p.t, end: z, w: q, r: Jt(p.l), q: V, sg: j, o: p.inst, row: void 0 });
  }, x = {
    bar(p) {
      e.applyPar(p.par, p.t, p.step), c.onBar(p), i.bar(p.n, i.fromCx(p.t)), m || (m = Promise.all([import("./form-CVIPKVGW.js"), import("./harmony-DSYJUCao.js"), import("./layers-BVnSgvBf.js"), import("./variation-Dxr4fR1Z.js")]).then(([k, R, F, D]) => {
        const q = k.createForm(i.seed, { centres: s.centres, visit: i.visit, lite: d });
        n.attachDepth(q, R.createHarmony(i.seed, s, q)), n.attachLayers(new F.Layers(i.seed, d)), n.attachVariation(D);
      }).catch(() => {
        m = null;
      }));
    },
    play(p) {
      const k = p.inst?.dest ?? Ps(e, p);
      g(p, k);
    }
  }, S = (p) => (k) => a && a.bars.length ? Math.max(k, i.fromCx(p(i.cx(k)))) : k, E = S((p) => a.downbeatAtOrAfter(p)), Tt = S((p) => a.beatAtOrAfter(p)), et = () => {
    if (!a || !e) return;
    const p = t.currentTime;
    a.wake(), c.poll(p);
    const k = i.ctl();
    let R = 1200 * Math.pow(2, 2.1 * (0.6 * k.eFast + 0.4 * (1 - k.fV)));
    const F = s.states[n.state]?.lpCap;
    F && (R = Math.min(R, F)), !(p - l < 0.1) && (l = p, e.stateLP.frequency.setTargetAtTime(P(R, 400, 9e3), p, 0.3));
  };
  return {
    begin(p, k) {
      d = p.lite, r = p.lite ? 12 : 24, h = [], l = 0, e && e.retire(t.currentTime), e = new js(o, Gt(i.seed ^ 461845907), p.lite, s);
      const R = {
        ctx: t,
        rig: () => e,
        score: n,
        get tr() {
          return a;
        },
        profile: s,
        specs: i.specs,
        loc: i.loc,
        cx: i.cx,
        play: g,
        cut(D, q) {
          for (const V of h) V.o === D && (V.end = V.t >= q ? V.t : Math.min(V.end, q + 0.02));
        },
        ctl: i.ctl
      };
      a = new i.Transport(
        () => t.currentTime,
        (D, q) => n.plan(D, q, i.ctl(), c.mods),
        x,
        (D) => {
          for (const q of c.insts) {
            const V = Math.min(D, q.t1);
            if (!(q.sched >= V)) {
              for (const z of n.pulses(q, a.bars, q.sched, V, i.ctl(), c.mods)) x.play(z);
              q.sched = V;
            }
          }
        }
      ), c = new Hs(R, n.mo, u ?? void 0), u = { R: c.R, permit: c.permit }, n.setState(p.state ?? s.initial, !0), n.route = p.route ?? s.home, e.setRoute(n.route, t.currentTime, 0.01);
      const F = Math.max(t.currentTime + 0.1, k ?? 0);
      a.start(F), a.n = b, e.music.gain.setValueAtTime(1e-4, t.currentTime), e.music.gain.setTargetAtTime(p.level, t.currentTime, 0.5), et(), c.ambient(p.ambient);
    },
    end(p, k = 0.3) {
      c?.endAmbient(), e && !e.gone && e.retire(Math.max(t.currentTime, p ?? 0), k), a && (b = a.n), a?.jobs.splice(0);
    },
    wake: et,
    route(p) {
      if (!e || !a) return;
      const k = t.currentTime, R = a.barAt(k), F = a.bars.find((q) => q.t >= k + 0.08)?.t ?? a.next;
      e.setRoute(p, F, (R ? R.dur : 2) / 4), n.setRoute(p, a.n);
      const D = R ? R.step * 4 : 0.5;
      if (F - k >= D && a.n - f >= 2) {
        f = a.n;
        const q = n.rh() < 0.5, V = R ? R.step : 0.13, z = (n.voiced[0] ?? 57) + 12;
        for (let j = 0; j < 4; j++) {
          const B = F - D + j * V;
          x.play(q ? { t: B, v: "hat", m: 0, d: 0.03, g: 0.7, l: "hats" } : { t: B, v: "arp", m: 0, d: V * 0.8, g: 0.8, l: "arp", x: [z + j * 3, z + j * 3, z + j * 3], s: V });
        }
      }
    },
    duck(p, k) {
      e?.duck(p, k);
    },
    cueStart(p) {
      c?.start(p);
    },
    cueEnd(p, k) {
      c?.end(p, k);
    },
    ambient(p) {
      c?.ambient(p);
    },
    setState(p) {
      n.setState(p, !0);
    },
    blip(p) {
      const k = o.ui, R = { ...o, wd: e?.wd ?? [], kicks: [], padL: k, padR: k, arpF: k, hatF: k, layer: () => k }, F = t.currentTime + 0.01;
      if (p === "ok")
        for (const [D, q, V] of [[0, 0.6, 784], [0.1, 0.5, 1175], [0.27, 0.15, 1175]]) At.ping(R, k, { t: F + D, v: "ping", m: 0, d: 0.3, g: q, l: "cuefx", f: V });
      else At.droplet(R, k, { t: F, v: "droplet", m: 0, d: 0.07, g: 0.6, l: "cuefx" });
    },
    pulse() {
      return e ? e.pulse(t.currentTime - (t.outputLatency ?? t.baseLatency ?? 0)) : 0;
    },
    beat() {
      if (!a) return null;
      const p = t.currentTime, k = a.barAt(p);
      if (!k) return null;
      const R = k.step * 4, F = Math.max(0, (p - k.t) / R);
      return {
        bar: k.n,
        beat: Math.floor(F),
        phase: F - Math.floor(F),
        bpm: k.bpm,
        meter: k.meter === 14 ? 14 : 16,
        nextDownbeat: i.fromCx(k.t + k.dur)
      };
    },
    nextDownbeat: E,
    nextBeat: Tt
  };
}
const ee = "generated";
async function Js(i) {
  const t = i.profile ?? (await import("./default-profile-C8NuHhOV.js")).DEFAULT_PROFILE;
  return $s({ ...i, profile: t });
}
const st = -60, Zs = {
  Home: { gain: {}, grav: [1, 4, 7], rate: 1, dens: 1, reg: 0 },
  About: { gain: { pad: 3, hats: -6, kick: -6 }, grav: [3, 4, 1], rate: 1, dens: 0.7, reg: 2 },
  Projects: { gain: { arp: 3, cuep: 3 }, grav: [1, 5, 6], rate: 1, dens: 0.9, reg: 0 },
  Roadmap: { gain: { pad: 2 }, grav: [1, 6, 7], rate: 2, dens: 0.6, reg: -2, half: !0 },
  Faq: { gain: { arp: -4, kick: st }, grav: [4, 1], rate: 1, dens: 0.5, reg: 3, hatsOnly: !0 },
  Join: { gain: { pad: 3, hats: -6, kick: -6, arp: 2 }, grav: [3, 7], rate: 1, dens: 0.8, reg: 2 },
  Credits: { gain: { pad: 3, kick: st }, grav: [1, 4], rate: 2, dens: 0.5, reg: 5, bell: !0 },
  Play: { gain: { pad: 3, hats: -6, kick: -6 }, grav: [3, 4, 1], rate: 1, dens: 0.7, reg: 2 },
  NotFound: {
    gain: { pad: -9, arp: st, bass: st, hats: st, kick: st, melody: st },
    grav: [7, 4],
    rate: 2,
    dens: 0,
    reg: -3,
    sparse: !0,
    noCad: !0,
    droneDb: 3
  }
}, te = {
  name: "kolto",
  scales: [
    [0, 2, 3, 5, 7, 9, 10],
    [0, 1, 3, 5, 7, 8, 10],
    [0, 2, 4, 5, 7, 9, 10],
    [0, 2, 3, 5, 7, 8, 10]
  ],
  states: {
    R0: { mode: 0, bpm: 116 },
    R1: { mode: 1, bpm: 112, meters: [16, 14, 16, 14], drift: { sd: 7, tau: 20 }, jitter: !0, row: [1, 0, 0.4] },
    R2: { mode: 2, bpm: 104, noSaw: !0, padMul: 1.23, seventh: !0 },
    R3: {
      mode: 3,
      bpm: 98,
      thin: !0,
      drift: { sd: 12, tau: 30 },
      penult: [0, 1, 2, 4, 5],
      row: [4, 0, 0],
      melKind: 1,
      lpCap: 900
    },
    T1: { mode: 0, bpm: 116 },
    T2: { mode: 0, bpm: 116 },
    T3: { mode: 0, bpm: 116 }
  },
  initial: "R0",
  routes: Zs,
  home: "Home",
  rhythms: [[2, 2, 2, 2], [3, 1, 2, 2], [2, 1, 1, 4], [1, 1, 2, 4], [3, 1, 1, 3], [2, 2, 1, 3]],
  motifs: {
    panel: { ps: [0, 2, 4, 7, 5, 4], ss: [0, 2, 4, 6, 10, 14], len: 3, lens: { 3: 4 } },
    security: { ps: [2, 1, 0], ss: [0, 3, 6], len: 3 },
    court: {
      ps: [0, 1, 2, 4, 5],
      ss: [0, 4, 8, 12, 16],
      len: 4,
      centre: 72,
      late: { states: ["T1", "T2", "T3"], mark: "verdict", at: 4, ps: [2, 4, 0] }
    },
    ancient: { ps: [3, 4], ss: [0, 8], len: 10 },
    permit: { ps: [1, 0], ss: [0, 4], len: 6, signed: !0 },
    rep: { ps: [0, -2, -1, 0], rhythm: !0 },
    sith: { ps: [0, -3, -2, -1], rhythm: !0 },
    dock: { chord: [60, 67] },
    swim: { dna: 0 },
    detuned: { dna: 1 },
    minor: { dna: 2, take: 3 }
  }
}, T = (i, t = "track", s = "submerge") => ({ gestures: i, pan: t, offscreen: s }), L = (i, t = !1, s = 0) => ({ mark: i, each: t, beats: s }), O = (i, t, s, n, o = {}) => ({ kind: "motif", motif: i, voice: t, lv: s, at: n, ...o }), K = (i, t, s, n = {}) => ({ kind: "fx", voice: i, lv: t, at: s, ...n }), Ct = (i, t, s, n = {}) => ({ kind: "swell", voice: i, lv: t, env: s, ...n }), J = (i, t = {}) => ({ kind: "transform", op: i, ...t }), ht = (i, t, s = {}) => ({ kind: "bed", layer: i, lv: t, ...s }), ut = (i, t, s, n, o, e, c = {}) => ({ kind: "layer", layer: i, voice: t, cycle: s, k: n, lv: o, fade: e, ...c }), Vt = (i = {}) => ut("load", "pulse25", 14, [4, 5, 6], -12, [1, 1], i), Zt = (i = {}) => ut("pack", "clack", 10, [3, 3, 4], -14, [0.25, 1], i), Et = (i, t, s) => O("dock", "stab", t, i, { hits: s }), Ft = (i, t) => Ct("sub", i, t), ne = {
  V1: T([ht("drone", -6, { lp: [300, 1200] })], "center", "play"),
  V1x: T([ht("drone", -8, { lp: [220, 220], tremolo: { hz: 0.3, depth: 0.3 }, drips: [3, 9] })], "center", "play"),
  F1: T([ht("texture", -24)]),
  A1: T([ht("pad", -10)], "center", "play"),
  A2: T([K("droplet", -26, "beat", { p: 0.5 })], "track", "skip"),
  A3: T([], "center", "play"),
  V2: T([ut("harvest", "pulse12", 12, [3, 4, 5], -12, [1, 2])]),
  A4: T([Zt()]),
  A5: T([Vt(), O("rep", "pulse25", -9, L("mid"))]),
  A6: T([Vt(), O("sith", "pulse25", -9, L("mid"))]),
  D1: T([Et(L("fee"), -8, [0, 6]), Et(L("blink", !0), -10, [0])]),
  D2: T([K("rise", -12, L("liftoff"), { dur: 1.5 })]),
  F2: T([Ct("noiseSwell", -10, "span", { sweep: [300, 900], dip: 0.2 })]),
  A7: T([O("permit", "pulse50", -10, L("tick", !1, -1))]),
  S1: T([Ct("glideDown", -14, "span", { glide: -12 })]),
  S2: T([ut("station", "station", 9, [2, 3, 4], -14, [0.25, 1]), K("tick", -16, L("flash"))]),
  S3: T([O("panel", "pulse25", -12, "bar")]),
  D3: T([K("swoosh", -14, "now", { dur: 1.2 }), O("sith", "pulse25", -9, "beat")]),
  F3: T([K("skitter", -18, L("chase1"), { dur: 1.5 }), K("skitter", -18, L("chase2"), { dur: 1.5 })]),
  C1: T([J("heldDissonance", { until: L("security"), lv: -14 })], "center"),
  D4: T([ut("hats", "hat", 16, [12, 12, 12], -14, [0, 0], { rate: 2, bars: 2 })], "sweep"),
  V3: T([Ft(-16, [3, 4, 3])], "center"),
  F4: T([J("quicken")], "center"),
  S4: T([K("ping", -12, L("pulse"), { echo: 0.6, pitch: 1175 })]),
  A8: T([O("security", "stab", -10, "bar", { lp: 1200 })]),
  D5: T([O("sith", "pulse25", -9, L("landed", !1, 4), { octave: -1 })]),
  C2: T([O("court", "bell", -10, "bar")]),
  F5: T([O("swim", "lead", -10, "bar", { augment: 2 }), J("part")]),
  S5: T([J("sus", { bars: 2 }), O("ancient", "bell", -12, "bar")], "center"),
  "R1-a": T([Ft(-16, [3, 9, 3]), K("impact", -10, L("ram", !0))]),
  "R1-b": T([K("cluster", -20, L("scream"), { pitch: 74 })], "center"),
  "R1-c": T([J("doubleTime")], "center"),
  "R1-d": T([J("dropout", { at: L("dark", !0), bars: 1 })], "center"),
  "R1-e": T([O("panel", "pulse25", -14, "bar", { mode: "minor" })]),
  "R1-f": T([O("detuned", "lead", -14, "bar", { detune: 25 })]),
  "R1-g": T([J("cutLayer", { at: L("lightsOut") })], "center"),
  "R2-a": T([K("boom", -10, L("flash"), { duck: !0 }), { kind: "state", to: "R2", at: "phrase" }]),
  "R2-b": T([Ft(-16, "span"), J("resolve", { bars: 2 })], "center"),
  "R2-c": T([O("security", "pulse50", -16, "bar"), K("ping", -16, L("ring"), { pitch: 1175 })]),
  "R2-d": T([Zt({ stop: "doors" })]),
  "R3-a": T([ht("drone", -8, { lp: [1200, 220], glide: 8 }), J("thin", { bars: 2 }), { kind: "state", to: "R3", at: "phrase" }], "center", "play"),
  "R3-b": T([K("rise", -14, L("liftoff"), { dur: 1.5, lp: 700 })]),
  "R3-c": T([Vt({ rate: 0.5 })]),
  "R3-d": T([Et(L("blink", !0), -10, [0])]),
  "R3-e": T([O("minor", "lead", -14, "bar", { octave: -1 })]),
  "T1-a": T([O("rep", "pulse25", -9, L("token"), { dx: -0.1 }), O("sith", "pulse25", -9, L("token"), { dx: 0.1 })])
};
function ie(i) {
  return Js({ ...i, profile: te });
}
export {
  ne as CUES,
  ie as create,
  ee as kind
};
