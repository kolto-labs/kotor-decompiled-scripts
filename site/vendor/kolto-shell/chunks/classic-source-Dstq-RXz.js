import { b as M, p as v, s as T, a as S, c as B, S as d, B as y, d as b } from "./audio-dLjQCUZL.js";
const m = (e, c, o) => Math.min(o, Math.max(c, e)), w = (e) => Math.pow(10, e / 20);
function x(e, c) {
  const o = e.createBiquadFilter();
  return o.type = c, o.frequency.value = 1e3, o.gain.value = 0, o;
}
function C(e) {
  const c = e.sampleRate, o = Math.floor(c * 0.012), p = e.createBuffer(2, Math.floor(c * 1.6), c);
  let a = 795580957;
  for (let n = 0; n < 2; n++) {
    const r = p.getChannelData(n);
    for (let i = o; i < r.length; i++)
      a = Math.imul(a, 1664525) + 1013904223 >>> 0, r[i] = (a / 2147483648 - 1) * Math.exp(-(i - o) / c / 0.35);
  }
  return p;
}
function q(e, c, o) {
  const p = e.createGain(), a = x(e, "lowshelf"), n = x(e, "highshelf");
  p.connect(a).connect(n);
  const r = { ctx: e, out: c, lite: o, inp: p, lo: a, hi: n, wa: [], wb: [], send: null };
  if (o)
    return n.connect(c), r;
  const i = e.createChannelSplitter(2), t = e.createChannelMerger(2);
  n.connect(i);
  for (let l = 0; l < 2; l++) {
    const h = e.createGain(), g = e.createGain();
    i.connect(h, l).connect(t, 0, l), i.connect(g, l).connect(t, 0, 1 - l), r.wa.push(h), r.wb.push(g);
  }
  t.connect(c);
  const u = r.send = e.createGain(), f = e.createConvolver();
  f.buffer = C(e);
  const s = e.createBiquadFilter();
  return s.type = "lowpass", s.frequency.value = 2500, t.connect(u).connect(f).connect(s).connect(c), r;
}
function A() {
  let e = "light", c = null, o = null, p = !1, a = -1;
  const n = { tilt: 0, width: 1, send: -30, level: 0 }, r = (t, u, f) => {
    const s = (l, h) => {
      f > 0 ? l.setTargetAtTime(h, u, f) : l.setValueAtTime(h, u);
    };
    s(t.lo.gain, -n.tilt / 2), s(t.hi.gain, n.tilt / 2);
    for (const l of t.wa) s(l.gain, (1 + n.width) / 2);
    for (const l of t.wb) s(l.gain, (1 - n.width) / 2);
    t.send && s(t.send.gain, w(n.send)), t.inp.gain.setTargetAtTime(w(n.level), u, f > 0 ? 8 : 1e-3);
  }, i = (t) => e === "none" ? t.out : ((!o || o.ctx !== t.ctx || o.out !== t.out || o.lite !== p) && (o = q(t.ctx, t.out, p), r(o, t.ctx.currentTime, 0)), o.inp);
  return {
    start(t) {
      c = { ctx: t.ctx, out: t.out }, t.treatment && (e = t.treatment), p = !!t.lite, a = S({ ctx: t.ctx, out: i(c), at: t.at });
    },
    stop(t, u) {
      T(t, u);
    },
    pulse: () => v(),
    blip: M,
    beat(t) {
      if (a < 0 || t < a) return null;
      const u = (t - a) / b, f = Math.floor(u / d), s = (u - f * d) / 4;
      return { bar: f, beat: Math.floor(s), phase: s - Math.floor(s), bpm: y, meter: d, nextDownbeat: a + (f + 1) * d * b };
    },
    pitch: { centre: 67, scale: [0, 2, 3, 5, 7, 8, 10] },
    treat(t) {
      n.tilt = m(t.tilt ?? n.tilt, -2, 2), n.width = m(t.width ?? n.width, 0.8, 1.1), n.send = m(t.send ?? n.send, -30, -18), n.level = m(t.level ?? n.level, -1.5, 1.5), t.mode && t.mode !== e && (e = t.mode, c && B(i(c))), o && c && e === "light" && r(o, c.ctx.currentTime, 0.05);
    }
  };
}
const P = A();
export {
  P as classicSource
};
