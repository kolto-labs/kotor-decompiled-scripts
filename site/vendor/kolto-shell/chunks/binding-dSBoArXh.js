import { f as Et, U as Xt, s as Gt, d as Lt } from "./shell-DZI94hoE.js";
const Ft = {
  tempo: "range",
  visits: "off",
  treatment: "light",
  uiSounds: !0,
  level: 0.3,
  limits: { maxFiles: 30, maxBytes: 500 * 1048576, maxSeconds: 720 }
};
function It(s, e) {
  return { ...s, ...e, limits: { ...s.limits, ...e?.limits } };
}
const ie = [98, 116];
class _ extends Error {
  code;
  cause;
  constructor(e, r, o) {
    super(r ?? e), this.name = "AdaptiveMusicError", this.code = e, this.cause = o;
  }
}
function Yt(s) {
  setTimeout(() => {
    throw s;
  }, 0);
}
class Q {
  fns = [];
  depth = 0;
  holes = 0;
  on(e) {
    this.fns.push(e);
    let r = !0;
    return () => {
      if (!r) return;
      r = !1;
      const o = this.fns.indexOf(e);
      o < 0 || (this.depth > 0 ? (this.fns[o] = null, this.holes++) : this.fns.splice(o, 1));
    };
  }
  emit(e, r, o) {
    const l = this.fns, b = l.length;
    this.depth++;
    for (let g = 0; g < b; g++) {
      const M = l[g];
      if (M !== null)
        try {
          M(e, r, o);
        } catch (k) {
          Yt(k);
        }
    }
    if (--this.depth === 0 && this.holes > 0) {
      let g = 0;
      for (let M = 0; M < l.length; M++) l[M] !== null && (l[g++] = l[M]);
      l.length = g, this.holes = 0;
    }
  }
  clear() {
    if (this.depth > 0)
      for (let e = 0; e < this.fns.length; e++) this.fns[e] !== null && (this.fns[e] = null, this.holes++);
    else
      this.fns.length = 0, this.holes = 0;
  }
}
function Wt() {
  let s = null;
  const e = new Q();
  return { api: {
    provide(o) {
      s = o;
    },
    event(o) {
      e.emit(o);
    }
  }, snap: () => s ? s() : {}, on: (o) => e.on(o), clear: () => e.clear() };
}
const U = (s, e, r) => Math.min(r, Math.max(e, s)), Ot = (s, e) => typeof s == "number" ? s : typeof s == "function" ? s() : s?.value ?? e;
function zt(s) {
  const e = U(s.pointer?.y ?? 0.5, 0, 1), r = U(s.daylight ?? 0.5, 0, 1), o = U(s.scroll?.depth ?? 0, 0, 1), l = U(Ot(s.latent?.energy, 0.25), 0, 1), b = U(Ot(s.latent?.curiosity, 0.4), 0, 1), g = Math.abs(e - 0.5) <= 0.1 ? 0 : Math.sign(0.5 - e) * (Math.abs(e - 0.5) - 0.1) / 0.4;
  return {
    mode: "light",
    tilt: U(1.4 * g + 1.2 * (r - 0.5), -2, 2),
    width: U(0.8 + 0.3 * b, 0.8, 1.1),
    send: U(-30 + 9 * o + 3 * (1 - l), -30, -18),
    level: U((l - 0.5) * 3, -1.5, 1.5)
  };
}
function Ht(s) {
  const e = s.createDynamicsCompressor();
  e.threshold.value = -16, e.knee.value = 6, e.ratio.value = 6, e.attack.value = 3e-3, e.release.value = 0.2;
  const r = s.createBiquadFilter();
  r.type = "highpass", r.frequency.value = 32, r.Q.value = 1;
  const o = s.createGain();
  o.gain.value = 0.9, r.connect(o).connect(e).connect(s.destination);
  const l = s.createGain();
  return l.connect(r), { hp: r, ui: l };
}
class Rt {
  constructor(e, r, o, l) {
    this.now = e, this.plan = r, this.sink = o, this.tick = l;
  }
  now;
  plan;
  sink;
  tick;
  n = 0;
  next = 0;
  skipped = 0;
  bars = [];
  jobs = [];
  lastDur = 2;
  start(e) {
    this.next = e;
  }
  horizon() {
    return this.lastDur + 0.25;
  }
  at(e, r, o = 0) {
    e < this.now() + this.horizon() ? r(e) : this.jobs.push({ at: e, fn: r, owner: o });
  }
  cancel(e) {
    this.jobs = this.jobs.filter((r) => r.owner !== e);
  }
  wake() {
    const e = this.now();
    let r = 0;
    for (; this.next < e + 0.05; ) {
      if (r++ > 48) {
        this.n += Math.ceil((e + 0.1 - this.next) / this.lastDur), this.next = e + 0.1, this.skipped++;
        break;
      }
      const o = this.plan(this.n, this.next);
      this.lastDur = o.dur, this.note(o), this.n++, this.next += o.dur, this.skipped++;
    }
    for (; this.next < e + this.horizon(); ) {
      const o = this.plan(this.n, this.next);
      this.lastDur = o.dur, this.note(o), this.sink.bar(o);
      for (const l of o.evs) this.sink.play(l);
      this.n++, this.next += o.dur;
    }
    if (this.tick?.(e + this.horizon()), this.jobs.length) {
      const o = e + this.horizon(), l = this.jobs.filter((b) => b.at < o);
      if (l.length) {
        this.jobs = this.jobs.filter((b) => b.at >= o);
        for (const b of l) b.fn(b.at);
      }
    }
  }
  note(e) {
    this.bars.push({ n: e.n, t: e.t, dur: e.dur, step: e.step, meter: e.meter, bpm: e.bpm, st: e.st, tones: e.tones, root: e.root, pcs: e.pcs }), this.bars.length > 48 && this.bars.shift();
  }
  barAt(e) {
    const r = this.bars;
    if (r.length === 0) return null;
    for (let o = r.length - 1; o >= 0; o--)
      if (e >= r[o].t) {
        const l = r[o];
        if (e < l.t + l.dur || o < r.length - 1) return l;
        const b = Math.floor((e - l.t) / l.dur);
        return { ...l, n: l.n + b, t: l.t + b * l.dur };
      }
    return r[0];
  }
  downbeatAtOrAfter(e) {
    const r = this.barAt(e);
    return r ? e - r.t < 1e-4 ? r.t : r.t + r.dur : e;
  }
  beatAtOrAfter(e) {
    const r = this.barAt(e);
    if (!r) return e;
    const o = r.step * 4, l = Math.ceil((e - r.t) / o - 1e-4), b = r.t + l * o;
    return b > r.t + r.dur - 1e-6 ? r.t + r.dur : b;
  }
}
function bt(s) {
  let e = s + 2654435769 | 0;
  return e = Math.imul(e ^ e >>> 16, 569420461), e = Math.imul(e ^ e >>> 15, 1935289751), (e ^ e >>> 15) >>> 0;
}
function Qt(s) {
  let e = s >>> 0;
  return () => {
    e = e + 1831565813 >>> 0;
    let r = Math.imul(e ^ e >>> 15, 1 | e);
    return r = r + Math.imul(r ^ r >>> 7, 61 | r) ^ r, ((r ^ r >>> 14) >>> 0) / 4294967296;
  };
}
function _t(...s) {
  let e = 625341585;
  for (const r of s) e = bt((e ^ r) >>> 0);
  return e;
}
const re = (...s) => _t(...s) / 4294967296, oe = (...s) => Qt(_t(...s));
function ae(s) {
  const e = 1 - s(), r = s();
  return Math.sqrt(-2 * Math.log(e)) * Math.cos(2 * Math.PI * r);
}
const ct = [
  [3e3, 2, 0.012, 1, 72, 1.6, 0.07],
  [1800, 3, 0.012, 1, 72, 1, 0.35],
  [6e3, 4, 8e-3, 1, 84, 1, 0.5],
  [1200, 1.5, 0.02, 2, 60, 1, 0.06],
  [2500, 6, 0.015, 0],
  [900, 0.7, 0.12, 0],
  [700, 1, 0.06, 1, 60, 2, 0.25],
  [1500, 0.8, 0.25, 0],
  [1800, 3, 0.01, 1, 72, 1, 0.18, 4],
  [300, 1, 0.03, 1, 36, 0.5, 0.18],
  [2e3, 3, 0.01, 1, 0, 1, 0.3, 2, 784, 1.5],
  [2e3, 3, 0.01, 1, 0, 1, 0.3, 2, 1175, 2 / 3]
], gt = ["click", "hover", "route", "section", "edge", "confirm", "error"], Kt = [
  [[0, 1, 2, 3, 4], -22, 0.07, 8, 2],
  [[0, 2, 5, 1], -30, 0, 4, 1],
  [[6, 7, 8], -20, 0, 9, 1],
  [[2], -32, 8, 9, 1],
  [[9, 6], -30, 4, 9, 1],
  [[10], -20, 0, 99, 1],
  [[11], -22, 0, 99, 1]
], $t = { link: 0, button: 2, disclosure: 5, card: 1 };
function Jt(s) {
  const e = s.ctx, r = gt.map(() => []), o = gt.map(() => []), l = gt.map(() => 0), b = gt.map(() => -1);
  let g = [], M = 0, k = null;
  const u = (d, w, T) => bt(bt(bt(s.seed ^ Math.imul(d + 1, 2654435769)) + w | 0) + T | 0) / 4294967296, z = () => {
    if (!k) {
      k = e.createBuffer(1, e.sampleRate * 0.4 | 0, e.sampleRate);
      const d = k.getChannelData(0);
      for (let w = 0; w < d.length; w++) d[w] = bt(s.seed + w) / 2147483648 - 1;
    }
    return k;
  }, B = {
    fallbacks: 0,
    play(d, w) {
      const T = e.currentTime, X = s.lite(), c = gt.indexOf(d);
      if (X && !(37 >> c & 1)) return;
      const [n, S, V, N, it] = Kt[c], R = s.bar(T)?.dur ?? 2, j = r[c] = r[c].filter((y) => T - y < 30);
      if (27 >> c & 1 && T < M || j.length && T - j[j.length - 1] < (c === 2 ? R - 1e-6 : V) || j.filter((y) => T - y < it).length >= N) return;
      g = g.filter((y) => y.e > T);
      const K = g.length >= (X ? 2 : 3);
      for (; g.length >= (X ? 2 : 3); ) {
        const y = g.shift(), x = y.g.gain;
        x.cancelScheduledValues(T), x.setValueAtTime(x.value, T), x.linearRampToValueAtTime(0, T + 0.02);
        for (const st of y.s) st.stop(T + 0.02);
      }
      const C = T + (K ? 0.02 : 5e-3), P = s.bar(C + 0.02), $ = P ? P.step / 2 : 0.0625, p = P ? P.t + Math.ceil((C + 0.02 - P.t) / $ - 1e-9) * $ : C + 0.02, J = P && s.bar(p), G = J ? J.pcs.slice(0, 5) : [], L = P ? (C - P.t) / (P.step * 4) % 1 : 0.5, vt = $t[w ?? ""] ?? -1, yt = l[c]++, D = o[c];
      let rt = [], ot = -1;
      for (let y = 0; y < 4 && ot < 1; y++) {
        const x = (F) => u(c, yt, y * 16 + F), st = n.map((F) => (F === b[c] && n.length > 1 ? 0 : 1) * (F === vt ? 3 : 1) * (c ? 1 : F === (L < 0.15 || L > 0.85 ? 2 : 0) ? 3 : 1));
        let pt = x(0) * st.reduce((F, Ut) => F + Ut, 0), q = n[0];
        for (let F = 0; F < n.length; F++) if ((pt -= st[F]) < 0) {
          q = n[F];
          break;
        }
        const mt = ct[q][3] && (ct[q][8] || G.length) ? ct[q][8] ? 12 : c === 4 ? G[0] : G[Math.floor(x(1) * G.length)] : -1, At = [q, mt, mt < 0 || ct[q][8] || x(2) < 0.5 ? 0 : 1, Math.round(x(3) * 4 - 2), x(3) * 4 - 2, x(4), x(5), x(6), x(7), x(8), x(9)];
        ot = +!D.includes(At.slice(0, 4) + ""), rt = At;
      }
      ot < 1 && B.fallbacks++, D.push(rt.slice(0, 4) + ""), D.length > 6 && D.shift();
      const [at, A, I, Z, kt, xt, lt, ut, Y, jt, Pt] = rt;
      b[c] = at;
      const Dt = Math.min(8, j.push(T) - 1);
      c === 2 && (M = T + R);
      const [Tt, Bt, tt, , et, ft, dt, Mt, St, W = 1] = ct[at], nt = s.ref() * 10 ** ((S + kt) / 20) * 0.75 ** Dt, H = 2 ** ((xt - 0.5) * 0.667), qt = 1 + (lt - 0.5) * 0.4, t = 1 + (ut - 0.5) * 0.6, i = e.createBiquadFilter(), a = e.createGain(), m = e.createStereoPanner(), f = e.createBufferSource(), v = s.x();
      i.type = "bandpass", i.Q.setValueAtTime(Bt, C), i.frequency.setValueAtTime(Tt * H, C), m.pan.value = (v === null ? 0 : Math.max(-0.5, Math.min(0.5, v - 0.5))) + (Y - 0.5) * 0.1, f.buffer = z(), f.connect(i).connect(a).connect(m).connect(s.out);
      const h = 2e-3 * t, E = a.gain;
      E.setValueAtTime(0, C), E.setTargetAtTime(A < 0 ? nt : nt * 0.5, C, h / 3), E.setTargetAtTime(0, C + h, tt / 3), f.start(C, Pt * 0.2);
      let O = C + h + tt * 1.6;
      f.stop(O);
      const ht = [f];
      if (A >= 0) {
        const y = e.createOscillator(), x = St || 440 * 2 ** ((et + ((55 + A - et) % 12 + 12) % 12 + 12 * I - 69) / 12), st = dt * qt / 4, pt = 4e-3 * t, q = Mt ? p + Mt * $ : 0;
        y.type = ct[at][3] === 2 ? "triangle" : "sine", y.detune.value = (jt - 0.5) * 10, y.frequency.setValueAtTime(x, p), ft !== 1 && y.frequency.exponentialRampToValueAtTime(x * ft, p + dt * qt), q && y.frequency.setValueAtTime(x * W, q), i.frequency.setValueAtTime(x * H, p), i.Q.setValueAtTime(0.7, p), y.connect(i);
        for (const [mt, At] of q ? [[p, nt], [q, nt * 0.8]] : [[p, nt]])
          E.setTargetAtTime(At, mt, pt / 3), E.setTargetAtTime(0, mt + pt, st);
        y.start(p), O = Math.max(O, (q || p) + pt + st * 5), y.stop(O), ht.push(y);
      }
      return g.push({ e: O, g: a, s: ht }), [at, A, I, Z, C, A >= 0 ? p : 0];
    }
  };
  return B;
}
const Vt = [0.15, 0.2, 0.5, 0.2];
function Ct(s, e) {
  const r = s === void 0 ? e : typeof s == "number" ? s : typeof s == "function" ? s() : s.value, o = typeof s == "object" ? s : null;
  return { v: r, fast: o?.fast ?? r, slow: o?.slow ?? r, band: o?.band ?? (r > 0.66 ? 2 : r > 0.33 ? 1 : 0) };
}
function Zt() {
  return {
    now: () => performance.now() / 1e3,
    hidden: () => document.visibilityState === "hidden",
    hiddenTotal: () => 0,
    onVisibility(s) {
      const e = () => s(document.visibilityState !== "hidden");
      return document.addEventListener("visibilitychange", e), () => document.removeEventListener("visibilitychange", e);
    }
  };
}
function te(s) {
  const e = s.clock ?? Zt(), r = s.seed ?? Math.random() * 4294967296 >>> 0;
  let o = 0, l = !1;
  const g = `${s.prefix ?? "adaptive-music"}:visits`, M = s.storage === void 0 ? typeof localStorage > "u" ? null : {
    get: (t) => {
      try {
        return localStorage.getItem(t);
      } catch {
        return null;
      }
    },
    set: (t, i) => {
      try {
        localStorage.setItem(t, i);
      } catch {
      }
    },
    remove: (t) => {
      try {
        localStorage.removeItem(t);
      } catch {
      }
    }
  } : s.storage;
  let k = It(Ft, s.config), u = null, z = null, B = null, d = null;
  const w = /* @__PURE__ */ new Map(), T = /* @__PURE__ */ new Map();
  let X = null, c = null, n = s.defaultSource ?? "generated", S = 0, V = !1, N = "off", it = null, wt = [], R = null, j = null, K = null, C = 0, P = !1, $ = !1, p = !1, J = !1, G, L = { ids: [] }, vt = {}, yt = { visible: () => !0, screenX: () => null, width: () => typeof innerWidth == "number" ? innerWidth : 1280 };
  const D = Wt();
  let rt = null, ot = null;
  class at extends Rt {
    constructor(...i) {
      super(...i), ot = this;
    }
  }
  const A = {
    state: new Q(),
    source: new Q(),
    files: new Q(),
    analysis: new Q(),
    bar: new Q(),
    warning: new Q(),
    error: new Q()
  }, I = (t) => {
    t !== N && (N = t, A.state.emit({ state: t }));
  }, Z = () => s.tier === "lite" ? !0 : s.tier === "full" ? !1 : D.snap().env?.tier === "lite", kt = () => {
    const t = D.snap(), i = t.latent, a = Ct(i?.energy, Vt[0]), m = Ct(i?.tension, Vt[1]), f = Ct(i?.focus, Vt[2]), v = Ct(i?.curiosity, Vt[3]);
    return { eV: a.v, eFast: a.fast, eSlow: a.slow, eBand: a.band, tV: m.v, tBand: m.band, fV: f.v, qV: v.v, qSlow: v.slow, lite: Z(), dl: t.daylight ?? 0.5, tempo: k.tempo };
  }, xt = () => {
    const t = u.getOutputTimestamp();
    return t.contextTime && t.performanceTime ? { c: t.contextTime, p: t.performanceTime / 1e3 } : { c: u.currentTime, p: performance.now() / 1e3 };
  }, lt = (t) => {
    const i = xt();
    return i.c + (t + e.hiddenTotal() - i.p);
  }, ut = (t) => {
    const i = xt();
    return i.p + (t - i.c) - e.hiddenTotal();
  }, Y = () => P ? k.level * Math.pow(10, -6 / 20) : k.level, jt = (t) => {
    !$ || !u || t === P || (P = t, c.duck(Y(), t ? 1.3 : 0.7));
  }, Pt = (t) => {
    !V || !u || !$ || (R && clearTimeout(R), R = null, t ? u.resume().then(() => c?.duck(Y(), 0.3)) : (c.duck(0, 0.12), R = setTimeout(() => e.hidden() && V && void u.suspend(), 600)));
  }, Dt = () => d ??= (async () => {
    const t = s.sources.generated;
    if (!t) throw new _("unknown-source", "generated");
    let i, a;
    try {
      [i, a] = await Promise.all([t(), s.sources.profile?.()]);
    } catch (f) {
      throw new _("chunk-failed", void 0, f);
    }
    const m = {
      ctx: u,
      master: z,
      seed: r,
      visit: o,
      Transport: at,
      profile: a,
      ctl: kt,
      cx: lt,
      fromCx: ut,
      specs: () => vt,
      loc: () => yt,
      bar: (f, v) => A.bar.emit({ n: f, t: v })
    };
    return B = await i.create(m);
  })().catch((t) => {
    throw d = null, t;
  }), Tt = (t) => {
    const i = s.sources.external?.[t];
    if (!i) return Promise.reject(new _("unknown-source", t));
    let a = w.get(t);
    return a || (a = i().catch((m) => {
      throw w.delete(t), new _("chunk-failed", void 0, m);
    }), w.set(t, a)), a;
  }, Bt = (t) => {
    let i = null;
    const a = () => (i || (i = u.createGain(), i.connect(z.hp)), i), m = () => u.currentTime + 0.05;
    return {
      begin(f, v) {
        const h = a(), E = u.currentTime;
        h.gain.cancelScheduledValues(E), h.gain.setValueAtTime(f.level / Ft.level, E), k.treatment === "light" && t.treat?.(zt(D.snap())), t.start({ ctx: u, out: h, at: v ?? m(), treatment: k.treatment, lite: f.lite });
      },
      end(f, v) {
        u && t.stop(f ?? m(), v ?? 0.6);
      },
      wake() {
        k.treatment === "light" && t.treat?.(zt(D.snap()));
      },
      route() {
      },
      duck(f, v) {
        u && i && i.gain.setTargetAtTime(Math.max(0, f / Ft.level), u.currentTime, v);
      },
      blip(f) {
        t.blip?.(f);
      },
      pulse() {
        return u ? t.pulse(u.currentTime) : 0;
      },
      beat() {
        return u ? t.beat?.(u.currentTime) ?? null : null;
      },
      nextDownbeat(f) {
        if (!u || !t.beat) return f;
        const v = t.beat(lt(f));
        return v ? ut(v.nextDownbeat) : f;
      },
      nextBeat(f) {
        if (!u || !t.beat) return f;
        const v = lt(f), h = t.beat(v);
        return h ? ut(v + (1 - h.phase) * (60 / h.bpm)) : f;
      },
      debug: () => ({})
    };
  }, tt = () => X ??= (async () => {
    const t = s.sources.media;
    if (!t) throw new _("no-media");
    let i;
    try {
      i = await t();
    } catch (a) {
      throw new _("chunk-failed", void 0, a);
    }
    return i.create({
      ctx: () => u,
      master: () => z,
      Transport: Rt,
      ctl: kt,
      lite: Z,
      store: s.mediaStore,
      prefix: s.prefix ?? "adaptive-music",
      limits: () => k.limits,
      files: (a) => A.files.emit({ files: a }),
      warn: (a, m) => A.warning.emit({ code: a, detail: m })
    });
  })().catch((t) => {
    throw X = null, t;
  }), et = async (t, i) => {
    if (t === "media") {
      const a = await tt();
      if (!await a.ready(i)) throw new _("no-media");
      return a;
    }
    if (s.sources.external?.[t]) {
      let a = T.get(t);
      return a || (a = Tt(t).then(Bt).catch((m) => {
        throw T.delete(t), m;
      }), T.set(t, a)), a;
    }
    if (t !== "generated" || !s.sources.generated) throw new _("unknown-source", t);
    return i ? Dt() : null;
  }, ft = (t, i) => {
    const a = n;
    if (n = t, p && i && c !== i) {
      const m = u.currentTime, f = c.beat(), v = f ? c.nextDownbeat(m) : m + 0.05, h = f ? 2 * f.meter * 60 / f.bpm : 0.6;
      c.end(v, h), i.begin({ level: Y(), lite: Z(), route: G, state: L.state, ambient: L.ids }, v), c = i;
    }
    a !== t && A.source.emit({ from: a, to: t });
  }, dt = async () => {
    A.warning.emit({ code: "no-media" });
    const t = s.fallbackSource ?? "generated", i = await et(t, p);
    return ft(t, i), i;
  }, Mt = async (t) => {
    if (I("starting"), !l && (l = !0, k.visits === "local" && !s.seedExplicit && M)) {
      const h = Number(M.get(g));
      o = Number.isSafeInteger(h) && h >= 0 ? h + 1 : 1, M.set(g, String(o));
    }
    if (!u) {
      const h = typeof window > "u" ? void 0 : window.AudioContext || window.webkitAudioContext;
      if (!h)
        throw V = !1, I("off"), new _("unsupported");
      const E = u = new h({ latencyHint: "balanced" });
      E.onstatechange = () => {
        if (K?.abort(), K = null, !V) return;
        const O = E.state;
        if (I(O === "running" ? p ? "running" : "starting" : O === "interrupted" ? "interrupted" : "suspended"), O === "interrupted") {
          const ht = K = new AbortController(), y = () => {
            ht.abort(), E.resume();
          };
          for (const x of ["pointerdown", "keydown"]) window.addEventListener(x, y, { once: !0, signal: ht.signal });
        }
      }, z = Ht(E), rt = Jt({
        ctx: E,
        out: z.ui,
        seed: r,
        ref: Y,
        lite: Z,
        bar: (O) => ot?.barAt(O) ?? null,
        x: () => D.snap().pointer?.x ?? null
      });
    }
    const i = u, a = i.resume().then(() => !0, () => !1);
    i.state !== "running" && I("suspended");
    let m = null, f;
    try {
      for (let h = n; m = await et(h, !0).catch((E) => h === "media" && E.code === "no-media" ? dt() : Promise.reject(E)), h !== n; h = n)
        ;
    } catch (h) {
      f = h;
    }
    const v = await a;
    if (t === C) {
      if (f || !m)
        throw V = !1, I("off"), f;
      if (!v) {
        V = !1, I("off"), A.warning.emit({ code: "context-failed" });
        return;
      }
      P = !1, m.begin({ level: Y(), lite: Z(), route: G, state: L.state, ambient: L.ids }), c = m, $ = !0, wt = [e.onVisibility((h) => Pt(h))], it = setInterval(() => c.wake(), 50), p = !0, I("running");
    }
  }, St = () => {
    if (!u) return;
    const t = u;
    it && clearInterval(it), it = null, R && clearTimeout(R), R = null, j && clearTimeout(j), K?.abort(), K = null;
    for (const i of wt) i();
    wt = [], p = !1, c?.end(), I("off"), j = setTimeout(() => {
      j = null, V || t.suspend();
    }, 800);
  }, W = (t, i) => {
    p && k.uiSounds && u.state === "running" && rt.play(t, i);
  };
  D.on((t) => {
    t.type === "route" ? (G = t.key, p && c.route(t.key), W("route")) : t.type === "presence" && p ? jt(t.band === "away") : t.type === "click" || t.type === "edge" ? (t.type === "click" && p && c.ui?.(), W(t.type)) : t.type === "hover" && (D.snap().pointer?.speed ?? 0) < 1.5 ? W("hover", t.kind) : t.type === "section" && t.id !== null && W("section");
  });
  const nt = {
    register(t) {
      vt = t;
    },
    start(t) {
      p && c === B && B.cueStart(t);
    },
    end(t, i) {
      p && c === B && B.cueEnd(t, !!i);
    },
    ambient(t, i) {
      L = { ids: t, state: i }, p && c === B && (i !== void 0 && B.setState(i), B.ambient(t));
    },
    locate(t) {
      yt = t;
    }
  }, H = () => {
    if (J) throw new _("disposed");
  };
  return {
    get state() {
      return N;
    },
    get source() {
      return c ? n : null;
    },
    async setEnabled(t) {
      if (H(), t === V) {
        t && u && u.state !== "running" && await u.resume();
        return;
      }
      V = t;
      const i = ++C;
      t ? (j && clearTimeout(j), j = null, await Mt(i)) : St();
    },
    async setSource(t) {
      H();
      const i = ++S;
      let a = t, m;
      try {
        m = await et(t, p);
      } catch (f) {
        if (t === "media" && f.code === "no-media")
          a = s.fallbackSource ?? "generated", A.warning.emit({ code: "no-media", detail: a }), m = await et(a, p);
        else
          throw A.warning.emit({ code: f.code, detail: t }), f;
      }
      i === S && !J && ft(a, m);
    },
    async addFiles(t) {
      H();
      const i = [...t];
      return s.sources.media ? tt().then(
        (a) => a.add(i),
        (a) => i.map(() => ({ ok: !1, code: a.code }))
      ) : i.map(() => ({ ok: !1, code: "no-media" }));
    },
    async removeFiles(t) {
      if (H(), !s.sources.media) return;
      const i = await tt();
      await i.remove(t), n === "media" && !await i.ready(!1) && (++S, await dt());
    },
    async listFiles() {
      return H(), s.sources.media ? (await tt()).list() : [];
    },
    setConfig(t) {
      k = It(k, t), t.level !== void 0 && p && c.duck(Y(), 0.2), t.treatment !== void 0 && s.sources.external?.[n] && Tt(n).then((i) => i.treat?.({ mode: k.treatment }));
    },
    getConfig: () => k,
    forgetVisits() {
      M?.remove(g), o = 0;
    },
    input: D.api,
    cues: nt,
    timing: {
      nextDownbeat: (t) => c && u ? c.nextDownbeat(t) : t,
      nextBeat: (t) => c && u ? c.nextBeat(t) : t
    },
    blip(t) {
      t === "error" ? W("error") : p && c ? c.blip(t) : W(t === "ok" ? "confirm" : "click");
    },
    pulse() {
      return c && u && N === "running" ? c.pulse() : 0;
    },
    beat() {
      return c && u && N === "running" ? c.beat() : null;
    },
    on(t, i) {
      return A[t].on(i);
    },
    async dispose() {
      if (!J) {
        V = !1, C++, St(), J = !0, j && clearTimeout(j), D.clear();
        for (const t of Object.keys(A)) A[t].clear();
        await u?.close().catch(() => {
        });
      }
    }
  };
}
function ee(s) {
  return te(s);
}
function Nt(s) {
  const { bus: e, latent: r, director: o, clock: l } = s, b = Et.get();
  let g = 0, M = l.now(), k = !1, u = null;
  const z = (n, S) => {
    const V = Math.max(0, S - M);
    g *= Math.exp(-V / 8), g = Math.min(0.42, g + n * (1 - g)), M = S;
  }, B = (n) => {
    const S = Math.max(0, n - M);
    return g *= Math.exp(-S / 8), M = n, g;
  }, d = ee({
    sources: {
      external: {
        classic: async () => (await import("./classic-source-Dstq-RXz.js")).classicSource
      },
      generated: async () => {
        const n = await import("./generated-entry-DqzYzNa1.js");
        return d.cues.register(n.CUES), n;
      },
      // DEV-ONLY (USER_MEDIA_UI)
      media: void 0
    },
    defaultSource: b.music,
    fallbackSource: "classic",
    config: { tempo: b.tempo, visits: b.visits, treatment: "light" },
    seed: o.world().seed,
    seedExplicit: typeof location < "u" && new URLSearchParams(location.search).has("seed"),
    clock: l,
    prefix: "kolto"
  }), w = [];
  d.input.provide(() => {
    const n = e.frame(), S = r.get(), V = B(l.now()), N = Math.min(1, 1 - (1 - S.energy.fast) * (1 - V * 0.66));
    return {
      pointer: { x: n.pointer.x, y: n.pointer.y, slowX: n.pointer.slowX, slowY: n.pointer.slowY, speed: n.pointer.speed, headingX: n.pointer.headingX, headingY: n.pointer.headingY, headingStrength: n.pointer.headingStrength, fine: n.pointer.fine },
      clicks: n.clicks,
      scroll: { velocity: n.scroll.velocity, depth: n.scroll.depth, accel: n.scroll.accel },
      presence: { p: n.presence.p, band: n.presence.band },
      typing: n.keys.typing,
      reading: n.reading,
      daylight: n.env.daylight,
      latent: {
        ...S,
        energy: { ...S.energy, fast: N }
      },
      env: { sizeClass: n.env.sizeClass, coarse: !n.pointer.fine, tier: n.env.tier }
    };
  }), d.input.event({ type: "route", t: l.now(), key: e.frame().route.key }), w.push(e.on("route", (n) => {
    n.from !== null && z(0.4, n.t), d.input.event({ type: "route", t: n.t, key: n.to });
  })), w.push(e.on("presence", (n) => d.input.event({ type: "presence", t: n.t, band: n.band }))), w.push(e.on("click", (n) => d.input.event({ type: "click", t: n.t }))), w.push(e.on("hover", (n) => d.input.event({ type: "hover", t: n.t, kind: n.kind }))), w.push(e.on("section", (n) => {
    k && n.id !== null && n.id !== u && z(0.14, n.t), k = !0, u = n.id, d.input.event({ type: "section", t: n.t, id: n.id });
  })), w.push(e.on("edge", (n) => d.input.event({ type: "edge", t: n.t }))), w.push(e.on("visibility", (n) => d.input.event({ type: "visibility", t: n.t, visible: n.visible }))), d.cues.locate({
    visible: (n) => o.views.anyVisibleFor(n),
    screenX: (n) => o.views.screenXFor(n),
    width: () => typeof innerWidth == "number" ? innerWidth : 1280
  }), w.push(o.on((n) => n.phase === "end" ? d.cues.end(n.uid, !!n.cut) : d.cues.start(n))), w.push(d.on("state", ({ state: n }) => {
    n === "running" ? o.setSnap(d.timing.nextDownbeat, d.timing.nextBeat) : n === "off" && o.setSnap(null);
  })), w.push(d.on("source", ({ to: n }) => {
    (n === "classic" || n === "generated" || n === "media" && Xt) && Et.setMusic(n);
  }));
  const T = () => {
    const n = Et.get();
    d.setConfig({ tempo: n.tempo, visits: n.visits }), d.setSource(n.music).catch(() => {
    });
  }, X = Et.subscribe(T);
  return {
    get state() {
      return d.state;
    },
    setEnabled(n) {
      if (n && d.state === "off") {
        const S = o.world();
        d.cues.ambient(S.ambient, S.state);
      }
      return d.setEnabled(n);
    },
    blip: (n) => d.blip(n),
    pulse: () => d.pulse(),
    beat: () => d.beat(),
    onBar: (n) => d.on("bar", (S) => n(S.n, S.t)),
    async dispose() {
      X();
      for (const n of w.splice(0)) n();
      await d.dispose(), Lt("audio");
    }
  };
}
const ne = (s) => Gt("audio", () => Nt(s)), ce = /* @__PURE__ */ Object.freeze(/* @__PURE__ */ Object.defineProperty({
  __proto__: null,
  createAudioEngine: Nt,
  getAudioEngine: ne
}, Symbol.toStringTag, { value: "Module" }));
export {
  ie as B,
  oe as a,
  ce as b,
  _t as h,
  Qt as m,
  ae as n,
  bt as s,
  re as u
};
