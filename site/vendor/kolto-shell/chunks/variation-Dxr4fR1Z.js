import { u as c, IDS as i } from "./layers-BVnSgvBf.js";
const m = [0.125, 0.1875, 0.25, 0.3125, 0.375], p = [151 * Math.sqrt(17), 193 * Math.sqrt(19), 241 * Math.sqrt(23), 307 * Math.sqrt(29)];
function q(r, t, o, a, u, M, f) {
  const s = i.indexOf(t), n = (h) => 2 * (M ? c(r, 20, s, f, h) : c(r, 20, s, a, Math.round(u * 6), h)) - 1;
  return {
    dt: t === "kick" ? 0 : 4e-3 * n(0) + o,
    dB: n(6) < 0 ? 1.5 * n(1) : 0.75 * (n(1) + n(7)),
    ct: t === "arp" || t === "melody" ? 3 * n(2) : 0,
    pan: t === "arp" || t === "ticks" || t === "glint" ? 0.05 * n(3) : 0,
    flt: 1 + 0.15 * n(4),
    att: 1 + 0.2 * n(5)
  };
}
function d(r, t) {
  const o = p.map((a, u) => Math.sin(2 * Math.PI * (t / a + c(r, 21, u))));
  return { tilt: o[0], width: 0.1 * o[1], send: 2 * o[2], duty: o[3] };
}
function y(r, t, o) {
  const a = Math.floor(5 * c(r, 22, t)) + Math.round(d(r, o).duty);
  return { duty: a < 0 ? 0 : a > 4 ? 4 : a, send: 2 * c(r, 23, t) - 1 };
}
export {
  m as DUTY,
  p as SLOW_T,
  d as drift,
  q as micro,
  y as phraseVar
};
