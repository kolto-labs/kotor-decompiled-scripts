function u(n) {
  let t = n + 2654435769 | 0;
  return t = Math.imul(t ^ t >>> 16, 569420461), t = Math.imul(t ^ t >>> 15, 1935289751), (t ^ t >>> 15) >>> 0;
}
function s(n) {
  let t = n >>> 0;
  return () => {
    t = t + 1831565813 >>> 0;
    let e = Math.imul(t ^ t >>> 15, 1 | t);
    return e = e + Math.imul(e ^ e >>> 7, 61 | e) ^ e, ((e ^ e >>> 14) >>> 0) / 4294967296;
  };
}
const i = {
  world: 2654435769,
  events: 2246822507,
  latent: 3266489909,
  harmony: 668265263,
  melody: 374761393,
  rhythm: 3550635116,
  motif: 3042594569,
  motion: 4251993797
};
function c(n, t) {
  return u((n ^ i[t]) >>> 0);
}
function m(n, t) {
  return s(c(n, t));
}
function h(n) {
  const t = 1 - n(), e = n();
  return Math.sqrt(-2 * Math.log(t)) * Math.cos(2 * Math.PI * e);
}
const o = "0123456789ABCDEFGHJKMNPQRSTVWXYZ", l = 4294967296;
function d(n) {
  let t = n >>> 0, e = "";
  do
    e = o[t % 32] + e, t = Math.floor(t / 32);
  while (t > 0);
  return e;
}
function f(n) {
  if (typeof n != "string" || n.length < 1 || n.length > 7) return null;
  let t = 0;
  for (let e = 0; e < n.length; e++) {
    let r = n[e].toUpperCase();
    r === "I" || r === "L" ? r = "1" : r === "O" && (r = "0");
    const a = o.indexOf(r);
    if (a < 0) return null;
    t = t * 32 + a;
  }
  return t < l ? t : null;
}
function M(n) {
  const t = new URLSearchParams(n).get("seed");
  return t === null ? null : f(t);
}
function p() {
  const n = globalThis.crypto;
  return n && typeof n.getRandomValues == "function" ? n.getRandomValues(new Uint32Array(1))[0] : Math.floor(Math.random() * l) >>> 0;
}
export {
  u as a,
  c as b,
  d as e,
  s as m,
  h as n,
  M as p,
  p as r,
  m as s
};
