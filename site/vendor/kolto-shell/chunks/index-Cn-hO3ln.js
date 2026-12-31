import { s as D, b as U, d as q } from "./shell-DZI94hoE.js";
import { a as V, b as $ } from "./rng-JhUDgJxK.js";
const Mt = {
  ring: 0,
  flash: 1,
  tick: 2,
  card: 3,
  token: 4,
  lamp: 5,
  dust: 6,
  rect: 7,
  crate: 8,
  judge: 9
}, O = 59, I = 152, H = [0.1, 0.3], Q = I - O, wt = (t) => [O + t[0] * Q, O + t[1] * Q], B = (t, o, e) => t < o ? o : t > e ? e : t, bt = (t, o, e) => t + (o - t) * e, gt = (t) => {
  const o = B(t, 0, 1);
  return o * o * (3 - 2 * o);
}, kt = (t, o, e) => B((t - o) / (e - o), 0, 1), tt = (t) => t - Math.round(t);
function St(t, o, e, c, i) {
  const s = 1 - i;
  return s * s * s * t + 3 * s * s * i * o + 3 * s * i * i * e + i * i * i * c;
}
const Tt = () => nt({});
function nt(t) {
  return t.fee = t.door = t.hall = t.ga = t.gb = t.shake = t.tint = t.pod = t.wreck = t.mon = 0, t.cam = t.cons = t.spin = t.ctl = t.port = t.dark = t.vd = 0, t.w0 = t.w1 = t.w2 = 1, t;
}
function K(t, o, e, c, i, s = {}) {
  return {
    x: e,
    y: c,
    vx: 0,
    vy: 0,
    kind: t,
    id: i,
    sp: o,
    dir: 1,
    alpha: 1,
    sc: 1,
    fr: 0,
    rot: 0,
    z: 2,
    acc: "",
    carry: 0,
    mode: 0,
    vmax: 10,
    fmax: 6,
    tx: e,
    ty: c,
    cx: e,
    cy: c,
    r: 20,
    wa: 0,
    ph: 0,
    lo: 0,
    hi: 1e9,
    gid: 0,
    tid: -1,
    mask: 0,
    fade: 0,
    tm: 0,
    lit: 1,
    dead: 0,
    ru: 0,
    rnd: null,
    ...s
  };
}
const ot = { selkath: 7, suit: 11.25, loader: 9 }, N = { selkath: 2.7, suit: 3.3, loader: 3.3 }, _ = [0.5, 2 / 3, 1, 1.5, 2], et = (t) => t.bar * t.meter / 4 + t.beat + t.phase;
function st(t, o) {
  const e = V($(t, "motion") ^ Math.imul(o + 1, 2246822507)) + 1831565813 >>> 0;
  let c = Math.imul(e ^ e >>> 15, 1 | e);
  return c = c + Math.imul(c ^ c >>> 7, 61 | c) ^ c, ((c ^ c >>> 14) >>> 0) / 2147483648 - 1;
}
function it(t, o, e, c = 1) {
  const i = (0.82 + 0.36 * t.E) * c;
  return {
    speed: ot[o] * i * (1 + 0.08 * e),
    halfStride: N[o] * (1 - 0.15 * t.T),
    hesitate: 0.1 + 0.25 * t.T,
    linger: 1 + 0.5 * t.F
  };
}
let X = 0, j = 0;
function Z(t, o, e) {
  if (X = o, j = 0, !e) return;
  const c = t / o, i = e.bpm / 60;
  let s = 0, r = 1e9;
  for (let d = 0; d < _.length; d++) {
    const n = Math.abs(c / (_[d] * i) - 1);
    n < r && (r = n, s = _[d]);
  }
  r > 0.1 || (X = t / (s * i), j = s);
}
function ct(t, o) {
  return Z(t.speed, t.halfStride, o), { l: X, fm: j };
}
function Et(t, o, e, c, i, s, r) {
  Z(Math.max(r, 0.01), N[c] * (1 - 0.15 * i.T), s), t.ph += o / X, j && s && (t.ph += 0.5 * tt(s.pos * j - t.ph) * e), t.fr = Math.floor(t.ph) & 1;
}
const rt = (t, o, e) => B(t + (o < 0.2 ? -1 : 1) * (0.15 / 10) * e, 0.85, 1), P = { seek: 1, arrive: 2, wander: 4, sep: 8, align: 16, coh: 32, band: 64, orbit: 128, flee: 256, avoid: 512, ptr: 1024 };
function z(t) {
  const o = t;
  if (o.rnd === void 0) {
    const e = K(t.kind, "", t.x, t.y, t.id, { mode: P.seek | P.arrive | P.sep | P.avoid });
    Object.assign(t, { ...e, ...t });
  }
  return o;
}
function ft(t, o, e, c) {
  const i = t.mode, s = t.fmax, r = c.T ?? 0;
  let d = 0, n = 0, h = 0, x = 0;
  if (i & 3) {
    const l = t.tx - t.x, a = t.ty - t.y, f = Math.hypot(l, a) || 1, y = i & 2 && f < 12 ? t.vmax * f / 12 : t.vmax;
    d += y * l / f - t.vx, n += y * a / f - t.vy;
  }
  if (i & 4 && t.rnd) {
    t.wa += (t.rnd() * 2 - 1) * 1.2 * Math.sqrt(3 * e);
    const a = Math.hypot(t.vx, t.vy) > 0.1 ? Math.atan2(t.vy, t.vx) : t.wa, f = Math.cos(a) * 12 + Math.cos(t.wa) * 5, y = Math.sin(a) * 12 + Math.sin(t.wa) * 5, w = Math.hypot(f, y) || 1, E = 0.5 * (1 - 0.5 * r);
    d += f / w * s * E, n += y / w * s * E;
  }
  if (i & 568) {
    let l = 0, a = 0, f = 0, y = 0, w = 0, E = 0, A = 0, F = 0, L = 0, W = 0;
    for (let k = 0; k < o.length; k++) {
      const p = o[k];
      if (p === t || p.dead) continue;
      const T = t.x - p.x, Y = t.y - p.y, b = Math.hypot(T, Y) || 0.01;
      if (p.kind === "selkath" || p.kind === "harvester" || p.kind === "droid") {
        if (i & 512 && b < 22) {
          const R = (1 - b / 22) * 1.6;
          L += T / b * R, W += Y / b * R;
        }
        continue;
      }
      if (!(p.gid !== t.gid || p.kind !== t.kind)) {
        if (i & 8 && b < 10) {
          const R = Math.min(3, 10 / b - 1);
          l += T / b * R, a += Y / b * R;
        }
        b < 28 && (f += p.vx, y += p.vy, A++), b < 40 && (w += p.x, E += p.y, F++);
      }
    }
    if (d += 1.6 * s * l, n += 1.6 * s * a, h = 2 * s * L, x = 2 * s * W, i & 16 && A) {
      const k = 0.8 + 0.6 * r;
      d += (f / A - t.vx) * k / 2, n += (y / A - t.vy) * k / 2;
    }
    if (i & 32 && F) {
      const k = w / F - t.x, p = E / F - t.y, T = Math.hypot(k, p) || 1;
      d += k / T * s * 0.6, n += p / T * s * 0.6;
    }
  }
  if (i & 64) {
    const l = t.hi >= 1e8, a = l ? c.bandY[0] : t.lo, f = l ? c.bandY[1] : t.hi;
    t.y < a + 6 ? (n += 1.5 * s * ((a + 6 - t.y) / 6) ** 2, t.y < a && t.vy < 0 && (t.vy *= 0.8)) : t.y > f - 6 && (n -= 1.5 * s * ((t.y - f + 6) / 6) ** 2, t.y > f && t.vy > 0 && (t.vy *= 0.8));
  }
  if (i & 128) {
    const l = t.x - t.cx, a = t.y - t.cy, f = Math.hypot(l, a) || 1, y = t.vmax, w = (t.r - f) * 1.5;
    d += -a / f * y + l / f * w - t.vx, n += l / f * y + a / f * w - t.vy;
  }
  if (i & 256) {
    const l = t.x - t.cx, a = t.y - t.cy, f = Math.hypot(l, a) || 1;
    d += l / f * t.vmax - t.vx, n += a / f * t.vmax - t.vy;
  }
  const u = c.pointer;
  if (i & 1024 && u && u.active) {
    const l = t.x - u.x, a = t.y - u.y, f = Math.hypot(l, a);
    if (f < 48 && f > 0.01) {
      const y = 0.15 * s * (1 - f / 48);
      d += l / f * y, n += a / f * y;
    }
  }
  const M = Math.hypot(h, x);
  M > s && (h = h / M * s, x = x / M * s);
  const S = Math.hypot(d, n), v = s - Math.min(M, s);
  S > v && (d = d / S * v, n = n / S * v), d += h, n += x, t.vx += d * e, t.vy += n * e;
  const m = t.vmax * (c.mE ?? 1), g = Math.hypot(t.vx, t.vy);
  g > m && (t.vx = t.vx / g * m, t.vy = t.vy / g * m), t.x += t.vx * e, t.y += t.vy * e, g > 0.5 && (t.dir = t.vx < 0 ? -1 : 1);
}
function dt(t, o, e, c) {
  for (let i = 0; i < o.length; i++) z(o[i]);
  ft(z(t), o, e, c);
}
const G = (t, o) => Math.hypot(t.x - o.x, t.y - o.y), J = (t) => t === "selkath" || t === "harvester", C = (t, o) => t.dead ? 0 : J(t.kind) ? t.y > o + 4 ? 12 : 0 : t.kind === "droid" ? 14 : 0;
function lt(t, o, e, c, i) {
  const s = G(t, o) || 0.01;
  let r = o.y + (t.y - o.y) / s * e, d = o.x + (t.x - o.x) / s * e;
  if (r < c || r > i) {
    r = r < c ? c : i;
    const n = Math.sqrt(Math.max(0, e * e - (r - o.y) ** 2));
    d = o.x + (t.x >= o.x ? n : -n);
  }
  t.x = d, t.y = r;
}
function at(t, o) {
  const e = o.wl ?? O, c = o.fl ?? I, i = c - e, s = o.state[0] === "T";
  let r = 0;
  for (let d = 0; d < t.length; d++) {
    const n = t[d];
    if (!n.dead) {
      if (n.kind === "firaxa") {
        if (o.state === "R3" && !n.fade) {
          n.dead = 1, r++;
          continue;
        }
        let h = null;
        const x = n.hi >= 1e8, u = x ? e : n.lo, M = x ? c : n.hi;
        (n.y < u || n.y > M) && (n.y < u ? u - n.y : n.y - M, n.y = n.y < u ? u : M, r++);
        let S = 0;
        for (let v = 0; v < 4; v++) {
          S = 0;
          for (const m of t) {
            !m.dead && m.id === n.tid && (h = m);
            const g = C(m, e), l = G(n, m) || 0.01;
            if (l > g - 0.01) continue;
            if (S = 1, v > 2) break;
            const a = (n.x - m.x) / l, f = (n.y - m.y) / l;
            lt(n, m, g, u, M);
            const y = n.vx * -a + n.vy * -f;
            y > 0 && (n.vx += a * y, n.vy += f * y), v || r++;
          }
          if (!S) break;
        }
        if (S) {
          const v = n.x;
          let m = 1e9;
          for (const g of [-1, 1]) {
            let l = v;
            for (let a = 0; a < 9; a++)
              for (const f of t) {
                const y = C(f, e), w = Math.sqrt(Math.max(0, y * y - (n.y - f.y) ** 2)) + 0.01;
                y && Math.abs(l - f.x) < w && (l = f.x + g * w);
              }
            Math.abs(l - v) < Math.abs(m - v) && (m = l);
          }
          n.x = m, n.vx = 0, r++;
        }
        h && J(h.kind) && (n.tid = -1, n.mode &= -132, r++);
      } else if (n.kind === "harvester") {
        if (s || o.state === "R1" || o.state === "R3") {
          n.dead = 1, r++;
          continue;
        }
        const h = e + H[0] * i, x = e + H[1] * i;
        (n.y < h || n.y > x) && (n.y = n.y < h ? h : x, r++);
        const u = Math.hypot(n.x - o.ventX, n.y - c);
        u < 30 && (n.x = o.ventX + (n.x - o.ventX) / (u || 1) * 30, r++), n.alpha > 0.55 && (n.alpha = 0.55), n.carry && (n.carry = 0, r++);
      } else if (n.kind === "selkath" && n.sp === "selw" && (s || o.state === "R1" || o.state === "R3")) {
        n.dead = 1, r++;
        continue;
      } else if (n.kind === "sub")
        n.carry && (n.carry = 0, r++);
      else if (n.kind === "giant") {
        if (o.state === "R3") {
          n.dead = 1, r++;
          continue;
        }
        36 * n.sc < 42 && (n.sc = 42 / 36, r++);
        const h = 36 * n.sc, x = 10 * n.sc, u = (Math.max(0, -(n.x - h / 2)) + Math.max(0, n.x + h / 2 - o.frameW)) / h, M = Math.max(0, n.y + x / 2 - o.frameH) / x;
        Math.max(n.mask, u, M) < 0.4 && (n.mask = 0.45, r++);
      }
      n.carry && n.y > e && (n.carry = 0, r++);
    }
  }
  return r;
}
function yt(t, o) {
  for (let e = 0; e < t.length; e++) z(t[e]);
  return at(t, o);
}
function ht(t) {
  return D("motion", () => mt(t));
}
const xt = (t) => D(
  "motionScene",
  () => import("./scene-DcyXDpPX.js").then((o) => o.createScene(t)).catch((o) => {
    throw q("motionScene"), o;
  })
), ut = { dispose() {
}, redraw() {
} };
function mt(t) {
  const o = { E: 0, T: 0, F: 0, Q: 0, P: 1 };
  let e = 1, c = 0, i = !1;
  return {
    gait(s, r) {
      const d = t.latent.get();
      o.E = d.energy.slow, o.T = d.tension.slow, o.F = d.focus.slow, o.Q = d.curiosity.slow, o.P = d.presence;
      const n = t.clock.now();
      e = rt(e, o.P, n - c), c = n;
      const h = it(o, s, st(t.director.world().seed, r), e), x = t.beat?.();
      return x && (h.halfStride = ct(h, { bpm: x.bpm, pos: et(x) }).l), h;
    },
    steer: dt,
    enforceInvariants: yt,
    async mount(s, r) {
      const d = await xt(t);
      return i || r.signal?.aborted || !s.isConnected ? ut : d.mount(s, r);
    },
    dispose() {
      i || (i = !0, U("motionScene"), q("motionScene"), q("motion"));
    }
  };
}
const Rt = /* @__PURE__ */ Object.freeze(/* @__PURE__ */ Object.defineProperty({
  __proto__: null,
  actor: K,
  getMotion: ht
}, Symbol.toStringTag, { value: "Module" }));
export {
  H as B,
  I as F,
  P as M,
  O as W,
  Mt as X,
  K as a,
  wt as b,
  B as c,
  Q as d,
  St as e,
  nt as f,
  Et as g,
  it as h,
  ft as i,
  rt as j,
  Tt as k,
  bt as l,
  at as m,
  st as n,
  et as o,
  Rt as p,
  kt as r,
  gt as s
};
