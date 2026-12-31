const Be = 132, Pe = 16, M = (n, o) => ({ notes: n, bass: o, arp: [...n.map((t) => t + 12), n[0] + 24] }), re = {
  Gm: M([55, 58, 62], 43),
  Cm: M([55, 60, 63], 36),
  D: M([54, 57, 62], 38),
  Eb: M([55, 58, 63], 39),
  F: M([57, 60, 65], 41),
  Bb: M([58, 62, 65], 46)
}, e = 0, x = -1, O = (n) => n.split(" "), Z = {
  name: "intro",
  chords: O("Gm Gm Eb F Gm Gm Cm D"),
  lead: [
    null,
    null,
    null,
    null,
    [67, e, e, e, e, e, e, e, 74, e, e, e, e, e, e, e],
    [e, e, e, e, e, e, e, e, 75, e, e, e, 74, e, e, e],
    [72, e, e, e, e, e, 75, e, e, e, 79, e, e, e, e, e],
    [78, e, e, e, e, e, e, e, e, e, e, e, x, e, e, e]
  ],
  parts: (n) => ({
    arp: !0,
    pad: !0,
    kick: n >= 4 ? "four" : n >= 2 ? "half" : void 0,
    bass: n >= 4,
    hats: n >= 6 ? 1 : 0,
    roll: n === 7
  }),
  sweep: [260, 4200, 8, "up"]
}, $ = [
  [67, e, e, 74, e, e, 75, e, 74, e, e, 70, e, 72, e, e],
  [74, e, e, e, e, e, 70, e, e, e, 67, e, x, e, 70, 72],
  [75, e, e, 74, e, e, 70, e, 67, e, e, 70, e, 75, e, e],
  [77, e, e, e, e, e, 75, e, 74, e, e, 72, e, e, 69, e],
  [67, e, e, 74, e, e, 75, e, 77, e, e, 79, e, 82, e, e],
  [e, e, e, e, e, e, e, e, 81, e, e, 79, e, 77, e, e],
  [84, e, e, 82, e, e, 79, e, 75, e, e, 79, e, 84, e, e],
  [81, e, e, e, e, e, 78, e, e, e, 74, e, e, e, x, e],
  [75, e, e, 79, e, e, 82, e, e, e, 79, e, e, e, 75, e],
  [77, e, e, 81, e, e, 84, e, e, e, 81, e, 77, e, e, e],
  [79, e, e, 82, e, e, 86, e, e, e, 84, e, 82, e, 81, e],
  [79, e, e, e, e, e, e, e, x, e, e, e, 74, e, 77, e],
  [79, e, e, 75, e, e, 72, e, 84, e, e, 82, e, 79, e, e],
  [75, e, e, 74, e, e, 72, e, e, e, 70, e, 72, e, e, e],
  [74, e, e, e, e, e, e, e, 78, e, e, e, 81, e, e, e]
], ee = {
  name: "A",
  chords: O("Gm Gm Eb F Gm Gm Cm D Eb F Gm Gm Cm Cm D F"),
  // last bar: a rising F-A-C fanfare that hands over to B-flat major
  lead: [...$, [72, e, e, 77, e, e, 81, e, 84, e, e, e, e, e, e, e]],
  parts: (n) => ({ arp: !0, bass: !0, kick: "four", snare: !0, hats: 1, fill: n % 8 === 7 }),
  sweep: [700, 3600, 4, "tri"]
}, K = [
  [74, e, 77, e, 82, e, e, e, e, e, e, e, 84, e, e, e],
  [81, e, e, e, e, e, 77, e, 72, e, e, e, 77, e, 81, e],
  [79, e, e, e, e, e, 74, e, e, e, 82, e, 81, e, 79, e]
], ue = {
  name: "B",
  chords: O("Bb F Gm Eb Bb F Eb F Bb F Gm Eb Cm Cm Eb F"),
  lead: [
    ...K,
    [e, e, e, e, e, e, e, e, 75, e, e, e, x, e, 77, 79],
    [82, e, e, e, 77, e, 82, e, 86, e, e, e, 84, e, 82, e],
    [81, e, e, 84, e, e, 81, e, 77, e, e, e, 72, e, 77, e],
    [79, e, e, 82, e, e, e, e, 79, e, 77, e, 75, e, e, e],
    [77, e, e, e, e, e, e, e, e, e, e, e, 72, e, 74, e],
    ...K,
    [79, e, e, e, 75, e, e, e, 82, e, e, e, 79, e, e, e],
    [84, e, e, e, e, e, 79, e, 75, e, e, 79, e, 84, e, e],
    [86, e, e, 84, e, e, 82, e, e, e, 79, e, e, e, e, e],
    [82, e, e, e, e, e, 79, e, e, e, 75, e, e, e, 79, e],
    [81, e, e, e, e, e, e, e, x, e, e, e, e, e, e, e]
  ],
  parts: (n) => ({ arp: !0, bass: !0, pad: !0, kick: "four", snare: !0, hats: 2, fill: n % 8 === 7 }),
  sweep: [1200, 5200, 8, "tri"]
}, pe = {
  name: "breakdown",
  chords: O("Gm Eb Cm D Gm Eb Cm D"),
  lead: [
    [79, e, e, e, e, e, e, e, 74, e, e, e, e, e, e, e],
    [75, e, e, e, e, e, e, e, 79, e, e, e, e, e, e, e],
    [72, e, e, e, e, e, 75, e, e, e, 79, e, e, e, e, e],
    [78, e, e, e, e, e, e, e, x, e, e, e, e, e, e, e],
    [79, e, e, e, e, e, e, e, 74, e, e, e, e, e, e, e],
    [75, e, e, e, e, e, e, e, 79, e, e, e, 82, e, e, e],
    null,
    null
  ],
  parts: (n) => ({
    arp: !0,
    pad: !0,
    bass: n >= 4,
    kick: n >= 6 ? "four" : n >= 4 ? "half" : void 0,
    hats: n >= 6 ? 1 : 0,
    roll: n >= 6
  }),
  sweep: [240, 4400, 8, "up"]
}, me = {
  ...ee,
  name: "A'",
  chords: O("Gm Gm Eb F Gm Gm Cm D Eb F Gm Gm Cm Cm D D"),
  // last bar: a falling D-C-A-F# turnaround that resolves into the loop
  lead: [...$, [86, e, e, e, 84, e, e, e, 81, e, e, e, 78, e, e, e]],
  parts: (n) => ({ arp: !0, bass: !0, pad: n >= 8, kick: "four", snare: !0, hats: 2, dbl: !0, fill: n % 8 === 7 })
}, fe = [Z, ee, ue, pe, me], b = fe.flatMap(
  (n) => n.chords.map((o, t) => ({
    section: n,
    bar: t,
    chord: re[o],
    lead: n.lead[t] ?? null,
    parts: n.parts(t)
  }))
), U = Z.chords.length;
function ne(n) {
  if (n < b.length) return n;
  const o = b.length - U;
  return U + (n - b.length) % o;
}
const d = 60 / 132 / 4, te = d * 16, de = 0.3, Te = 2.3, he = 0.2;
let T = null, C = null, B = null, E = 1 / 0, N = 0, z = null, ae = null, oe = null, y = null, D = null, k = 0, I = 0, F = !1;
const G = [];
let p = null;
const _ = (n) => 440 * Math.pow(2, (n - 69) / 12);
function J(n, o) {
  const a = new Float32Array(48), c = new Float32Array(48);
  for (let s = 1; s < 48; s++) a[s] = 2 / (s * Math.PI) * Math.sin(s * Math.PI * o);
  return n.createPeriodicWave(a, c);
}
function ce(n) {
  if (T && (!n || n === T)) return T;
  const o = window.AudioContext || window.webkitAudioContext, t = T = n ?? new o(), a = t.createDynamicsCompressor();
  a.threshold.value = -16, a.knee.value = 6, a.ratio.value = 6, a.attack.value = 3e-3, a.release.value = 0.2, C = t.createGain(), C.gain.value = 0.9, C.connect(a).connect(t.destination), z = t.createBuffer(1, t.sampleRate, t.sampleRate);
  const c = z.getChannelData(0);
  for (let s = 0; s < c.length; s++) c[s] = Math.random() * 2 - 1;
  return ae = J(t, 0.25), oe = J(t, 0.5), t;
}
function Ae(n) {
  const o = n.createGain();
  o.gain.value = 0;
  const t = n.createBiquadFilter();
  t.type = "highpass", t.frequency.value = 32, o.connect(t).connect(B ?? C);
  const a = n.createGain();
  a.connect(o);
  const c = n.createGain();
  c.gain.value = 0.32;
  const s = n.createBiquadFilter();
  s.type = "lowpass", s.frequency.value = 2600;
  const l = n.createDelay(1), i = n.createDelay(1);
  l.delayTime.value = i.delayTime.value = d * 3;
  const r = n.createGain(), u = n.createGain();
  r.gain.value = u.gain.value = 0.42;
  const m = n.createChannelMerger(2);
  a.connect(c).connect(s).connect(l), l.connect(m, 0, 0), i.connect(m, 0, 1), l.connect(r).connect(i), i.connect(u).connect(l), m.connect(o);
  const f = n.createBiquadFilter();
  f.type = "lowpass", f.Q.value = 6, f.frequency.value = 800;
  const g = n.createStereoPanner();
  g.pan.value = -0.3, f.connect(g).connect(o);
  const R = n.createBiquadFilter();
  R.type = "lowpass", R.frequency.value = 1100, R.connect(o);
  const P = n.createStereoPanner(), h = n.createStereoPanner();
  P.pan.value = -0.6, h.pan.value = 0.6, P.connect(R), h.connect(R);
  const v = n.createGain();
  v.connect(o);
  const V = n.createBiquadFilter();
  V.type = "bandpass", V.frequency.value = 1900, V.Q.value = 0.8, V.connect(v);
  const q = n.createBiquadFilter();
  q.type = "highpass", q.frequency.value = 7500;
  const A = n.createStereoPanner();
  return A.pan.value = 0.25, q.connect(A).connect(v), { music: o, out: t, feedback: [r, u], lead: a, arpFilter: f, padL: P, padR: h, drums: v, snare: V, hats: q, srcs: [], sweeps: [] };
}
function w(n, o) {
  p.srcs.push([n, o]);
}
function H(n, o, t, a, c) {
  const s = n.createGain();
  return s.gain.setValueAtTime(1e-4, o), s.gain.exponentialRampToValueAtTime(t, o + a), s.gain.exponentialRampToValueAtTime(1e-4, c), s;
}
function ge(n, o, t, a, c, s) {
  const l = _(t), i = a + c, r = n.createOscillator(), u = n.createOscillator();
  r.type = u.type = "sawtooth", r.frequency.value = u.frequency.value = l, r.detune.value = 8, u.detune.value = -8;
  const m = n.createDelay(0.05);
  m.delayTime.value = 0.5 / l;
  const f = n.createGain();
  f.gain.value = -1;
  const g = n.createOscillator();
  g.frequency.value = 2.3;
  const R = n.createGain();
  R.gain.value = 0.32 / l, g.connect(R).connect(m.delayTime);
  const P = n.createGain();
  P.gain.value = 0.7;
  const h = n.createBiquadFilter();
  h.type = "lowpass", h.Q.value = 3, h.frequency.setValueAtTime(6500, a), h.frequency.exponentialRampToValueAtTime(2200, a + 0.25);
  const v = n.createGain();
  v.gain.setValueAtTime(1e-4, a), v.gain.exponentialRampToValueAtTime(s, a + 6e-3);
  const V = Math.min(a + 0.16, a + c * 0.5);
  v.gain.exponentialRampToValueAtTime(s * 0.7, V), v.gain.setValueAtTime(s * 0.7, Math.max(V, i - 0.06)), v.gain.exponentialRampToValueAtTime(1e-4, i), r.connect(h), r.connect(m).connect(f).connect(h), u.connect(P).connect(h), h.connect(v).connect(o.lead);
  const q = i + 0.02;
  if (c > d * 4) {
    const A = n.createOscillator();
    A.frequency.value = 5.6;
    const S = n.createGain();
    S.gain.setValueAtTime(0, a), S.gain.setValueAtTime(0, a + c * 0.35), S.gain.linearRampToValueAtTime(22, i), A.connect(S), S.connect(r.detune), S.connect(u.detune), A.start(a), w(A, a), A.stop(q);
  }
  for (const A of [r, u, g])
    A.start(a), w(A, a), A.stop(q);
}
function ve(n, o, t, a, c, s) {
  const l = n.createOscillator();
  l.setPeriodicWave(oe), l.frequency.value = _(t - 12);
  const i = n.createGain();
  i.gain.setValueAtTime(1e-4, a), i.gain.exponentialRampToValueAtTime(s, a + 8e-3), i.gain.setValueAtTime(s, Math.max(a + 8e-3, a + c - 0.05)), i.gain.exponentialRampToValueAtTime(1e-4, a + c), l.connect(i).connect(o.lead), l.start(a), w(l, a), l.stop(a + c + 0.02);
}
function W(n, o, t, a, c, s) {
  const l = n.createOscillator();
  l.type = "sawtooth", l.frequency.value = _(t);
  const i = n.createBiquadFilter();
  i.type = "lowpass", i.Q.value = 2.5, i.frequency.setValueAtTime(2e3, a), i.frequency.exponentialRampToValueAtTime(_(t) * 3, a + 0.2);
  const r = H(n, a, s, 4e-3, a + c);
  l.connect(i).connect(r).connect(o.music), l.start(a), w(l, a), l.stop(a + c + 0.02);
}
function ye(n, o, t, a, c) {
  for (const s of t)
    for (const [l, i] of [[o.padL, -11], [o.padR, 11]]) {
      const r = n.createOscillator();
      r.type = "sawtooth", r.frequency.value = _(s), r.detune.value = i;
      const u = n.createGain();
      u.gain.setValueAtTime(1e-4, a), u.gain.exponentialRampToValueAtTime(0.045, a + 0.45), u.gain.setValueAtTime(0.045, a + c - 0.1), u.gain.exponentialRampToValueAtTime(1e-4, a + c + 0.35), r.connect(u).connect(l), r.start(a), w(r, a), r.stop(a + c + 0.4);
    }
}
function L(n, o, t, a, c) {
  const s = n.createBufferSource();
  s.buffer = z, s.loop = !0;
  const l = n.createGain();
  l.gain.setValueAtTime(c, t), l.gain.exponentialRampToValueAtTime(1e-4, t + a), s.connect(l).connect(o), s.start(t, Math.random() * 0.5), w(s, t), s.stop(t + a + 0.01);
}
function we(n, o, t, a) {
  const c = n.createOscillator();
  c.type = "sine", c.frequency.setValueAtTime(420, t), c.frequency.exponentialRampToValueAtTime(150, t + 0.012), c.frequency.exponentialRampToValueAtTime(44, t + 0.11);
  const s = n.createGain();
  s.gain.setValueAtTime(a, t), s.gain.setValueAtTime(a, t + 0.02), s.gain.exponentialRampToValueAtTime(1e-4, t + 0.34), c.connect(s).connect(o.drums), c.start(t), w(c, t), c.stop(t + 0.36), G.push(t), G.length > 8 && G.shift();
}
function Q(n, o, t, a) {
  L(n, o.snare, t, 0.18, a * 4);
  const c = n.createOscillator();
  c.type = "triangle", c.frequency.setValueAtTime(210, t), c.frequency.exponentialRampToValueAtTime(150, t + 0.07);
  const s = H(n, t, a * 0.8, 2e-3, t + 0.09);
  c.connect(s).connect(o.drums), c.start(t), w(c, t), c.stop(t + 0.1);
}
function X(n, o) {
  const [t, a, c, s] = n.section.sweep, l = (n.bar % c + o) / c, i = s === "up" ? l : l < 0.5 ? l * 2 : 2 - l * 2;
  return t * Math.pow(a / t, i);
}
function Re(n, o) {
  let t = 1;
  for (let a = o + 1; t < 32; a++, t++) {
    const c = b[ne(n + Math.floor(a / 16))];
    if ((c.lead ? c.lead[a % 16] : x) !== e) break;
  }
  return t;
}
function Ve(n, o, t) {
  const a = Math.floor(o / 16), c = b[ne(a)], s = o % 16, l = c.parts, i = T;
  if (s === 0 && (n.sweeps.push([t, X(c, 0), X(c, 1)]), l.pad && ye(i, n, c.chord.notes, t, te), c.bar === 0 && l.snare && L(i, n.hats, t, 1.4, 0.3)), l.arp) {
    const u = c.chord.arp, m = i.createOscillator();
    m.setPeriodicWave(ae);
    for (let g = 0; g < 3; g++) m.frequency.setValueAtTime(_(u[(o * 3 + g) % u.length]), t + g * d / 3);
    const f = i.createGain();
    f.gain.setValueAtTime(1e-4, t), f.gain.exponentialRampToValueAtTime(0.2, t + 3e-3), f.gain.setValueAtTime(0.2, t + d * 0.5), f.gain.exponentialRampToValueAtTime(1e-4, t + d * 0.95), m.connect(f).connect(n.arpFilter), m.start(t), w(m, t), m.stop(t + d);
  }
  if (l.bass) {
    const u = s % 4;
    u === 0 ? W(i, n, c.chord.bass, t, d * 1.7, 0.85) : u === 2 ? W(i, n, c.chord.bass + 12, t, d * 0.9, 0.68) : u === 3 && W(i, n, c.chord.bass + 12, t, d * 0.8, 0.46);
  }
  const r = c.lead?.[s];
  if (r !== void 0 && r > 0) {
    const u = d * Re(a, s) * 0.94;
    ge(i, n, r, t, u, 0.15), l.dbl && ve(i, n, r, t, u, 0.06);
  }
  (l.kick === "four" ? s % 4 === 0 : l.kick === "half" && s % 8 === 0) && we(i, n, t, l.kick === "four" ? 0.55 : 0.4), l.roll ? (s % 2 === 0 || s >= 8) && Q(i, n, t, 0.06 + 0.3 * s / 15) : l.snare && (s === 4 || s === 12 ? Q(i, n, t, 0.36) : l.fill && s >= 13 && Q(i, n, t, 0.14 + 0.06 * (s - 12))), l.hats && s % 4 === 2 ? L(i, n.hats, t, 0.11, 0.5) : l.hats === 2 && s % 2 === 1 && L(i, n.hats, t, 0.025, 0.15);
}
function se(n, o, t) {
  if (n >= o) return { steps: 0, nextTime: n };
  const a = Math.ceil((o - n) / t);
  return { steps: a, nextTime: n + a * t };
}
function Y() {
  if (!T || !p) return;
  const n = se(k, T.currentTime, d);
  I += n.steps, k = n.nextTime;
  const o = T.currentTime;
  for (p.srcs = p.srcs.filter(([, t]) => t >= o); k < Math.min(o + Te, E); )
    Ve(p, I, k), k += d, I++;
  for (; p.sweeps.length && p.sweeps[0][0] < o + he; ) {
    const [t, a, c] = p.sweeps.shift(), s = p.arpFilter.frequency;
    s.setValueAtTime(a, t), s.exponentialRampToValueAtTime(c, t + te);
  }
  k >= E && !p.sweeps.length && y !== null && (window.clearInterval(y), y = null);
}
function le(n, o) {
  for (const [t, a] of n.srcs)
    a <= o || (t.disconnect(), t.stop());
  n.srcs = n.srcs.filter(([, t]) => t <= o), n.sweeps = n.sweeps.filter(([t]) => t <= o);
  for (let t = G.length - 1; t >= 0; t--) G[t] > o && G.splice(t, 1);
}
function ke(n, o) {
  const t = n.music.gain, a = t.value;
  t.cancelScheduledValues(o), t.setValueAtTime(a, o), t.setTargetAtTime(0, o, 5e-3), le(n, o), window.setTimeout(() => {
    n.out.disconnect();
    for (const c of n.feedback) c.disconnect();
  }, 100);
}
function xe(n) {
  const o = ce(n?.ctx);
  if (D !== null && window.clearTimeout(D), D = null, n || o.resume(), F && p?.music.context === o) return N;
  B = n?.out ?? null, F = !0, E = 1 / 0, y !== null && window.clearInterval(y), I = 0, G.length = 0;
  const t = Math.max(n?.at ?? 0, o.currentTime);
  p && ke(p, p.music.context.currentTime);
  const a = p = Ae(o);
  return k = N = t + 0.06, a.music.gain.setValueAtTime(1e-4, t), a.music.gain.exponentialRampToValueAtTime(de, t + 1.5), y = window.setInterval(Y, 25), Y(), globalThis.__koltoPulse = ie, N;
}
function Ge(n) {
  !B || n === B || (B = n, p && (p.out.disconnect(), p.out.connect(n)));
}
function qe(n, o = 0.6) {
  if (!T || !p || !F) return;
  F = !1;
  const t = T, a = t.currentTime, c = Math.max(n ?? a, a);
  E = c + o, le(p, E);
  const s = p.music.gain, l = Math.max(s.value, 1e-4);
  s.cancelScheduledValues(a), s.setValueAtTime(l, c), s.exponentialRampToValueAtTime(1e-4, E), k >= E && !p.sweeps.length && y !== null && (window.clearInterval(y), y = null), globalThis.__koltoPulse = void 0, !B && (D = window.setTimeout(() => {
    D = null, F || t.suspend();
  }, 800));
}
function ie() {
  if (!T || !F) return 0;
  const n = T.currentTime - (T.outputLatency ?? T.baseLatency ?? 0);
  let o = 0;
  for (const t of G) t <= n && (o = Math.max(o, Math.exp(-(n - t) * 7)));
  return o;
}
function j(n, o, t, a, c) {
  const s = n.createOscillator();
  s.type = "sine", s.frequency.setValueAtTime(o, t), s.frequency.exponentialRampToValueAtTime(o * 0.985, t + 0.3);
  const l = H(n, t, a, 5e-3, t + 0.3);
  s.connect(l).connect(c), s.start(t), s.stop(t + 0.32);
}
function Ee(n = "ok") {
  const o = ce();
  o.resume();
  const t = B ?? C, a = o.currentTime + 0.01;
  if (n === "ok") {
    j(o, 784, a, 0.07, t), j(o, 1175, a + 0.1, 0.06, t);
    const c = o.createBiquadFilter();
    c.type = "lowpass", c.frequency.value = 1500, c.connect(t), j(o, 1175, a + 0.27, 0.018, c);
  } else {
    const c = o.createOscillator();
    c.type = "sine", c.frequency.setValueAtTime(650, a), c.frequency.exponentialRampToValueAtTime(1800, a + 0.04);
    const s = H(o, a, 0.05, 2e-3, a + 0.07);
    c.connect(s).connect(t), c.start(a), c.stop(a + 0.08);
  }
}
const Se = /* @__PURE__ */ Object.freeze(/* @__PURE__ */ Object.defineProperty({
  __proto__: null,
  STEP: d,
  blip: Ee,
  pulse: ie,
  setOutput: Ge,
  skipMissed: se,
  startMusic: xe,
  stopMusic: qe
}, Symbol.toStringTag, { value: "Module" }));
export {
  Be as B,
  Pe as S,
  xe as a,
  Ee as b,
  Ge as c,
  d,
  Se as e,
  ie as p,
  qe as s
};
