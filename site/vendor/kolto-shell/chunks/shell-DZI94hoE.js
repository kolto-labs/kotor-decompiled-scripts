var Or = { exports: {} }, Zu = {};
var _g;
function zv() {
  if (_g) return Zu;
  _g = 1;
  var i = /* @__PURE__ */ Symbol.for("react.transitional.element"), s = /* @__PURE__ */ Symbol.for("react.fragment");
  function r(c, f, h) {
    var y = null;
    if (h !== void 0 && (y = "" + h), f.key !== void 0 && (y = "" + f.key), "key" in f) {
      h = {};
      for (var g in f)
        g !== "key" && (h[g] = f[g]);
    } else h = f;
    return f = h.ref, {
      $$typeof: i,
      type: c,
      key: y,
      ref: f !== void 0 ? f : null,
      props: h
    };
  }
  return Zu.Fragment = s, Zu.jsx = r, Zu.jsxs = r, Zu;
}
var xg;
function Rv() {
  return xg || (xg = 1, Or.exports = zv()), Or.exports;
}
var M = Rv(), _r = { exports: {} }, Vu = {}, xr = { exports: {} }, Ar = {};
var Ag;
function Nv() {
  return Ag || (Ag = 1, (function(i) {
    function s(B, I) {
      var W = B.length;
      B.push(I);
      e: for (; 0 < W; ) {
        var Te = W - 1 >>> 1, re = B[Te];
        if (0 < f(re, I))
          B[Te] = I, B[W] = re, W = Te;
        else break e;
      }
    }
    function r(B) {
      return B.length === 0 ? null : B[0];
    }
    function c(B) {
      if (B.length === 0) return null;
      var I = B[0], W = B.pop();
      if (W !== I) {
        B[0] = W;
        e: for (var Te = 0, re = B.length, wt = re >>> 1; Te < wt; ) {
          var Qt = 2 * (Te + 1) - 1, nl = B[Qt], b = Qt + 1, C = B[b];
          if (0 > f(nl, W))
            b < re && 0 > f(C, nl) ? (B[Te] = C, B[b] = W, Te = b) : (B[Te] = nl, B[Qt] = W, Te = Qt);
          else if (b < re && 0 > f(C, W))
            B[Te] = C, B[b] = W, Te = b;
          else break e;
        }
      }
      return I;
    }
    function f(B, I) {
      var W = B.sortIndex - I.sortIndex;
      return W !== 0 ? W : B.id - I.id;
    }
    if (i.unstable_now = void 0, typeof performance == "object" && typeof performance.now == "function") {
      var h = performance;
      i.unstable_now = function() {
        return h.now();
      };
    } else {
      var y = Date, g = y.now();
      i.unstable_now = function() {
        return y.now() - g;
      };
    }
    var A = [], T = [], O = 1, m = null, R = 3, H = !1, D = !1, Z = !1, U = !1, L = typeof setTimeout == "function" ? setTimeout : null, $ = typeof clearTimeout == "function" ? clearTimeout : null, q = typeof setImmediate < "u" ? setImmediate : null;
    function ae(B) {
      for (var I = r(T); I !== null; ) {
        if (I.callback === null) c(T);
        else if (I.startTime <= B)
          c(T), I.sortIndex = I.expirationTime, s(A, I);
        else break;
        I = r(T);
      }
    }
    function le(B) {
      if (Z = !1, ae(B), !D)
        if (r(A) !== null)
          D = !0, he || (he = !0, Ve());
        else {
          var I = r(T);
          I !== null && je(le, I.startTime - B);
        }
    }
    var he = !1, P = -1, ue = 5, Ye = -1;
    function tt() {
      return U ? !0 : !(i.unstable_now() - Ye < ue);
    }
    function lt() {
      if (U = !1, he) {
        var B = i.unstable_now();
        Ye = B;
        var I = !0;
        try {
          e: {
            D = !1, Z && (Z = !1, $(P), P = -1), H = !0;
            var W = R;
            try {
              t: {
                for (ae(B), m = r(A); m !== null && !(m.expirationTime > B && tt()); ) {
                  var Te = m.callback;
                  if (typeof Te == "function") {
                    m.callback = null, R = m.priorityLevel;
                    var re = Te(
                      m.expirationTime <= B
                    );
                    if (B = i.unstable_now(), typeof re == "function") {
                      m.callback = re, ae(B), I = !0;
                      break t;
                    }
                    m === r(A) && c(A), ae(B);
                  } else c(A);
                  m = r(A);
                }
                if (m !== null) I = !0;
                else {
                  var wt = r(T);
                  wt !== null && je(
                    le,
                    wt.startTime - B
                  ), I = !1;
                }
              }
              break e;
            } finally {
              m = null, R = W, H = !1;
            }
            I = void 0;
          }
        } finally {
          I ? Ve() : he = !1;
        }
      }
    }
    var Ve;
    if (typeof q == "function")
      Ve = function() {
        q(lt);
      };
    else if (typeof MessageChannel < "u") {
      var ll = new MessageChannel(), ml = ll.port2;
      ll.port1.onmessage = lt, Ve = function() {
        ml.postMessage(null);
      };
    } else
      Ve = function() {
        L(lt, 0);
      };
    function je(B, I) {
      P = L(function() {
        B(i.unstable_now());
      }, I);
    }
    i.unstable_IdlePriority = 5, i.unstable_ImmediatePriority = 1, i.unstable_LowPriority = 4, i.unstable_NormalPriority = 3, i.unstable_Profiling = null, i.unstable_UserBlockingPriority = 2, i.unstable_cancelCallback = function(B) {
      B.callback = null;
    }, i.unstable_forceFrameRate = function(B) {
      0 > B || 125 < B ? console.error(
        "forceFrameRate takes a positive int between 0 and 125, forcing frame rates higher than 125 fps is not supported"
      ) : ue = 0 < B ? Math.floor(1e3 / B) : 5;
    }, i.unstable_getCurrentPriorityLevel = function() {
      return R;
    }, i.unstable_next = function(B) {
      switch (R) {
        case 1:
        case 2:
        case 3:
          var I = 3;
          break;
        default:
          I = R;
      }
      var W = R;
      R = I;
      try {
        return B();
      } finally {
        R = W;
      }
    }, i.unstable_requestPaint = function() {
      U = !0;
    }, i.unstable_runWithPriority = function(B, I) {
      switch (B) {
        case 1:
        case 2:
        case 3:
        case 4:
        case 5:
          break;
        default:
          B = 3;
      }
      var W = R;
      R = B;
      try {
        return I();
      } finally {
        R = W;
      }
    }, i.unstable_scheduleCallback = function(B, I, W) {
      var Te = i.unstable_now();
      switch (typeof W == "object" && W !== null ? (W = W.delay, W = typeof W == "number" && 0 < W ? Te + W : Te) : W = Te, B) {
        case 1:
          var re = -1;
          break;
        case 2:
          re = 250;
          break;
        case 5:
          re = 1073741823;
          break;
        case 4:
          re = 1e4;
          break;
        default:
          re = 5e3;
      }
      return re = W + re, B = {
        id: O++,
        callback: I,
        priorityLevel: B,
        startTime: W,
        expirationTime: re,
        sortIndex: -1
      }, W > Te ? (B.sortIndex = W, s(T, B), r(A) === null && B === r(T) && (Z ? ($(P), P = -1) : Z = !0, je(le, W - Te))) : (B.sortIndex = re, s(A, B), D || H || (D = !0, he || (he = !0, Ve()))), B;
    }, i.unstable_shouldYield = tt, i.unstable_wrapCallback = function(B) {
      var I = R;
      return function() {
        var W = R;
        R = I;
        try {
          return B.apply(this, arguments);
        } finally {
          R = W;
        }
      };
    };
  })(Ar)), Ar;
}
var zg;
function kv() {
  return zg || (zg = 1, xr.exports = Nv()), xr.exports;
}
var zr = { exports: {} }, ne = {};
var Rg;
function Mv() {
  if (Rg) return ne;
  Rg = 1;
  var i = /* @__PURE__ */ Symbol.for("react.transitional.element"), s = /* @__PURE__ */ Symbol.for("react.portal"), r = /* @__PURE__ */ Symbol.for("react.fragment"), c = /* @__PURE__ */ Symbol.for("react.strict_mode"), f = /* @__PURE__ */ Symbol.for("react.profiler"), h = /* @__PURE__ */ Symbol.for("react.consumer"), y = /* @__PURE__ */ Symbol.for("react.context"), g = /* @__PURE__ */ Symbol.for("react.forward_ref"), A = /* @__PURE__ */ Symbol.for("react.suspense"), T = /* @__PURE__ */ Symbol.for("react.memo"), O = /* @__PURE__ */ Symbol.for("react.lazy"), m = /* @__PURE__ */ Symbol.for("react.activity"), R = /* @__PURE__ */ Symbol.for("react.view_transition"), H = Symbol.iterator;
  function D(b) {
    return b === null || typeof b != "object" ? null : (b = H && b[H] || b["@@iterator"], typeof b == "function" ? b : null);
  }
  var Z = {
    isMounted: function() {
      return !1;
    },
    enqueueForceUpdate: function() {
    },
    enqueueReplaceState: function() {
    },
    enqueueSetState: function() {
    }
  }, U = Object.assign, L = {};
  function $(b, C, Y) {
    this.props = b, this.context = C, this.refs = L, this.updater = Y || Z;
  }
  $.prototype.isReactComponent = {}, $.prototype.setState = function(b, C) {
    if (typeof b != "object" && typeof b != "function" && b != null)
      throw Error(
        "takes an object of state variables to update or a function which returns an object of state variables."
      );
    this.updater.enqueueSetState(this, b, C, "setState");
  }, $.prototype.forceUpdate = function(b) {
    this.updater.enqueueForceUpdate(this, b, "forceUpdate");
  };
  function q() {
  }
  q.prototype = $.prototype;
  function ae(b, C, Y) {
    this.props = b, this.context = C, this.refs = L, this.updater = Y || Z;
  }
  var le = ae.prototype = new q();
  le.constructor = ae, U(le, $.prototype), le.isPureReactComponent = !0;
  var he = Array.isArray;
  function P() {
  }
  var ue = { H: null, A: null, T: null, S: null }, Ye = Object.prototype.hasOwnProperty;
  function tt(b, C, Y) {
    var K = Y.ref;
    return {
      $$typeof: i,
      type: b,
      key: C,
      ref: K !== void 0 ? K : null,
      props: Y
    };
  }
  function lt(b, C) {
    return tt(b.type, C, b.props);
  }
  function Ve(b) {
    return typeof b == "object" && b !== null && b.$$typeof === i;
  }
  function ll(b) {
    var C = { "=": "=0", ":": "=2" };
    return "$" + b.replace(/[=:]/g, function(Y) {
      return C[Y];
    });
  }
  var ml = /\/+/g;
  function je(b, C) {
    return typeof b == "object" && b !== null && b.key != null ? ll("" + b.key) : C.toString(36);
  }
  function B(b) {
    switch (b.status) {
      case "fulfilled":
        return b.value;
      case "rejected":
        throw b.reason;
      default:
        switch (typeof b.status == "string" ? b.then(P, P) : (b.status = "pending", b.then(
          function(C) {
            b.status === "pending" && (b.status = "fulfilled", b.value = C);
          },
          function(C) {
            b.status === "pending" && (b.status = "rejected", b.reason = C);
          }
        )), b.status) {
          case "fulfilled":
            return b.value;
          case "rejected":
            throw b.reason;
        }
    }
    throw b;
  }
  function I(b, C, Y, K, me) {
    var ge = typeof b;
    (ge === "undefined" || ge === "boolean") && (b = null);
    var ve = !1;
    if (b === null) ve = !0;
    else
      switch (ge) {
        case "bigint":
        case "string":
        case "number":
          ve = !0;
          break;
        case "object":
          switch (b.$$typeof) {
            case i:
            case s:
              ve = !0;
              break;
            case O:
              return ve = b._init, I(
                ve(b._payload),
                C,
                Y,
                K,
                me
              );
          }
      }
    if (ve)
      return me = me(b), ve = K === "" ? "." + je(b, 0) : K, he(me) ? (Y = "", ve != null && (Y = ve.replace(ml, "$&/") + "/"), I(me, C, Y, "", function(yt) {
        return yt;
      })) : me != null && (Ve(me) && (me = lt(
        me,
        Y + (me.key == null || b && b.key === me.key ? "" : ("" + me.key).replace(
          ml,
          "$&/"
        ) + "/") + ve
      )), C.push(me)), 1;
    ve = 0;
    var X = K === "" ? "." : K + ":";
    if (he(b))
      for (var ee = 0; ee < b.length; ee++)
        K = b[ee], ge = X + je(K, ee), ve += I(
          K,
          C,
          Y,
          ge,
          me
        );
    else if (ee = D(b), typeof ee == "function")
      for (b = ee.call(b), ee = 0; !(K = b.next()).done; )
        K = K.value, ge = X + je(K, ee++), ve += I(
          K,
          C,
          Y,
          ge,
          me
        );
    else if (ge === "object") {
      if (typeof b.then == "function")
        return I(
          B(b),
          C,
          Y,
          K,
          me
        );
      throw C = String(b), Error(
        "Objects are not valid as a React child (found: " + (C === "[object Object]" ? "object with keys {" + Object.keys(b).join(", ") + "}" : C) + "). If you meant to render a collection of children, use an array instead."
      );
    }
    return ve;
  }
  function W(b, C, Y) {
    if (b == null) return b;
    var K = [], me = 0;
    return I(b, K, "", "", function(ge) {
      return C.call(Y, ge, me++);
    }), K;
  }
  function Te(b) {
    if (b._status === -1) {
      var C = b._result, Y = C();
      Y.then(
        function(K) {
          (b._status === 0 || b._status === -1) && (b._status = 1, b._result = K, Y.status === void 0 && (Y.status = "fulfilled", Y.value = K));
        },
        function(K) {
          (b._status === 0 || b._status === -1) && (b._status = 2, b._result = K, Y.status === void 0 && (Y.status = "rejected", Y.reason = K));
        }
      ), b._status === -1 && (b._status = 0, b._result = Y);
    }
    if (b._status === 1) return b._result.default;
    throw b._result;
  }
  var re = typeof reportError == "function" ? reportError : function(b) {
    if (typeof window == "object" && typeof window.ErrorEvent == "function") {
      var C = new window.ErrorEvent("error", {
        bubbles: !0,
        cancelable: !0,
        message: typeof b == "object" && b !== null && typeof b.message == "string" ? String(b.message) : String(b),
        error: b
      });
      if (!window.dispatchEvent(C)) return;
    } else if (typeof process == "object" && typeof process.emit == "function") {
      process.emit("uncaughtException", b);
      return;
    }
    console.error(b);
  };
  function wt(b) {
    var C = ue.T, Y = {};
    Y.types = C !== null ? C.types : null, ue.T = Y;
    try {
      var K = b(), me = ue.S;
      me !== null && me(Y, K), typeof K == "object" && K !== null && typeof K.then == "function" && K.then(P, re);
    } catch (ge) {
      re(ge);
    } finally {
      C !== null && Y.types !== null && (C.types = Y.types), ue.T = C;
    }
  }
  function Qt(b) {
    var C = ue.T;
    if (C !== null) {
      var Y = C.types;
      Y === null ? C.types = [b] : Y.indexOf(b) === -1 && Y.push(b);
    } else wt(Qt.bind(null, b));
  }
  var nl = {
    map: W,
    forEach: function(b, C, Y) {
      W(
        b,
        function() {
          C.apply(this, arguments);
        },
        Y
      );
    },
    count: function(b) {
      var C = 0;
      return W(b, function() {
        C++;
      }), C;
    },
    toArray: function(b) {
      return W(b, function(C) {
        return C;
      }) || [];
    },
    only: function(b) {
      if (!Ve(b))
        throw Error(
          "React.Children.only expected to receive a single React element child."
        );
      return b;
    }
  };
  return ne.Activity = m, ne.Children = nl, ne.Component = $, ne.Fragment = r, ne.Profiler = f, ne.PureComponent = ae, ne.StrictMode = c, ne.Suspense = A, ne.ViewTransition = R, ne.__CLIENT_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE = ue, ne.__COMPILER_RUNTIME = {
    __proto__: null,
    c: function(b) {
      return ue.H.useMemoCache(b);
    }
  }, ne.addTransitionType = Qt, ne.cache = function(b) {
    return function() {
      return b.apply(null, arguments);
    };
  }, ne.cacheSignal = function() {
    return null;
  }, ne.cloneElement = function(b, C, Y) {
    if (b == null)
      throw Error(
        "The argument must be a React element, but you passed " + b + "."
      );
    var K = U({}, b.props), me = b.key;
    if (C != null)
      for (ge in C.key !== void 0 && (me = "" + C.key), C)
        !Ye.call(C, ge) || ge === "key" || ge === "__self" || ge === "__source" || ge === "ref" && C.ref === void 0 || (K[ge] = C[ge]);
    var ge = arguments.length - 2;
    if (ge === 1) K.children = Y;
    else if (1 < ge) {
      for (var ve = Array(ge), X = 0; X < ge; X++)
        ve[X] = arguments[X + 2];
      K.children = ve;
    }
    return tt(b.type, me, K);
  }, ne.createContext = function(b) {
    return b = {
      $$typeof: y,
      _currentValue: b,
      _currentValue2: b,
      _threadCount: 0,
      Provider: null,
      Consumer: null
    }, b.Provider = b, b.Consumer = {
      $$typeof: h,
      _context: b
    }, b;
  }, ne.createElement = function(b, C, Y) {
    var K, me = {}, ge = null;
    if (C != null)
      for (K in C.key !== void 0 && (ge = "" + C.key), C)
        Ye.call(C, K) && K !== "key" && K !== "__self" && K !== "__source" && (me[K] = C[K]);
    var ve = arguments.length - 2;
    if (ve === 1) me.children = Y;
    else if (1 < ve) {
      for (var X = Array(ve), ee = 0; ee < ve; ee++)
        X[ee] = arguments[ee + 2];
      me.children = X;
    }
    if (b && b.defaultProps)
      for (K in ve = b.defaultProps, ve)
        me[K] === void 0 && (me[K] = ve[K]);
    return tt(b, ge, me);
  }, ne.createRef = function() {
    return { current: null };
  }, ne.forwardRef = function(b) {
    return { $$typeof: g, render: b };
  }, ne.isValidElement = Ve, ne.lazy = function(b) {
    return {
      $$typeof: O,
      _payload: { _status: -1, _result: b },
      _init: Te
    };
  }, ne.memo = function(b, C) {
    return {
      $$typeof: T,
      type: b,
      compare: C === void 0 ? null : C
    };
  }, ne.startTransition = wt, ne.unstable_useCacheRefresh = function() {
    return ue.H.useCacheRefresh();
  }, ne.use = function(b) {
    return ue.H.use(b);
  }, ne.useActionState = function(b, C, Y) {
    return ue.H.useActionState(b, C, Y);
  }, ne.useCallback = function(b, C) {
    return ue.H.useCallback(b, C);
  }, ne.useContext = function(b) {
    return ue.H.useContext(b);
  }, ne.useDebugValue = function() {
  }, ne.useDeferredValue = function(b, C) {
    return ue.H.useDeferredValue(b, C);
  }, ne.useEffect = function(b, C) {
    return ue.H.useEffect(b, C);
  }, ne.useEffectEvent = function(b) {
    return ue.H.useEffectEvent(b);
  }, ne.useId = function() {
    return ue.H.useId();
  }, ne.useImperativeHandle = function(b, C, Y) {
    return ue.H.useImperativeHandle(b, C, Y);
  }, ne.useInsertionEffect = function(b, C) {
    return ue.H.useInsertionEffect(b, C);
  }, ne.useLayoutEffect = function(b, C) {
    return ue.H.useLayoutEffect(b, C);
  }, ne.useMemo = function(b, C) {
    return ue.H.useMemo(b, C);
  }, ne.useOptimistic = function(b, C) {
    return ue.H.useOptimistic(b, C);
  }, ne.useReducer = function(b, C, Y) {
    return ue.H.useReducer(b, C, Y);
  }, ne.useRef = function(b) {
    return ue.H.useRef(b);
  }, ne.useState = function(b) {
    return ue.H.useState(b);
  }, ne.useSyncExternalStore = function(b, C, Y) {
    return ue.H.useSyncExternalStore(
      b,
      C,
      Y
    );
  }, ne.useTransition = function() {
    return ue.H.useTransition();
  }, ne.version = "19.3.0", ne;
}
var Ng;
function Xr() {
  return Ng || (Ng = 1, zr.exports = Mv()), zr.exports;
}
var Rr = { exports: {} }, gt = {};
var kg;
function Cv() {
  if (kg) return gt;
  kg = 1;
  var i = Xr();
  function s(O) {
    var m = "https://react.dev/errors/" + O;
    if (1 < arguments.length) {
      m += "?args[]=" + encodeURIComponent(arguments[1]);
      for (var R = 2; R < arguments.length; R++)
        m += "&args[]=" + encodeURIComponent(arguments[R]);
    }
    return "Minified React error #" + O + "; visit " + m + " for the full message or use the non-minified dev environment for full errors and additional helpful warnings.";
  }
  function r() {
  }
  var c = {
    d: {
      f: r,
      r: function() {
        throw Error(s(522));
      },
      D: r,
      C: r,
      L: r,
      m: r,
      X: r,
      S: r,
      M: r
    },
    p: 0,
    findDOMNode: null
  }, f = /* @__PURE__ */ Symbol.for("react.portal"), h = /* @__PURE__ */ Symbol.for("react.recoverable"), y = /* @__PURE__ */ Symbol.for("react.optimistic_key");
  function g(O, m, R) {
    var H = 3 < arguments.length && arguments[3] !== void 0 ? arguments[3] : null;
    return {
      $$typeof: f,
      key: H == null ? null : H === y ? y : "" + H,
      children: O,
      containerInfo: m,
      implementation: R
    };
  }
  var A = i.__CLIENT_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE;
  function T(O, m) {
    if (O === "font") return "";
    if (typeof m == "string")
      return m === "use-credentials" ? m : "";
  }
  return gt.__DOM_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE = c, gt.browser = function(O) {
    return { $$typeof: h, _reason: O };
  }, gt.createPortal = function(O, m) {
    var R = 2 < arguments.length && arguments[2] !== void 0 ? arguments[2] : null;
    if (!m || m.nodeType !== 1 && m.nodeType !== 9 && m.nodeType !== 11)
      throw Error(s(299));
    return g(O, m, null, R);
  }, gt.flushSync = function(O) {
    var m = A.T, R = c.p;
    try {
      if (A.T = null, c.p = 2, O) return O();
    } finally {
      A.T = m, c.p = R, c.d.f();
    }
  }, gt.preconnect = function(O, m) {
    typeof O == "string" && (m ? (m = m.crossOrigin, m = typeof m == "string" ? m === "use-credentials" ? m : "" : void 0) : m = null, c.d.C(O, m));
  }, gt.prefetchDNS = function(O) {
    typeof O == "string" && c.d.D(O);
  }, gt.preinit = function(O, m) {
    if (typeof O == "string" && m && typeof m.as == "string") {
      var R = m.as, H = T(R, m.crossOrigin), D = typeof m.integrity == "string" ? m.integrity : void 0, Z = typeof m.fetchPriority == "string" ? m.fetchPriority : void 0;
      R === "style" ? c.d.S(
        O,
        typeof m.precedence == "string" ? m.precedence : void 0,
        {
          crossOrigin: H,
          integrity: D,
          fetchPriority: Z
        }
      ) : R === "script" && c.d.X(O, {
        crossOrigin: H,
        integrity: D,
        fetchPriority: Z,
        nonce: typeof m.nonce == "string" ? m.nonce : void 0
      });
    }
  }, gt.preinitModule = function(O, m) {
    if (typeof O == "string")
      if (typeof m == "object" && m !== null) {
        if (m.as == null || m.as === "script") {
          var R = T(
            m.as,
            m.crossOrigin
          );
          c.d.M(O, {
            crossOrigin: R,
            integrity: typeof m.integrity == "string" ? m.integrity : void 0,
            nonce: typeof m.nonce == "string" ? m.nonce : void 0,
            fetchPriority: typeof m.fetchPriority == "string" ? m.fetchPriority : void 0
          });
        }
      } else m == null && c.d.M(O);
  }, gt.preload = function(O, m) {
    if (typeof O == "string" && typeof m == "object" && m !== null && typeof m.as == "string") {
      var R = m.as, H = T(R, m.crossOrigin);
      c.d.L(O, R, {
        crossOrigin: H,
        integrity: typeof m.integrity == "string" ? m.integrity : void 0,
        nonce: typeof m.nonce == "string" ? m.nonce : void 0,
        type: typeof m.type == "string" ? m.type : void 0,
        fetchPriority: typeof m.fetchPriority == "string" ? m.fetchPriority : void 0,
        referrerPolicy: typeof m.referrerPolicy == "string" ? m.referrerPolicy : void 0,
        imageSrcSet: typeof m.imageSrcSet == "string" ? m.imageSrcSet : void 0,
        imageSizes: typeof m.imageSizes == "string" ? m.imageSizes : void 0,
        media: typeof m.media == "string" ? m.media : void 0
      });
    }
  }, gt.preloadModule = function(O, m) {
    if (typeof O == "string")
      if (m) {
        var R = T(m.as, m.crossOrigin);
        c.d.m(O, {
          as: typeof m.as == "string" && m.as !== "script" ? m.as : void 0,
          crossOrigin: R,
          integrity: typeof m.integrity == "string" ? m.integrity : void 0,
          nonce: typeof m.nonce == "string" ? m.nonce : void 0,
          fetchPriority: typeof m.fetchPriority == "string" ? m.fetchPriority : void 0
        });
      } else c.d.m(O);
  }, gt.requestFormReset = function(O) {
    c.d.r(O);
  }, gt.unstable_batchedUpdates = function(O, m) {
    return O(m);
  }, gt.useFormState = function(O, m, R) {
    return A.H.useFormState(O, m, R);
  }, gt.useFormStatus = function() {
    return A.H.useHostTransitionStatus();
  }, gt.version = "19.3.0", gt;
}
var Mg;
function Dv() {
  if (Mg) return Rr.exports;
  Mg = 1;
  function i() {
    if (!(typeof __REACT_DEVTOOLS_GLOBAL_HOOK__ > "u" || typeof __REACT_DEVTOOLS_GLOBAL_HOOK__.checkDCE != "function"))
      try {
        __REACT_DEVTOOLS_GLOBAL_HOOK__.checkDCE(i);
      } catch (s) {
        console.error(s);
      }
  }
  return i(), Rr.exports = Cv(), Rr.exports;
}
var Cg;
function Uv() {
  if (Cg) return Vu;
  Cg = 1;
  var i = kv(), s = Xr(), r = Dv();
  function c(e) {
    var t = "https://react.dev/errors/" + e;
    if (1 < arguments.length) {
      t += "?args[]=" + encodeURIComponent(arguments[1]);
      for (var l = 2; l < arguments.length; l++)
        t += "&args[]=" + encodeURIComponent(arguments[l]);
    }
    return "Minified React error #" + e + "; visit " + t + " for the full message or use the non-minified dev environment for full errors and additional helpful warnings.";
  }
  function f(e) {
    return !(!e || e.nodeType !== 1 && e.nodeType !== 9 && e.nodeType !== 11);
  }
  function h(e) {
    for (var t = e, l = t; l && !l.alternate; )
      t = l, (t.flags & 4098) !== 0 && (e = t.return), l = t.return;
    for (; t.return; ) t = t.return;
    return t.tag === 3 ? e : null;
  }
  function y(e) {
    if (e.tag === 13) {
      var t = e.memoizedState;
      if (t === null && (e = e.alternate, e !== null && (t = e.memoizedState)), t !== null) return t.dehydrated;
    }
    return null;
  }
  function g(e) {
    if (e.tag === 31) {
      var t = e.memoizedState;
      if (t === null && (e = e.alternate, e !== null && (t = e.memoizedState)), t !== null) return t.dehydrated;
    }
    return null;
  }
  function A(e) {
    if (h(e) !== e)
      throw Error(c(188));
  }
  function T(e) {
    var t = e.alternate;
    if (!t) {
      if (t = h(e), t === null) throw Error(c(188));
      return t !== e ? null : e;
    }
    for (var l = e, n = t; ; ) {
      var a = l.return;
      if (a === null) break;
      var u = a.alternate;
      if (u === null) {
        if (n = a.return, n !== null) {
          l = n;
          continue;
        }
        break;
      }
      if (a.child === u.child) {
        for (u = a.child; u; ) {
          if (u === l) return A(a), e;
          if (u === n) return A(a), t;
          u = u.sibling;
        }
        throw Error(c(188));
      }
      if (l.return !== n.return) l = a, n = u;
      else {
        for (var o = !1, d = a.child; d; ) {
          if (d === l) {
            o = !0, l = a, n = u;
            break;
          }
          if (d === n) {
            o = !0, n = a, l = u;
            break;
          }
          d = d.sibling;
        }
        if (!o) {
          for (d = u.child; d; ) {
            if (d === l) {
              o = !0, l = u, n = a;
              break;
            }
            if (d === n) {
              o = !0, n = u, l = a;
              break;
            }
            d = d.sibling;
          }
          if (!o) throw Error(c(189));
        }
      }
      if (l.alternate !== n) throw Error(c(190));
    }
    if (l.tag !== 3) throw Error(c(188));
    return l.stateNode.current === l ? e : t;
  }
  function O(e) {
    var t = e.tag;
    if (t === 5 || t === 26 || t === 27 || t === 6) return e;
    for (e = e.child; e !== null; ) {
      if (t = O(e), t !== null) return t;
      e = e.sibling;
    }
    return null;
  }
  function m(e, t, l, n, a, u) {
    for (; e !== null; ) {
      if ((e.tag === 5 || e.tag === 27 || e.tag === 6) && l(e, n, a, u) || (e.tag !== 22 || e.memoizedState === null) && (t || e.tag !== 5 && e.tag !== 27) && m(
        e.child,
        t,
        l,
        n,
        a,
        u
      ))
        return !0;
      e = e.sibling;
    }
    return !1;
  }
  function R(e) {
    for (e = e.return; e !== null; ) {
      if (e.tag === 3 || e.tag === 5 || e.tag === 27) return e;
      e = e.return;
    }
    return null;
  }
  function H(e) {
    var t = !1;
    for (e = e.return; e !== null && (e.tag === 4 && (t = !0), !(e.tag === 3 || e.tag === 5 || e.tag === 27)); )
      e = e.return;
    return t;
  }
  function D(e) {
    var t = [null, null], l = R(e);
    return l === null || Z(
      t,
      e,
      l.child,
      { foundSelf: !1 }
    ), t;
  }
  function Z(e, t, l, n) {
    for (; l !== null; ) {
      if (l === t) n.foundSelf = !0;
      else if (l.tag === 5 || l.tag === 27 || l.tag === 6) {
        if (n.foundSelf) return e[1] = l, !0;
        e[0] = l;
      } else if ((l.tag !== 22 || l.memoizedState === null) && Z(
        e,
        t,
        l.child,
        n
      ))
        return !0;
      l = l.sibling;
    }
    return !1;
  }
  function U(e) {
    switch (e.tag) {
      case 5:
      case 27:
      case 6:
        return e.stateNode;
      case 3:
        return e.stateNode.containerInfo;
      default:
        throw Error(c(559));
    }
  }
  var L = null, $ = null;
  function q(e, t, l) {
    return e === l ? !0 : e === t ? (L = e, !0) : !1;
  }
  function ae(e, t, l) {
    return e === l ? ($ = e, !1) : e === t ? ($ !== null && (L = e), !0) : !1;
  }
  function le(e) {
    if (e === null) return null;
    do
      e = e === null ? null : e.return;
    while (e && e.tag !== 5 && e.tag !== 27 && e.tag !== 3);
    return e || null;
  }
  function he(e, t, l) {
    for (var n = 0, a = e; a; a = l(a)) n++;
    a = 0;
    for (var u = t; u; u = l(u)) a++;
    for (; 0 < n - a; ) e = l(e), n--;
    for (; 0 < a - n; ) t = l(t), a--;
    for (; n--; ) {
      if (e === t || t !== null && e === t.alternate)
        return e;
      e = l(e), t = l(t);
    }
    return null;
  }
  var P = Object.assign, ue = /* @__PURE__ */ Symbol.for("react.element"), Ye = /* @__PURE__ */ Symbol.for("react.transitional.element"), tt = /* @__PURE__ */ Symbol.for("react.portal"), lt = /* @__PURE__ */ Symbol.for("react.fragment"), Ve = /* @__PURE__ */ Symbol.for("react.strict_mode"), ll = /* @__PURE__ */ Symbol.for("react.profiler"), ml = /* @__PURE__ */ Symbol.for("react.consumer"), je = /* @__PURE__ */ Symbol.for("react.context"), B = /* @__PURE__ */ Symbol.for("react.forward_ref"), I = /* @__PURE__ */ Symbol.for("react.suspense"), W = /* @__PURE__ */ Symbol.for("react.suspense_list"), Te = /* @__PURE__ */ Symbol.for("react.memo"), re = /* @__PURE__ */ Symbol.for("react.lazy"), wt = /* @__PURE__ */ Symbol.for("react.activity"), Qt = /* @__PURE__ */ Symbol.for("react.legacy_hidden"), nl = /* @__PURE__ */ Symbol.for("react.memo_cache_sentinel"), b = /* @__PURE__ */ Symbol.for("react.view_transition"), C = /* @__PURE__ */ Symbol.for("react.recoverable"), Y = Symbol.iterator;
  function K(e) {
    return e === null || typeof e != "object" ? null : (e = Y && e[Y] || e["@@iterator"], typeof e == "function" ? e : null);
  }
  var me = /* @__PURE__ */ Symbol.for("react.client.reference");
  function ge(e) {
    if (e == null) return null;
    if (typeof e == "function")
      return e.$$typeof === me ? null : e.displayName || e.name || null;
    if (typeof e == "string") return e;
    switch (e) {
      case lt:
        return "Fragment";
      case ll:
        return "Profiler";
      case Ve:
        return "StrictMode";
      case I:
        return "Suspense";
      case W:
        return "SuspenseList";
      case wt:
        return "Activity";
      case b:
        return "ViewTransition";
    }
    if (typeof e == "object")
      switch (e.$$typeof) {
        case tt:
          return "Portal";
        case je:
          return e.displayName || "Context";
        case ml:
          return (e._context.displayName || "Context") + ".Consumer";
        case B:
          var t = e.render;
          return e = e.displayName, e || (e = t.displayName || t.name || "", e = e !== "" ? "ForwardRef(" + e + ")" : "ForwardRef"), e;
        case Te:
          return t = e.displayName || null, t !== null ? t : ge(e.type) || "Memo";
        case re:
          t = e._payload, e = e._init;
          try {
            return ge(e(t));
          } catch {
          }
      }
    return null;
  }
  var ve = Array.isArray, X = s.__CLIENT_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE, ee = r.__DOM_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE, yt = {
    pending: !1,
    data: null,
    method: null,
    action: null
  }, Je = [], al = -1;
  function Ot(e) {
    return { current: e };
  }
  function Qe(e) {
    0 > al || (e.current = Je[al], Je[al] = null, al--);
  }
  function Se(e, t) {
    al++, Je[al] = e.current, e.current = t;
  }
  var Mt = Ot(null), kl = Ot(null), Xt = Ot(null), xn = Ot(null);
  function An(e, t) {
    switch (Se(Xt, t), Se(kl, e), Se(Mt, null), t.nodeType) {
      case 9:
      case 11:
        e = (e = t.documentElement) && (e = e.namespaceURI) ? Dm(e) : 0;
        break;
      default:
        if (e = t.tagName, t = t.namespaceURI)
          t = Dm(t), e = Um(t, e);
        else
          switch (e) {
            case "svg":
              e = 1;
              break;
            case "math":
              e = 2;
              break;
            default:
              e = 0;
          }
    }
    Qe(Mt), Se(Mt, e);
  }
  function gl() {
    Qe(Mt), Qe(kl), Qe(Xt);
  }
  function ua(e) {
    var t = e.memoizedState;
    t !== null && (Za._currentValue = t.memoizedState, Se(xn, e)), t = Mt.current;
    var l = Um(t, e.type);
    t !== l && (Se(kl, e), Se(Mt, l));
  }
  function zn(e) {
    kl.current === e && (Qe(Mt), Qe(kl)), xn.current === e && (Qe(xn), Za._currentValue = yt);
  }
  var we, Me;
  function xe(e) {
    if (we === void 0)
      try {
        throw Error();
      } catch (l) {
        var t = l.stack.trim().match(/\n( *(at )?)/);
        we = t && t[1] || "", Me = -1 < l.stack.indexOf(`
    at`) ? " (<anonymous>)" : -1 < l.stack.indexOf("@") ? "@unknown:0:0" : "";
      }
    return `
` + we + e + Me;
  }
  var V = !1;
  function te(e, t) {
    if (!e || V) return "";
    V = !0;
    var l = Error.prepareStackTrace;
    Error.prepareStackTrace = void 0;
    try {
      var n = {
        DetermineComponentFrameRoot: function() {
          try {
            if (t) {
              var k = function() {
                throw Error();
              };
              if (Object.defineProperty(k.prototype, "props", {
                set: function() {
                  throw Error();
                }
              }), typeof Reflect == "object" && Reflect.construct) {
                try {
                  Reflect.construct(k, []);
                } catch (j) {
                  var S = j;
                }
                Reflect.construct(e, [], k);
              } else {
                try {
                  k.call();
                } catch (j) {
                  S = j;
                }
                k = !1;
                try {
                  var x = Object.getOwnPropertyDescriptor(
                    e.prototype,
                    "props"
                  );
                  Object.defineProperty(e.prototype, "props", {
                    configurable: !0,
                    set: function() {
                      throw Error();
                    }
                  }), k = !0, new e();
                } finally {
                  k && (x !== void 0 ? Object.defineProperty(e.prototype, "props", x) : delete e.prototype.props);
                }
              }
            } else {
              try {
                throw Error();
              } catch (j) {
                S = j;
              }
              (k = e()) && typeof k.catch == "function" && k.catch(function() {
              });
            }
          } catch (j) {
            if (j && S && typeof j.stack == "string")
              return [j.stack, S.stack];
          }
          return [null, null];
        }
      };
      n.DetermineComponentFrameRoot.displayName = "DetermineComponentFrameRoot";
      var a = Object.getOwnPropertyDescriptor(
        n.DetermineComponentFrameRoot,
        "name"
      );
      a && a.configurable && Object.defineProperty(
        n.DetermineComponentFrameRoot,
        "name",
        { value: "DetermineComponentFrameRoot" }
      );
      var u = n.DetermineComponentFrameRoot(), o = u[0], d = u[1];
      if (o && d) {
        var p = o.split(`
`), w = d.split(`
`);
        for (a = n = 0; n < p.length && !p[n].includes("DetermineComponentFrameRoot"); )
          n++;
        for (; a < w.length && !w[a].includes(
          "DetermineComponentFrameRoot"
        ); )
          a++;
        if (n === p.length || a === w.length)
          for (n = p.length - 1, a = w.length - 1; 1 <= n && 0 <= a && p[n] !== w[a]; )
            a--;
        for (; 1 <= n && 0 <= a; n--, a--)
          if (p[n] !== w[a]) {
            if (n !== 1 || a !== 1)
              do
                if (n--, a--, 0 > a || p[n] !== w[a]) {
                  var z = `
` + p[n].replace(" at new ", " at ");
                  return e.displayName && z.includes("<anonymous>") && (z = z.replace("<anonymous>", e.displayName)), z;
                }
              while (1 <= n && 0 <= a);
            break;
          }
      }
    } finally {
      V = !1, Error.prepareStackTrace = l;
    }
    return (l = e ? e.displayName || e.name : "") ? xe(l) : "";
  }
  function Pe(e, t) {
    switch (e.tag) {
      case 26:
      case 27:
      case 5:
        return xe(e.type);
      case 16:
        return xe("Lazy");
      case 13:
        return e.child !== t && t !== null ? xe("Suspense Fallback") : xe("Suspense");
      case 19:
        return xe("SuspenseList");
      case 0:
      case 15:
        return te(e.type, !1);
      case 11:
        return te(e.type.render, !1);
      case 1:
        return te(e.type, !0);
      case 31:
        return xe("Activity");
      case 30:
        return xe("ViewTransition");
      default:
        return "";
    }
  }
  function nt(e) {
    try {
      var t = "", l = null;
      do
        t += Pe(e, l), l = e, e = e.return;
      while (e);
      return t;
    } catch (n) {
      return `
Error generating stack: ` + n.message + `
` + n.stack;
    }
  }
  var Zt = Object.prototype.hasOwnProperty, ul = i.unstable_scheduleCallback, Xe = i.unstable_cancelCallback, pl = i.unstable_shouldYield, _t = i.unstable_requestPaint, Le = i.unstable_now, yl = i.unstable_getCurrentPriorityLevel, ot = i.unstable_ImmediatePriority, $l = i.unstable_UserBlockingPriority, Rn = i.unstable_NormalPriority, $s = i.unstable_LowPriority, af = i.unstable_IdlePriority, q0 = i.log, j0 = i.unstable_setDisableYieldValue, Pa = null, Ct = null;
  function Il(e) {
    if (typeof q0 == "function" && j0(e), Ct && typeof Ct.setStrictMode == "function")
      try {
        Ct.setStrictMode(Pa, e);
      } catch {
      }
  }
  var Dt = Math.clz32 ? Math.clz32 : Y0, L0 = Math.log, B0 = Math.LN2;
  function Y0(e) {
    return e >>>= 0, e === 0 ? 32 : 31 - (L0(e) / B0 | 0) | 0;
  }
  var oi = 256, ci = 262144, ri = 4194304;
  function Nn(e) {
    var t = e & 42;
    if (t !== 0) return t;
    switch (e & -e) {
      case 1:
        return 1;
      case 2:
        return 2;
      case 4:
        return 4;
      case 8:
        return 8;
      case 16:
        return 16;
      case 32:
        return 32;
      case 64:
        return 64;
      case 128:
        return 128;
      case 256:
      case 512:
      case 1024:
      case 2048:
      case 4096:
      case 8192:
      case 16384:
      case 32768:
      case 65536:
      case 131072:
        return e & -e;
      case 262144:
      case 524288:
      case 1048576:
      case 2097152:
        return e & 3932160;
      case 4194304:
      case 8388608:
      case 16777216:
      case 33554432:
        return e & 62914560;
      case 67108864:
        return 67108864;
      case 134217728:
        return 134217728;
      case 268435456:
        return 268435456;
      case 536870912:
        return 536870912;
      case 1073741824:
        return 0;
      default:
        return e;
    }
  }
  function fi(e, t, l) {
    var n = e.pendingLanes;
    if (n === 0) return 0;
    var a = 0, u = e.suspendedLanes, o = e.pingedLanes;
    e = e.warmLanes;
    var d = n & 134217727;
    return d !== 0 ? (n = d & ~u, n !== 0 ? a = Nn(n) : (o &= d, o !== 0 ? a = Nn(o) : l || (l = d & ~e, l !== 0 && (a = Nn(l))))) : (d = n & ~u, d !== 0 ? a = Nn(d) : o !== 0 ? a = Nn(o) : l || (l = n & ~e, l !== 0 && (a = Nn(l)))), a === 0 ? 0 : t !== 0 && t !== a && (t & u) === 0 && (u = a & -a, l = t & -t, u >= l || u === 32 && (l & 4194048) !== 0) ? t : a;
  }
  function eu(e, t) {
    return (e.pendingLanes & ~(e.suspendedLanes & ~e.pingedLanes) & t) === 0;
  }
  function uf(e, t) {
    (t & 8) !== 0 && (t |= t & 32);
    var l = e.entangledLanes;
    if (l !== 0)
      for (e = e.entanglements, l &= t; 0 < l; ) {
        var n = 31 - Dt(l), a = 1 << n;
        t |= e[n], l &= ~a;
      }
    return t;
  }
  function G0(e, t) {
    switch (e) {
      case 1:
      case 2:
      case 4:
      case 8:
      case 64:
        return t + 250;
      case 16:
      case 32:
      case 128:
      case 256:
      case 512:
      case 1024:
      case 2048:
      case 4096:
      case 8192:
      case 16384:
      case 32768:
      case 65536:
      case 131072:
      case 262144:
      case 524288:
      case 1048576:
      case 2097152:
        return t + 5e3;
      case 4194304:
      case 8388608:
      case 16777216:
      case 33554432:
        return -1;
      case 67108864:
      case 134217728:
      case 268435456:
      case 536870912:
      case 1073741824:
        return -1;
      default:
        return -1;
    }
  }
  function sf() {
    var e = ri;
    return ri <<= 1, (ri & 62914560) === 0 && (ri = 4194304), e;
  }
  function Is(e) {
    for (var t = [], l = 0; 31 > l; l++) t.push(e);
    return t;
  }
  function tu(e, t) {
    e.pendingLanes |= t, t !== 268435456 && (e.suspendedLanes = 0, e.pingedLanes = 0, e.warmLanes = 0);
  }
  function K0(e, t, l, n, a, u) {
    var o = e.pendingLanes;
    e.pendingLanes = l, e.suspendedLanes = 0, e.pingedLanes = 0, e.warmLanes = 0, e.expiredLanes &= l, e.entangledLanes &= l, e.errorRecoveryDisabledLanes &= l, e.shellSuspendCounter = 0;
    var d = e.entanglements, p = e.expirationTimes, w = e.hiddenUpdates;
    for (l = o & ~l; 0 < l; ) {
      var z = 31 - Dt(l), k = 1 << z;
      d[z] = 0, p[z] = -1;
      var S = w[z];
      if (S !== null)
        for (w[z] = null, z = 0; z < S.length; z++) {
          var x = S[z];
          x !== null && (x.lane &= -536870913);
        }
      l &= ~k;
    }
    n !== 0 && of(e, n, 0), u !== 0 && a === 0 && e.tag !== 0 && (e.suspendedLanes |= u & ~(o & ~t));
  }
  function of(e, t, l) {
    e.pendingLanes |= t, e.suspendedLanes &= ~t;
    var n = 31 - Dt(t);
    e.entangledLanes |= t, e.entanglements[n] = e.entanglements[n] | 1073741824 | l & 261930;
  }
  function cf(e, t) {
    var l = e.entangledLanes |= t;
    for (e = e.entanglements; l; ) {
      var n = 31 - Dt(l), a = 1 << n;
      a & t | e[n] & t && (e[n] |= t), l &= ~a;
    }
  }
  function rf(e, t) {
    var l = t & -t;
    return l = (l & 42) !== 0 ? 1 : Ws(l), (l & (e.suspendedLanes | t)) !== 0 ? 0 : l;
  }
  function Ws(e) {
    switch (e) {
      case 2:
        e = 1;
        break;
      case 8:
        e = 4;
        break;
      case 32:
        e = 16;
        break;
      case 256:
      case 512:
      case 1024:
      case 2048:
      case 4096:
      case 8192:
      case 16384:
      case 32768:
      case 65536:
      case 131072:
      case 262144:
      case 524288:
      case 1048576:
      case 2097152:
      case 4194304:
      case 8388608:
      case 16777216:
      case 33554432:
        e = 128;
        break;
      case 268435456:
        e = 134217728;
        break;
      default:
        e = 0;
    }
    return e;
  }
  function Fs(e) {
    return e &= -e, 2 < e ? 8 < e ? (e & 134217727) !== 0 ? 32 : 268435456 : 8 : 2;
  }
  function ff() {
    var e = ee.p;
    return e !== 0 ? e : (e = window.event, e === void 0 ? 32 : vg(e.type));
  }
  function df(e, t) {
    var l = ee.p;
    try {
      return ee.p = e, t();
    } finally {
      ee.p = l;
    }
  }
  var Ml = Math.random().toString(36).slice(2), ct = "__reactFiber$" + Ml, xt = "__reactProps$" + Ml, ia = "__reactContainer$" + Ml, hf = "__reactEvents$" + Ml, Q0 = "__reactListeners$" + Ml, X0 = "__reactHandles$" + Ml, mf = "__reactResources$" + Ml, lu = "__reactMarker$" + Ml, di = "__reactLoad$" + Ml;
  function hi(e) {
    delete e[ct], delete e[xt], delete e[Q0], delete e[X0];
  }
  function kn(e) {
    var t;
    if (t = e[ct]) return t;
    for (var l = e.parentNode; l; ) {
      if (t = l[ia] || l[ct]) {
        if (l = t.alternate, t.child !== null || l !== null && l.child !== null)
          for (e = Fm(e); e !== null; ) {
            if (l = e[ct]) return l;
            e = Fm(e);
          }
        return t;
      }
      e = l, l = e.parentNode;
    }
    return null;
  }
  function sa(e) {
    if (e = e[ct] || e[ia]) {
      var t = e.tag;
      if (t === 5 || t === 6 || t === 13 || t === 31 || t === 26 || t === 27 || t === 3)
        return e;
    }
    return null;
  }
  function nu(e) {
    var t = e.tag;
    if (t === 5 || t === 26 || t === 27 || t === 6) return e.stateNode;
    throw Error(c(33));
  }
  function oa(e) {
    var t = e[mf];
    return t || (t = e[mf] = { hoistableStyles: /* @__PURE__ */ new Map(), hoistableScripts: /* @__PURE__ */ new Map() }), t;
  }
  function at(e) {
    e[lu] = !0;
  }
  function gf(e) {
    e[di] = void 0;
  }
  var pf = /* @__PURE__ */ new Set(), yf = {};
  function Mn(e, t) {
    ca(e, t), ca(e + "Capture", t);
  }
  function ca(e, t) {
    for (yf[e] = t, e = 0; e < t.length; e++)
      pf.add(t[e]);
  }
  var Z0 = RegExp(
    "^[:A-Z_a-z\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u02FF\\u0370-\\u037D\\u037F-\\u1FFF\\u200C-\\u200D\\u2070-\\u218F\\u2C00-\\u2FEF\\u3001-\\uD7FF\\uF900-\\uFDCF\\uFDF0-\\uFFFD][:A-Z_a-z\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u02FF\\u0370-\\u037D\\u037F-\\u1FFF\\u200C-\\u200D\\u2070-\\u218F\\u2C00-\\u2FEF\\u3001-\\uD7FF\\uF900-\\uFDCF\\uFDF0-\\uFFFD\\-.0-9\\u00B7\\u0300-\\u036F\\u203F-\\u2040]*$"
  ), vf = {}, bf = {};
  function V0(e) {
    return Zt.call(bf, e) ? !0 : Zt.call(vf, e) ? !1 : Z0.test(e) ? bf[e] = !0 : (vf[e] = !0, !1);
  }
  var Ee = !1;
  function Sf() {
    var e = Ee;
    return Ee = !1, e;
  }
  function mi(e, t, l) {
    if (V0(t))
      if (l === null) e.removeAttribute(t);
      else {
        switch (typeof l) {
          case "undefined":
          case "function":
          case "symbol":
            e.removeAttribute(t);
            return;
          case "boolean":
            var n = t.toLowerCase().slice(0, 5);
            if (n !== "data-" && n !== "aria-") {
              e.removeAttribute(t);
              return;
            }
        }
        e.setAttribute(t, l);
      }
  }
  function gi(e, t, l) {
    if (l === null) e.removeAttribute(t);
    else {
      switch (typeof l) {
        case "undefined":
        case "function":
        case "symbol":
        case "boolean":
          e.removeAttribute(t);
          return;
      }
      e.setAttribute(t, l);
    }
  }
  function Cl(e, t, l, n) {
    if (n === null) e.removeAttribute(l);
    else {
      switch (typeof n) {
        case "undefined":
        case "function":
        case "symbol":
        case "boolean":
          e.removeAttribute(l);
          return;
      }
      e.setAttributeNS(t, l, n);
    }
  }
  function Ut(e) {
    switch (typeof e) {
      case "bigint":
      case "boolean":
      case "number":
      case "string":
      case "undefined":
        return e;
      case "object":
        return e;
      default:
        return "";
    }
  }
  function Tf(e) {
    var t = e.type;
    return (e = e.nodeName) && e.toLowerCase() === "input" && (t === "checkbox" || t === "radio");
  }
  function J0(e, t, l) {
    var n = Object.getOwnPropertyDescriptor(
      e.constructor.prototype,
      t
    );
    if (!e.hasOwnProperty(t) && typeof n < "u" && typeof n.get == "function" && typeof n.set == "function") {
      var a = n.get, u = n.set;
      return Object.defineProperty(e, t, {
        configurable: !0,
        get: function() {
          return a.call(this);
        },
        set: function(o) {
          l = "" + o, u.call(this, o);
        }
      }), Object.defineProperty(e, t, {
        enumerable: n.enumerable
      }), {
        getValue: function() {
          return l;
        },
        setValue: function(o) {
          l = "" + o;
        },
        stopTracking: function() {
          e._valueTracker = null, delete e[t];
        }
      };
    }
  }
  function Ps(e) {
    if (!e._valueTracker) {
      var t = Tf(e) ? "checked" : "value";
      e._valueTracker = J0(
        e,
        t,
        "" + e[t]
      );
    }
  }
  function Ef(e) {
    if (!e) return !1;
    var t = e._valueTracker;
    if (!t) return !0;
    var l = t.getValue(), n = "";
    return e && (n = Tf(e) ? e.checked ? "true" : "false" : e.value), e = n, e !== l ? (t.setValue(e), !0) : !1;
  }
  var $0 = /[\n"\\]/g;
  function Vt(e) {
    return e.replace(
      $0,
      function(t) {
        return "\\" + t.charCodeAt(0).toString(16) + " ";
      }
    );
  }
  function eo(e, t, l, n, a, u, o, d) {
    e.name = "", o != null && typeof o != "function" && typeof o != "symbol" && typeof o != "boolean" ? e.type = o : e.removeAttribute("type"), t != null ? o === "number" ? (t === 0 && e.value === "" || e.value != t) && (e.value = "" + Ut(t)) : e.value !== "" + Ut(t) && (e.value = "" + Ut(t)) : o !== "submit" && o !== "reset" || e.removeAttribute("value"), t != null ? o === "number" && e.value == t ? to(e, Ut(e.value)) : to(e, Ut(t)) : l != null ? to(e, Ut(l)) : n != null && e.removeAttribute("value"), a == null && u != null && (e.defaultChecked = !!u), a != null && (e.checked = a && typeof a != "function" && typeof a != "symbol"), d != null && typeof d != "function" && typeof d != "symbol" && typeof d != "boolean" ? e.name = "" + Ut(d) : e.removeAttribute("name");
  }
  function wf(e, t, l, n, a, u, o, d) {
    if (u != null && typeof u != "function" && typeof u != "symbol" && typeof u != "boolean" && (e.type = u), t != null || l != null) {
      if (!(u !== "submit" && u !== "reset" || t != null)) {
        Ps(e);
        return;
      }
      l = l != null ? "" + Ut(l) : "", t = t != null ? "" + Ut(t) : l, d || t === e.value || (e.value = t), e.defaultValue = t;
    }
    n = n ?? a, n = typeof n != "function" && typeof n != "symbol" && !!n, e.checked = d ? e.checked : !!n, e.defaultChecked = !!n, o != null && typeof o != "function" && typeof o != "symbol" && typeof o != "boolean" && (e.name = o), Ps(e);
  }
  function to(e, t) {
    e.defaultValue !== "" + t && (e.defaultValue = "" + t);
  }
  function ra(e, t, l, n) {
    if (e = e.options, t) {
      t = {};
      for (var a = 0; a < l.length; a++)
        t["$" + l[a]] = !0;
      for (l = 0; l < e.length; l++)
        a = t.hasOwnProperty("$" + e[l].value), e[l].selected !== a && (e[l].selected = a), a && n && (e[l].defaultSelected = !0);
    } else {
      for (l = "" + Ut(l), t = null, a = 0; a < e.length; a++) {
        if (e[a].value === l) {
          e[a].selected = !0, n && (e[a].defaultSelected = !0);
          return;
        }
        t !== null || e[a].disabled || (t = e[a]);
      }
      t !== null && (t.selected = !0);
    }
  }
  function Of(e, t, l) {
    if (t != null && (t = "" + Ut(t), t !== e.value && (e.value = t), l == null)) {
      e.defaultValue !== t && (e.defaultValue = t);
      return;
    }
    e.defaultValue = l != null ? "" + Ut(l) : "";
  }
  function _f(e, t, l, n) {
    if (t == null) {
      if (n != null) {
        if (l != null) throw Error(c(92));
        if (ve(n)) {
          if (1 < n.length) throw Error(c(93));
          n = n[0];
        }
        l = n;
      }
      l == null && (l = ""), t = l;
    }
    l = Ut(t), e.defaultValue = l, n = e.textContent, n === l && n !== "" && n !== null && (e.value = n), Ps(e);
  }
  function fa(e, t) {
    if (t) {
      var l = e.firstChild;
      if (l && l === e.lastChild && l.nodeType === 3) {
        l.nodeValue = t;
        return;
      }
    }
    e.textContent = t;
  }
  var I0 = new Set(
    "animationIterationCount aspectRatio borderImageOutset borderImageSlice borderImageWidth boxFlex boxFlexGroup boxOrdinalGroup columnCount columns flex flexGrow flexPositive flexShrink flexNegative flexOrder gridArea gridRow gridRowEnd gridRowSpan gridRowStart gridColumn gridColumnEnd gridColumnSpan gridColumnStart fontWeight lineClamp lineHeight opacity order orphans scale tabSize widows zIndex zoom fillOpacity floodOpacity stopOpacity strokeDasharray strokeDashoffset strokeMiterlimit strokeOpacity strokeWidth MozAnimationIterationCount MozBoxFlex MozBoxFlexGroup MozLineClamp msAnimationIterationCount msFlex msZoom msFlexGrow msFlexNegative msFlexOrder msFlexPositive msFlexShrink msGridColumn msGridColumnSpan msGridRow msGridRowSpan WebkitAnimationIterationCount WebkitBoxFlex WebKitBoxFlexGroup WebkitBoxOrdinalGroup WebkitColumnCount WebkitColumns WebkitFlex WebkitFlexGrow WebkitFlexPositive WebkitFlexShrink WebkitLineClamp".split(
      " "
    )
  );
  function xf(e, t, l) {
    var n = t.indexOf("--") === 0;
    l == null || typeof l == "boolean" || l === "" ? n ? e.setProperty(t, "") : t === "float" ? e.cssFloat = "" : e[t] = "" : n ? e.setProperty(t, l) : typeof l != "number" || l === 0 || I0.has(t) ? t === "float" ? e.cssFloat = l : e[t] = ("" + l).trim() : e[t] = l + "px";
  }
  function Af(e, t, l) {
    if (t != null && typeof t != "object")
      throw Error(c(62));
    if (e = e.style, l != null) {
      for (var n in l)
        !l.hasOwnProperty(n) || t != null && t.hasOwnProperty(n) || (n.indexOf("--") === 0 ? e.setProperty(n, "") : n === "float" ? e.cssFloat = "" : e[n] = "", Ee = !0);
      for (var a in t)
        n = t[a], t.hasOwnProperty(a) && l[a] !== n && (xf(e, a, n), Ee = !0);
    } else
      for (var u in t)
        t.hasOwnProperty(u) && xf(e, u, t[u]);
  }
  function lo(e) {
    if (e.indexOf("-") === -1) return !1;
    switch (e) {
      case "annotation-xml":
      case "color-profile":
      case "font-face":
      case "font-face-src":
      case "font-face-uri":
      case "font-face-format":
      case "font-face-name":
      case "missing-glyph":
        return !1;
      default:
        return !0;
    }
  }
  var W0 = /* @__PURE__ */ new Map([
    ["acceptCharset", "accept-charset"],
    ["htmlFor", "for"],
    ["httpEquiv", "http-equiv"],
    ["crossOrigin", "crossorigin"],
    ["accentHeight", "accent-height"],
    ["alignmentBaseline", "alignment-baseline"],
    ["arabicForm", "arabic-form"],
    ["baselineShift", "baseline-shift"],
    ["capHeight", "cap-height"],
    ["clipPath", "clip-path"],
    ["clipRule", "clip-rule"],
    ["colorInterpolation", "color-interpolation"],
    ["colorInterpolationFilters", "color-interpolation-filters"],
    ["colorProfile", "color-profile"],
    ["colorRendering", "color-rendering"],
    ["dominantBaseline", "dominant-baseline"],
    ["enableBackground", "enable-background"],
    ["fillOpacity", "fill-opacity"],
    ["fillRule", "fill-rule"],
    ["floodColor", "flood-color"],
    ["floodOpacity", "flood-opacity"],
    ["fontFamily", "font-family"],
    ["fontSize", "font-size"],
    ["fontSizeAdjust", "font-size-adjust"],
    ["fontStretch", "font-stretch"],
    ["fontStyle", "font-style"],
    ["fontVariant", "font-variant"],
    ["fontWeight", "font-weight"],
    ["glyphName", "glyph-name"],
    ["glyphOrientationHorizontal", "glyph-orientation-horizontal"],
    ["glyphOrientationVertical", "glyph-orientation-vertical"],
    ["horizAdvX", "horiz-adv-x"],
    ["horizOriginX", "horiz-origin-x"],
    ["imageRendering", "image-rendering"],
    ["letterSpacing", "letter-spacing"],
    ["lightingColor", "lighting-color"],
    ["markerEnd", "marker-end"],
    ["markerMid", "marker-mid"],
    ["markerStart", "marker-start"],
    ["maskType", "mask-type"],
    ["overlinePosition", "overline-position"],
    ["overlineThickness", "overline-thickness"],
    ["paintOrder", "paint-order"],
    ["panose-1", "panose-1"],
    ["pointerEvents", "pointer-events"],
    ["renderingIntent", "rendering-intent"],
    ["shapeRendering", "shape-rendering"],
    ["stopColor", "stop-color"],
    ["stopOpacity", "stop-opacity"],
    ["strikethroughPosition", "strikethrough-position"],
    ["strikethroughThickness", "strikethrough-thickness"],
    ["strokeDasharray", "stroke-dasharray"],
    ["strokeDashoffset", "stroke-dashoffset"],
    ["strokeLinecap", "stroke-linecap"],
    ["strokeLinejoin", "stroke-linejoin"],
    ["strokeMiterlimit", "stroke-miterlimit"],
    ["strokeOpacity", "stroke-opacity"],
    ["strokeWidth", "stroke-width"],
    ["textAnchor", "text-anchor"],
    ["textDecoration", "text-decoration"],
    ["textRendering", "text-rendering"],
    ["transformOrigin", "transform-origin"],
    ["underlinePosition", "underline-position"],
    ["underlineThickness", "underline-thickness"],
    ["unicodeBidi", "unicode-bidi"],
    ["unicodeRange", "unicode-range"],
    ["unitsPerEm", "units-per-em"],
    ["vAlphabetic", "v-alphabetic"],
    ["vHanging", "v-hanging"],
    ["vIdeographic", "v-ideographic"],
    ["vMathematical", "v-mathematical"],
    ["vectorEffect", "vector-effect"],
    ["vertAdvY", "vert-adv-y"],
    ["vertOriginX", "vert-origin-x"],
    ["vertOriginY", "vert-origin-y"],
    ["wordSpacing", "word-spacing"],
    ["writingMode", "writing-mode"],
    ["xmlnsXlink", "xmlns:xlink"],
    ["xHeight", "x-height"]
  ]), F0 = /^[\u0000-\u001F ]*j[\r\n\t]*a[\r\n\t]*v[\r\n\t]*a[\r\n\t]*s[\r\n\t]*c[\r\n\t]*r[\r\n\t]*i[\r\n\t]*p[\r\n\t]*t[\r\n\t]*:/i;
  function pi(e) {
    return F0.test("" + e) ? "javascript:throw new Error('React has blocked a javascript: URL as a security precaution.')" : e;
  }
  function vl() {
  }
  var no = null;
  function ao(e) {
    return e = e.target || e.srcElement || window, e.correspondingUseElement && (e = e.correspondingUseElement), e.nodeType === 3 ? e.parentNode : e;
  }
  var da = null, ha = null;
  function zf(e) {
    var t = sa(e);
    if (t && (e = t.stateNode)) {
      var l = e[xt] || null;
      e: switch (e = t.stateNode, t.type) {
        case "input":
          if (eo(
            e,
            l.value,
            l.defaultValue,
            l.defaultValue,
            l.checked,
            l.defaultChecked,
            l.type,
            l.name
          ), t = l.name, l.type === "radio" && t != null) {
            for (l = e; l.parentNode; ) l = l.parentNode;
            for (l = l.querySelectorAll(
              'input[name="' + Vt(
                "" + t
              ) + '"][type="radio"]'
            ), t = 0; t < l.length; t++) {
              var n = l[t];
              if (n !== e && n.form === e.form) {
                var a = n[xt] || null;
                if (!a) throw Error(c(90));
                eo(
                  n,
                  a.value,
                  a.defaultValue,
                  a.defaultValue,
                  a.checked,
                  a.defaultChecked,
                  a.type,
                  a.name
                );
              }
            }
            for (t = 0; t < l.length; t++)
              n = l[t], n.form === e.form && Ef(n);
          }
          break e;
        case "textarea":
          Of(e, l.value, l.defaultValue);
          break e;
        case "select":
          t = l.value, t != null && ra(e, !!l.multiple, t, !1);
      }
    }
  }
  var uo = !1;
  function Rf(e, t, l) {
    if (uo) return e(t, l);
    uo = !0;
    try {
      var n = e(t);
      return n;
    } finally {
      if (uo = !1, (da !== null || ha !== null) && (ps(), da && (t = da, e = ha, ha = da = null, zf(t), e)))
        for (t = 0; t < e.length; t++) zf(e[t]);
    }
  }
  function au(e, t) {
    var l = e.stateNode;
    if (l === null) return null;
    var n = l[xt] || null;
    if (n === null) return null;
    l = n[t];
    e: switch (t) {
      case "onClick":
      case "onClickCapture":
      case "onDoubleClick":
      case "onDoubleClickCapture":
      case "onMouseDown":
      case "onMouseDownCapture":
      case "onMouseMove":
      case "onMouseMoveCapture":
      case "onMouseUp":
      case "onMouseUpCapture":
      case "onMouseEnter":
        (n = !n.disabled) || (e = e.type, n = !(e === "button" || e === "input" || e === "select" || e === "textarea")), e = !n;
        break e;
      default:
        e = !1;
    }
    if (e) return null;
    if (l && typeof l != "function")
      throw Error(
        c(231, t, typeof l)
      );
    return l;
  }
  var Dl = !(typeof window > "u" || typeof window.document > "u" || typeof window.document.createElement > "u"), io = !1;
  if (Dl)
    try {
      var uu = {};
      Object.defineProperty(uu, "passive", {
        get: function() {
          io = !0;
        }
      }), window.addEventListener("test", uu, uu), window.removeEventListener("test", uu, uu);
    } catch {
      io = !1;
    }
  var Wl = null, so = null, yi = null;
  function Nf() {
    if (yi) return yi;
    var e, t = so, l = t.length, n, a = "value" in Wl ? Wl.value : Wl.textContent, u = a.length;
    for (e = 0; e < l && t[e] === a[e]; e++) ;
    var o = l - e;
    for (n = 1; n <= o && t[l - n] === a[u - n]; n++) ;
    return yi = a.slice(e, 1 < n ? 1 - n : void 0);
  }
  function vi(e) {
    var t = e.keyCode;
    return "charCode" in e ? (e = e.charCode, e === 0 && t === 13 && (e = 13)) : e = t, e === 10 && (e = 13), 32 <= e || e === 13 ? e : 0;
  }
  function bi() {
    return !0;
  }
  function kf() {
    return !1;
  }
  function bt(e) {
    function t(l, n, a, u, o) {
      this._reactName = l, this._targetInst = a, this.type = n, this.nativeEvent = u, this.target = o, this.currentTarget = null;
      for (var d in e)
        e.hasOwnProperty(d) && (l = e[d], this[d] = l ? l(u) : u[d]);
      return this.isDefaultPrevented = (u.defaultPrevented != null ? u.defaultPrevented : u.returnValue === !1) ? bi : kf, this.isPropagationStopped = kf, this;
    }
    return P(t.prototype, {
      preventDefault: function() {
        this.defaultPrevented = !0;
        var l = this.nativeEvent;
        l && (l.preventDefault ? l.preventDefault() : typeof l.returnValue != "unknown" && (l.returnValue = !1), this.isDefaultPrevented = bi);
      },
      stopPropagation: function() {
        var l = this.nativeEvent;
        l && (l.stopPropagation ? l.stopPropagation() : typeof l.cancelBubble != "unknown" && (l.cancelBubble = !0), this.isPropagationStopped = bi);
      },
      persist: function() {
      },
      isPersistent: bi
    }), t;
  }
  var Fl = {
    eventPhase: 0,
    bubbles: 0,
    cancelable: 0,
    timeStamp: function(e) {
      return e.timeStamp || Date.now();
    },
    defaultPrevented: 0,
    isTrusted: 0
  }, Si = bt(Fl), iu = P({}, Fl, { view: 0, detail: 0 }), P0 = bt(iu), oo, co, su, Ti = P({}, iu, {
    screenX: 0,
    screenY: 0,
    clientX: 0,
    clientY: 0,
    pageX: 0,
    pageY: 0,
    ctrlKey: 0,
    shiftKey: 0,
    altKey: 0,
    metaKey: 0,
    getModifierState: fo,
    button: 0,
    buttons: 0,
    relatedTarget: function(e) {
      return e.relatedTarget === void 0 ? e.fromElement === e.srcElement ? e.toElement : e.fromElement : e.relatedTarget;
    },
    movementX: function(e) {
      return "movementX" in e ? e.movementX : (e !== su && (su && e.type === "mousemove" ? (oo = e.screenX - su.screenX, co = e.screenY - su.screenY) : co = oo = 0, su = e), oo);
    },
    movementY: function(e) {
      return "movementY" in e ? e.movementY : co;
    }
  }), Mf = bt(Ti), ep = P({}, Ti, { dataTransfer: 0 }), tp = bt(ep), lp = P({}, iu, { relatedTarget: 0 }), ro = bt(lp), np = P({}, Fl, {
    animationName: 0,
    elapsedTime: 0,
    pseudoElement: 0
  }), ap = bt(np), up = P({}, Fl, {
    clipboardData: function(e) {
      return "clipboardData" in e ? e.clipboardData : window.clipboardData;
    }
  }), ip = bt(up), sp = P({}, Fl, { data: 0 }), Cf = bt(sp), op = {
    Esc: "Escape",
    Spacebar: " ",
    Left: "ArrowLeft",
    Up: "ArrowUp",
    Right: "ArrowRight",
    Down: "ArrowDown",
    Del: "Delete",
    Win: "OS",
    Menu: "ContextMenu",
    Apps: "ContextMenu",
    Scroll: "ScrollLock",
    MozPrintableKey: "Unidentified"
  }, cp = {
    8: "Backspace",
    9: "Tab",
    12: "Clear",
    13: "Enter",
    16: "Shift",
    17: "Control",
    18: "Alt",
    19: "Pause",
    20: "CapsLock",
    27: "Escape",
    32: " ",
    33: "PageUp",
    34: "PageDown",
    35: "End",
    36: "Home",
    37: "ArrowLeft",
    38: "ArrowUp",
    39: "ArrowRight",
    40: "ArrowDown",
    45: "Insert",
    46: "Delete",
    112: "F1",
    113: "F2",
    114: "F3",
    115: "F4",
    116: "F5",
    117: "F6",
    118: "F7",
    119: "F8",
    120: "F9",
    121: "F10",
    122: "F11",
    123: "F12",
    144: "NumLock",
    145: "ScrollLock",
    224: "Meta"
  }, rp = {
    Alt: "altKey",
    Control: "ctrlKey",
    Meta: "metaKey",
    Shift: "shiftKey"
  };
  function fp(e) {
    var t = this.nativeEvent;
    return t.getModifierState ? t.getModifierState(e) : (e = rp[e]) ? !!t[e] : !1;
  }
  function fo() {
    return fp;
  }
  var dp = P({}, iu, {
    key: function(e) {
      if (e.key) {
        var t = op[e.key] || e.key;
        if (t !== "Unidentified") return t;
      }
      return e.type === "keypress" ? (e = vi(e), e === 13 ? "Enter" : String.fromCharCode(e)) : e.type === "keydown" || e.type === "keyup" ? cp[e.keyCode] || "Unidentified" : "";
    },
    code: 0,
    location: 0,
    ctrlKey: 0,
    shiftKey: 0,
    altKey: 0,
    metaKey: 0,
    repeat: 0,
    locale: 0,
    getModifierState: fo,
    charCode: function(e) {
      return e.type === "keypress" ? vi(e) : 0;
    },
    keyCode: function(e) {
      return e.type === "keydown" || e.type === "keyup" ? e.keyCode : 0;
    },
    which: function(e) {
      return e.type === "keypress" ? vi(e) : e.type === "keydown" || e.type === "keyup" ? e.keyCode : 0;
    }
  }), hp = bt(dp), mp = P({}, Ti, {
    pointerId: 0,
    width: 0,
    height: 0,
    pressure: 0,
    tangentialPressure: 0,
    tiltX: 0,
    tiltY: 0,
    twist: 0,
    pointerType: 0,
    isPrimary: 0
  }), Df = bt(mp), gp = P({}, Fl, { submitter: 0 }), pp = bt(gp), yp = P({}, iu, {
    touches: 0,
    targetTouches: 0,
    changedTouches: 0,
    altKey: 0,
    metaKey: 0,
    ctrlKey: 0,
    shiftKey: 0,
    getModifierState: fo
  }), vp = bt(yp), bp = P({}, Fl, {
    propertyName: 0,
    elapsedTime: 0,
    pseudoElement: 0
  }), Sp = bt(bp), Tp = P({}, Ti, {
    deltaX: function(e) {
      return "deltaX" in e ? e.deltaX : "wheelDeltaX" in e ? -e.wheelDeltaX : 0;
    },
    deltaY: function(e) {
      return "deltaY" in e ? e.deltaY : "wheelDeltaY" in e ? -e.wheelDeltaY : "wheelDelta" in e ? -e.wheelDelta : 0;
    },
    deltaZ: 0,
    deltaMode: 0
  }), Ep = bt(Tp), wp = P({}, Fl, {
    newState: 0,
    oldState: 0,
    source: 0
  }), Op = bt(wp), _p = [9, 13, 27, 32], ho = Dl && "CompositionEvent" in window, ou = null;
  Dl && "documentMode" in document && (ou = document.documentMode);
  var xp = Dl && "TextEvent" in window && !ou, Uf = Dl && (!ho || ou && 8 < ou && 11 >= ou), Hf = " ", qf = !1;
  function jf(e, t) {
    switch (e) {
      case "keyup":
        return _p.indexOf(t.keyCode) !== -1;
      case "keydown":
        return t.keyCode !== 229;
      case "keypress":
      case "mousedown":
      case "focusout":
        return !0;
      default:
        return !1;
    }
  }
  function Lf(e) {
    return e = e.detail, typeof e == "object" && "data" in e ? e.data : null;
  }
  var ma = !1;
  function Ap(e, t) {
    switch (e) {
      case "compositionend":
        return Lf(t);
      case "keypress":
        return t.which !== 32 ? null : (qf = !0, Hf);
      case "textInput":
        return e = t.data, e === Hf && qf ? null : e;
      default:
        return null;
    }
  }
  function zp(e, t) {
    if (ma)
      return e === "compositionend" || !ho && jf(e, t) ? (e = Nf(), yi = so = Wl = null, ma = !1, e) : null;
    switch (e) {
      case "paste":
        return null;
      case "keypress":
        if (!(t.ctrlKey || t.altKey || t.metaKey) || t.ctrlKey && t.altKey) {
          if (t.char && 1 < t.char.length)
            return t.char;
          if (t.which) return String.fromCharCode(t.which);
        }
        return null;
      case "compositionend":
        return Uf && t.locale !== "ko" ? null : t.data;
      default:
        return null;
    }
  }
  var Rp = {
    color: !0,
    date: !0,
    datetime: !0,
    "datetime-local": !0,
    email: !0,
    month: !0,
    number: !0,
    password: !0,
    range: !0,
    search: !0,
    tel: !0,
    text: !0,
    time: !0,
    url: !0,
    week: !0
  };
  function Bf(e) {
    var t = e && e.nodeName && e.nodeName.toLowerCase();
    return t === "input" ? !!Rp[e.type] : t === "textarea";
  }
  function Yf(e, t, l, n) {
    da ? ha ? ha.push(n) : ha = [n] : da = n, t = Es(t, "onChange"), 0 < t.length && (l = new Si(
      "onChange",
      "change",
      null,
      l,
      n
    ), e.push({ event: l, listeners: t }));
  }
  var cu = null, ru = null;
  function Np(e) {
    zm(e, 0);
  }
  function Ei(e) {
    var t = nu(e);
    if (Ef(t)) return e;
  }
  function Gf(e, t) {
    if (e === "change") return t;
  }
  var Kf = !1;
  if (Dl) {
    var mo;
    if (Dl) {
      var go = "oninput" in document;
      if (!go) {
        var Qf = document.createElement("div");
        Qf.setAttribute("oninput", "return;"), go = typeof Qf.oninput == "function";
      }
      mo = go;
    } else mo = !1;
    Kf = mo && (!document.documentMode || 9 < document.documentMode);
  }
  function Xf() {
    cu && (cu.detachEvent("onpropertychange", Zf), ru = cu = null);
  }
  function Zf(e) {
    if (e.propertyName === "value" && Ei(ru)) {
      var t = [];
      Yf(
        t,
        ru,
        e,
        ao(e)
      ), Rf(Np, t);
    }
  }
  function kp(e, t, l) {
    e === "focusin" ? (Xf(), cu = t, ru = l, cu.attachEvent("onpropertychange", Zf)) : e === "focusout" && Xf();
  }
  function Mp(e) {
    if (e === "selectionchange" || e === "keyup" || e === "keydown")
      return Ei(ru);
  }
  function Cp(e, t) {
    if (e === "click") return Ei(t);
  }
  function Dp(e, t) {
    if (e === "input" || e === "change")
      return Ei(t);
  }
  function Up(e, t) {
    return e === t && (e !== 0 || 1 / e === 1 / t) || e !== e && t !== t;
  }
  var Ht = typeof Object.is == "function" ? Object.is : Up;
  function fu(e, t) {
    if (Ht(e, t)) return !0;
    if (typeof e != "object" || e === null || typeof t != "object" || t === null)
      return !1;
    var l = Object.keys(e), n = Object.keys(t);
    if (l.length !== n.length) return !1;
    for (n = 0; n < l.length; n++) {
      var a = l[n];
      if (!Zt.call(t, a) || !Ht(e[a], t[a]))
        return !1;
    }
    return !0;
  }
  function po(e) {
    if (e = e || (typeof document < "u" ? document : void 0), typeof e > "u") return null;
    try {
      return e.activeElement || e.body;
    } catch {
      return e.body;
    }
  }
  function Vf(e) {
    for (; e && e.firstChild; ) e = e.firstChild;
    return e;
  }
  function Jf(e, t) {
    var l = Vf(e);
    e = 0;
    for (var n; l; ) {
      if (l.nodeType === 3) {
        if (n = e + l.textContent.length, e <= t && n >= t)
          return { node: l, offset: t - e };
        e = n;
      }
      e: {
        for (; l; ) {
          if (l.nextSibling) {
            l = l.nextSibling;
            break e;
          }
          l = l.parentNode;
        }
        l = void 0;
      }
      l = Vf(l);
    }
  }
  function $f(e, t) {
    return e && t ? e === t ? !0 : e && e.nodeType === 3 ? !1 : t && t.nodeType === 3 ? $f(e, t.parentNode) : "contains" in e ? e.contains(t) : e.compareDocumentPosition ? !!(e.compareDocumentPosition(t) & 16) : !1 : !1;
  }
  function If(e) {
    e = e != null && e.ownerDocument != null && e.ownerDocument.defaultView != null ? e.ownerDocument.defaultView : window;
    for (var t = po(e.document); t instanceof e.HTMLIFrameElement; ) {
      try {
        var l = typeof t.contentWindow.location.href == "string";
      } catch {
        l = !1;
      }
      if (l) e = t.contentWindow;
      else break;
      t = po(e.document);
    }
    return t;
  }
  function yo(e) {
    var t = e && e.nodeName && e.nodeName.toLowerCase();
    return t && (t === "input" && (e.type === "text" || e.type === "search" || e.type === "tel" || e.type === "url" || e.type === "password") || t === "textarea" || e.contentEditable === "true");
  }
  var Hp = Dl && "documentMode" in document && 11 >= document.documentMode, ga = null, vo = null, du = null, bo = !1;
  function Wf(e, t, l) {
    var n = l.window === l ? l.document : l.nodeType === 9 ? l : l.ownerDocument;
    bo || ga == null || ga !== po(n) || (n = ga, "selectionStart" in n && yo(n) ? n = { start: n.selectionStart, end: n.selectionEnd } : (n = (n.ownerDocument && n.ownerDocument.defaultView || window).getSelection(), n = {
      anchorNode: n.anchorNode,
      anchorOffset: n.anchorOffset,
      focusNode: n.focusNode,
      focusOffset: n.focusOffset
    }), du && fu(du, n) || (du = n, n = Es(vo, "onSelect"), 0 < n.length && (t = new Si(
      "onSelect",
      "select",
      null,
      t,
      l
    ), e.push({ event: t, listeners: n }), t.target = ga)));
  }
  function Cn(e, t) {
    var l = {};
    return l[e.toLowerCase()] = t.toLowerCase(), l["Webkit" + e] = "webkit" + t, l["Moz" + e] = "moz" + t, l;
  }
  var pa = {
    animationend: Cn("Animation", "AnimationEnd"),
    animationiteration: Cn("Animation", "AnimationIteration"),
    animationstart: Cn("Animation", "AnimationStart"),
    transitionrun: Cn("Transition", "TransitionRun"),
    transitionstart: Cn("Transition", "TransitionStart"),
    transitioncancel: Cn("Transition", "TransitionCancel"),
    transitionend: Cn("Transition", "TransitionEnd")
  }, So = {}, Ff = {};
  Dl && (Ff = document.createElement("div").style, "AnimationEvent" in window || (delete pa.animationend.animation, delete pa.animationiteration.animation, delete pa.animationstart.animation), "TransitionEvent" in window || delete pa.transitionend.transition);
  function Dn(e) {
    if (So[e]) return So[e];
    if (!pa[e]) return e;
    var t = pa[e], l;
    for (l in t)
      if (t.hasOwnProperty(l) && l in Ff)
        return So[e] = t[l];
    return e;
  }
  var Pf = Dn("animationend"), ed = Dn("animationiteration"), td = Dn("animationstart"), qp = Dn("transitionrun"), jp = Dn("transitionstart"), Lp = Dn("transitioncancel"), ld = Dn("transitionend"), nd = /* @__PURE__ */ new Map(), To = "abort auxClick beforeToggle cancel canPlay canPlayThrough click close contextMenu copy cut drag dragEnd dragEnter dragExit dragLeave dragOver dragStart drop durationChange emptied encrypted ended error fullscreenChange fullscreenError gotPointerCapture input invalid keyDown keyPress keyUp load loadedData loadedMetadata loadStart lostPointerCapture mouseDown mouseMove mouseOut mouseOver mouseUp paste pause play playing pointerCancel pointerDown pointerMove pointerOut pointerOver pointerUp progress rateChange reset resize seeked seeking stalled submit suspend timeUpdate touchCancel touchEnd touchStart volumeChange scroll toggle touchMove waiting wheel".split(
    " "
  );
  To.push("scrollEnd");
  function il(e, t) {
    nd.set(e, t), Mn(t, [e]);
  }
  var Bp = 0;
  function Ul(e, t) {
    if (e.name != null && e.name !== "auto") return e.name;
    if (t.autoName !== null) return t.autoName;
    e = rl.identifierPrefix;
    var l = Bp++;
    return e = "_" + e + "t_" + l.toString(32) + "_", t.autoName = e;
  }
  function ad(e) {
    if (e == null || typeof e == "string")
      return e;
    var t = null, l = Ha;
    if (l !== null)
      for (var n = 0; n < l.length; n++) {
        var a = e[l[n]];
        if (a != null) {
          if (a === "none") return "none";
          t = t == null ? a : t + (" " + a);
        }
      }
    return t ?? e.default;
  }
  function Hl(e, t) {
    return e = ad(e), t = ad(t), t == null ? e === "auto" ? null : e : t === "auto" ? null : t;
  }
  var wi = typeof reportError == "function" ? reportError : function(e) {
    if (typeof window == "object" && typeof window.ErrorEvent == "function") {
      var t = new window.ErrorEvent("error", {
        bubbles: !0,
        cancelable: !0,
        message: typeof e == "object" && e !== null && typeof e.message == "string" ? String(e.message) : String(e),
        error: e
      });
      if (!window.dispatchEvent(t)) return;
    } else if (typeof process == "object" && typeof process.emit == "function") {
      process.emit("uncaughtException", e);
      return;
    }
    console.error(e);
  }, Jt = [], ya = 0, Eo = 0;
  function Oi() {
    for (var e = ya, t = Eo = ya = 0; t < e; ) {
      var l = Jt[t];
      Jt[t++] = null;
      var n = Jt[t];
      Jt[t++] = null;
      var a = Jt[t];
      Jt[t++] = null;
      var u = Jt[t];
      if (Jt[t++] = null, n !== null && a !== null) {
        var o = n.pending;
        o === null ? a.next = a : (a.next = o.next, o.next = a), n.pending = a;
      }
      u !== 0 && ud(l, a, u);
    }
  }
  function _i(e, t, l, n) {
    Jt[ya++] = e, Jt[ya++] = t, Jt[ya++] = l, Jt[ya++] = n, Eo |= n, e.lanes |= n, e = e.alternate, e !== null && (e.lanes |= n);
  }
  function wo(e, t, l, n) {
    return _i(e, t, l, n), xi(e);
  }
  function Un(e, t) {
    return _i(e, null, null, t), xi(e);
  }
  function ud(e, t, l) {
    e.lanes |= l;
    var n = e.alternate;
    n !== null && (n.lanes |= l);
    for (var a = !1, u = e.return; u !== null; )
      u.childLanes |= l, n = u.alternate, n !== null && (n.childLanes |= l), u.tag === 22 && (e = u.stateNode, e === null || e._visibility & 1 || (a = !0)), e = u, u = u.return;
    return e.tag === 3 ? (u = e.stateNode, a && t !== null && (a = 31 - Dt(l), e = u.hiddenUpdates, n = e[a], n === null ? e[a] = [t] : n.push(t), t.lane = l | 536870912), u) : null;
  }
  function xi(e) {
    if (50 < Du)
      throw Du = 0, gs = null, Error(c(185));
    for (var t = e.return; t !== null; )
      e = t, t = e.return;
    return e.tag === 3 ? e.stateNode : null;
  }
  var va = {};
  function Yp(e, t, l, n) {
    this.tag = e, this.key = l, this.sibling = this.child = this.return = this.stateNode = this.type = this.elementType = null, this.index = 0, this.refCleanup = this.ref = null, this.pendingProps = t, this.dependencies = this.memoizedState = this.updateQueue = this.memoizedProps = null, this.mode = n, this.subtreeFlags = this.flags = 0, this.deletions = null, this.childLanes = this.lanes = 0, this.alternate = null;
  }
  function At(e, t, l, n) {
    return new Yp(e, t, l, n);
  }
  function Oo(e) {
    return e = e.prototype, !(!e || !e.isReactComponent);
  }
  function ql(e, t) {
    var l = e.alternate;
    return l === null ? (l = At(
      e.tag,
      t,
      e.key,
      e.mode
    ), l.elementType = e.elementType, l.type = e.type, l.stateNode = e.stateNode, l.alternate = e, e.alternate = l) : (l.pendingProps = t, l.type = e.type, l.flags = 0, l.subtreeFlags = 0, l.deletions = null), l.flags = e.flags & 1206910976, l.childLanes = e.childLanes, l.lanes = e.lanes, l.child = e.child, l.memoizedProps = e.memoizedProps, l.memoizedState = e.memoizedState, l.updateQueue = e.updateQueue, t = e.dependencies, l.dependencies = t === null ? null : { lanes: t.lanes, firstContext: t.firstContext }, l.sibling = e.sibling, l.index = e.index, l.ref = e.ref, l.refCleanup = e.refCleanup, l;
  }
  function id(e, t) {
    e.flags &= 1206910978;
    var l = e.alternate;
    return l === null ? (e.childLanes = 0, e.lanes = t, e.child = null, e.subtreeFlags = 0, e.memoizedProps = null, e.memoizedState = null, e.updateQueue = null, e.dependencies = null, e.stateNode = null) : (e.childLanes = l.childLanes, e.lanes = l.lanes, e.child = l.child, e.subtreeFlags = 0, e.deletions = null, e.memoizedProps = l.memoizedProps, e.memoizedState = l.memoizedState, e.updateQueue = l.updateQueue, e.type = l.type, t = l.dependencies, e.dependencies = t === null ? null : {
      lanes: t.lanes,
      firstContext: t.firstContext
    }), e;
  }
  function Ai(e, t, l, n, a, u) {
    var o = 0;
    if (n = e, typeof n == "function") Oo(n) && (o = 1);
    else if (typeof n == "string")
      o = gv(
        e,
        l,
        Mt.current
      ) ? 26 : e === "html" || e === "head" || e === "body" ? 27 : 5;
    else
      e: switch (n) {
        case wt:
          return e = At(31, l, t, a), e.elementType = wt, e.lanes = u, e;
        case lt:
          return Hn(l.children, a, u, t);
        case Ve:
          o = 8, a |= 24;
          break;
        case ll:
          return e = At(12, l, t, a | 2), e.elementType = ll, e.lanes = u, e;
        case I:
          return e = At(13, l, t, a), e.elementType = I, e.lanes = u, e;
        case W:
          return e = At(19, l, t, a), e.elementType = W, e.lanes = u, e;
        case Qt:
        case b:
          return e = a | 32, e = At(30, l, t, e), e.elementType = b, e.lanes = u, e.stateNode = {
            autoName: null,
            paired: null,
            clones: null,
            ref: null
          }, e;
        default:
          if (typeof n == "object" && n !== null)
            switch (n.$$typeof) {
              case je:
                o = 10;
                break e;
              case ml:
                o = 9;
                break e;
              case B:
                o = 11;
                break e;
              case Te:
                o = 14;
                break e;
              case re:
                o = 16, n = null;
                break e;
            }
          o = 29, l = Error(
            c(130, e === null ? "null" : typeof e, "")
          ), n = null;
      }
    return t = At(o, l, t, a), t.elementType = e, t.type = n, t.lanes = u, t;
  }
  function Hn(e, t, l, n) {
    return e = At(7, e, n, t), e.lanes = l, e;
  }
  function _o(e, t, l) {
    return e = At(6, e, null, t), e.lanes = l, e;
  }
  function sd(e) {
    var t = At(18, null, null, 0);
    return t.stateNode = e, t;
  }
  function xo(e, t, l) {
    return t = At(
      4,
      e.children !== null ? e.children : [],
      e.key,
      t
    ), t.lanes = l, t.stateNode = {
      containerInfo: e.containerInfo,
      pendingChildren: null,
      implementation: e.implementation
    }, t;
  }
  var od = /* @__PURE__ */ new WeakMap();
  function $t(e, t) {
    if (typeof e == "object" && e !== null) {
      var l = od.get(e);
      return l !== void 0 ? l : (t = {
        value: e,
        source: t,
        stack: nt(t)
      }, od.set(e, t), t);
    }
    return {
      value: e,
      source: t,
      stack: nt(t)
    };
  }
  var ba = [], Sa = 0, zi = null, hu = 0, It = [], Wt = 0, Pl = null, bl = 1, Sl = "";
  function jl(e, t) {
    ba[Sa++] = hu, ba[Sa++] = zi, zi = e, hu = t;
  }
  function cd(e, t, l) {
    It[Wt++] = bl, It[Wt++] = Sl, It[Wt++] = Pl, Pl = e;
    var n = bl;
    e = Sl;
    var a = 32 - Dt(n) - 1;
    n &= ~(1 << a), l += 1;
    var u = 32 - Dt(t) + a;
    if (30 < u) {
      var o = a - a % 5;
      u = (n & (1 << o) - 1).toString(32), n >>= o, a -= o, bl = 1 << 32 - Dt(t) + a | l << a | n, Sl = u + e;
    } else
      bl = 1 << u | l << a | n, Sl = e;
  }
  function Ri(e) {
    e.return !== null && (jl(e, 1), cd(e, 1, 0));
  }
  function Ao(e) {
    for (; e === zi; )
      zi = ba[--Sa], ba[Sa] = null, hu = ba[--Sa], ba[Sa] = null;
    for (; e === Pl; )
      Pl = It[--Wt], It[Wt] = null, Sl = It[--Wt], It[Wt] = null, bl = It[--Wt], It[Wt] = null;
  }
  function rd(e, t) {
    It[Wt++] = bl, It[Wt++] = Sl, It[Wt++] = Pl, bl = t.id, Sl = t.overflow, Pl = e;
  }
  var ut = null, Ue = null, ce = !1, en = null, Ft = !1, zo = Error(c(519));
  function tn(e) {
    var t = Error(
      c(
        418,
        1 < arguments.length && arguments[1] !== void 0 && arguments[1] ? "text" : "HTML",
        ""
      )
    );
    throw mu($t(t, e)), zo;
  }
  function fd(e) {
    var t = e.stateNode, l = e.type, n = e.memoizedProps;
    switch (t[ct] = e, t[xt] = n, l) {
      case "dialog":
        de("cancel", t), de("close", t);
        break;
      case "iframe":
      case "object":
      case "embed":
        de("load", t);
        break;
      case "video":
      case "audio":
        for (l = 0; l < Hu.length; l++)
          de(Hu[l], t);
        break;
      case "source":
        de("error", t);
        break;
      case "img":
      case "image":
      case "link":
        de("error", t), de("load", t);
        break;
      case "details":
        de("toggle", t);
        break;
      case "input":
        de("invalid", t), wf(
          t,
          n.value,
          n.defaultValue,
          n.checked,
          n.defaultChecked,
          n.type,
          n.name,
          !0
        );
        break;
      case "select":
        de("invalid", t);
        break;
      case "textarea":
        de("invalid", t), _f(t, n.value, n.defaultValue, n.children);
    }
    l = n.children, typeof l != "string" && typeof l != "number" && typeof l != "bigint" || t.textContent === "" + l || n.suppressHydrationWarning === !0 || Mm(t.textContent, l) ? (n.popover != null && (de("beforetoggle", t), de("toggle", t)), n.onScroll != null && de("scroll", t), n.onScrollEnd != null && de("scrollend", t), n.onClick != null && (t.onclick = vl), t = !0) : t = !1, t || tn(e, !0);
  }
  function Ni(e) {
    for (ut = e.return; ut; )
      switch (ut.tag) {
        case 5:
        case 31:
        case 13:
          Ft = !1;
          return;
        case 27:
        case 3:
          Ft = !0;
          return;
        default:
          ut = ut.return;
      }
  }
  function Ta(e) {
    if (e !== ut) return !1;
    if (!ce) return Ni(e), ce = !0, !1;
    var t = e.tag, l;
    if ((l = t !== 3 && t !== 27) && ((l = t === 5) && (l = e.type, l = !(l !== "form" && l !== "button") || ar(e.type, e.memoizedProps)), l = !l), l && Ue && tn(e), Ni(e), t === 13) {
      if (e = e.memoizedState, e = e !== null ? e.dehydrated : null, !e) throw Error(c(317));
      Ue = Wm(e);
    } else if (t === 31) {
      if (e = e.memoizedState, e = e !== null ? e.dehydrated : null, !e) throw Error(c(317));
      Ue = Wm(e);
    } else
      t === 27 ? (t = Ue, vn(e.type) ? (e = hr, hr = null, Ue = e) : Ue = t) : Ue = ut ? el(e.stateNode.nextSibling) : null;
    return !0;
  }
  function qn() {
    Ue = ut = null, ce = !1;
  }
  function Ro() {
    var e = en;
    return e !== null && (Nt === null ? Nt = e : Nt.push.apply(
      Nt,
      e
    ), en = null), e;
  }
  function mu(e) {
    en === null ? en = [e] : en.push(e);
  }
  var No = Ot(null), jn = null, Ll = null;
  function ln(e, t, l) {
    Se(No, t._currentValue), t._currentValue = l;
  }
  function Bl(e) {
    e._currentValue = No.current, Qe(No);
  }
  function ki(e, t, l) {
    for (; e !== null; ) {
      var n = e.alternate;
      if ((e.childLanes & t) !== t ? (e.childLanes |= t, n !== null && (n.childLanes |= t)) : n !== null && (n.childLanes & t) !== t && (n.childLanes |= t), e === l) break;
      e = e.return;
    }
  }
  function ko(e, t, l, n) {
    var a = e.child;
    for (a !== null && (a.return = e); a !== null; ) {
      var u = a.dependencies;
      if (u !== null) {
        var o = a.child;
        u = u.firstContext;
        e: for (; u !== null; ) {
          var d = u;
          u = a;
          for (var p = 0; p < t.length; p++)
            if (d.context === t[p]) {
              u.lanes |= l, d = u.alternate, d !== null && (d.lanes |= l), ki(
                u.return,
                l,
                e
              ), n || (o = null);
              break e;
            }
          u = d.next;
        }
      } else if (a.tag === 18) {
        if (o = a.return, o === null) throw Error(c(341));
        o.lanes |= l, u = o.alternate, u !== null && (u.lanes |= l), ki(o, l, e), o = null;
      } else
        a.tag === 13 && a.memoizedState !== null && a.memoizedState.dehydrated === null ? (a.lanes |= l, o = a.alternate, o !== null && (o.lanes |= l), ki(
          a.return,
          l,
          e
        ), o = a.child, o = o !== null ? o.sibling : null) : o = a.child;
      if (o !== null) o.return = a;
      else
        for (o = a; o !== null; ) {
          if (o === e) {
            o = null;
            break;
          }
          if (a = o.sibling, a !== null) {
            a.return = o.return, o = a;
            break;
          }
          o = o.return;
        }
      a = o;
    }
  }
  function Ln(e, t, l, n) {
    e = null;
    for (var a = t, u = !1; a !== null; ) {
      if (!u) {
        if ((a.flags & 524288) !== 0) u = !0;
        else if ((a.flags & 262144) !== 0) break;
      }
      if (a.tag === 10) {
        var o = a.alternate;
        if (o === null) throw Error(c(387));
        if (o = o.memoizedProps, o !== null) {
          var d = a.type;
          Ht(a.pendingProps.value, o.value) || (e !== null ? e.push(d) : e = [d]);
        }
      } else if (a === xn.current) {
        if (o = a.alternate, o === null) throw Error(c(387));
        o.memoizedState.memoizedState !== a.memoizedState.memoizedState && (e !== null ? e.push(Za) : e = [Za]);
      }
      a = a.return;
    }
    return e !== null && ko(
      t,
      e,
      l,
      n
    ), t.flags |= 262144, e !== null;
  }
  function Mi(e) {
    for (e = e.firstContext; e !== null; ) {
      if (!Ht(
        e.context._currentValue,
        e.memoizedValue
      ))
        return !0;
      e = e.next;
    }
    return !1;
  }
  function Bn(e) {
    jn = e, Ll = null, e = e.dependencies, e !== null && (e.firstContext = null);
  }
  function rt(e) {
    return dd(jn, e);
  }
  function Ci(e, t) {
    return jn === null && Bn(e), dd(e, t);
  }
  function dd(e, t) {
    var l = t._currentValue;
    if (t = { context: t, memoizedValue: l, next: null }, Ll === null) {
      if (e === null) throw Error(c(308));
      Ll = t, e.dependencies = { lanes: 0, firstContext: t }, e.flags |= 524288;
    } else Ll = Ll.next = t;
    return l;
  }
  var Gp = typeof AbortController < "u" ? AbortController : function() {
    var e = [], t = this.signal = {
      aborted: !1,
      addEventListener: function(l, n) {
        e.push(n);
      }
    };
    this.abort = function() {
      t.aborted = !0, e.forEach(function(l) {
        return l();
      });
    };
  }, Kp = i.unstable_scheduleCallback, Qp = i.unstable_NormalPriority, $e = {
    $$typeof: je,
    Consumer: null,
    Provider: null,
    _currentValue: null,
    _currentValue2: null,
    _threadCount: 0
  };
  function Mo() {
    return {
      controller: new Gp(),
      data: /* @__PURE__ */ new Map(),
      refCount: 0
    };
  }
  function gu(e) {
    e.refCount--, e.refCount === 0 && Kp(Qp, function() {
      e.controller.abort();
    });
  }
  function hd(e, t) {
    if ((e.pendingLanes & 4194048) !== 0) {
      var l = e.transitionTypes;
      for (l === null && (l = e.transitionTypes = []), e = 0; e < t.length; e++) {
        var n = t[e];
        l.indexOf(n) === -1 && l.push(n);
      }
    }
  }
  var pu = null;
  function Xp(e) {
    var t = e.transitionTypes;
    return e.transitionTypes = null, t;
  }
  var yu = null, Co = 0, Yn = 0, Ea = null;
  function Zp(e, t) {
    if (yu === null) {
      var l = yu = [];
      Co = 0, Yn = $c(), Ea = {
        status: "pending",
        value: void 0,
        then: function(n) {
          l.push(n);
        }
      };
    }
    return Co++, t.then(md, md), t;
  }
  function md() {
    if (--Co === 0 && (pu = null, yu !== null)) {
      Ea !== null && (Ea.status = "fulfilled");
      var e = yu;
      yu = null, Yn = 0, Ea = null;
      for (var t = 0; t < e.length; t++) (0, e[t])();
    }
  }
  function Vp(e, t) {
    var l = [], n = {
      status: "pending",
      value: null,
      reason: null,
      then: function(a) {
        l.push(a);
      }
    };
    return e.then(
      function() {
        n.status = "fulfilled", n.value = t;
        for (var a = 0; a < l.length; a++) (0, l[a])(t);
      },
      function(a) {
        for (n.status = "rejected", n.reason = a, a = 0; a < l.length; a++)
          (0, l[a])(void 0);
      }
    ), n;
  }
  var gd = X.S;
  X.S = function(e, t) {
    if (sm = Le(), typeof t == "object" && t !== null && typeof t.then == "function" && Zp(e, t), pu !== null)
      for (var l = Ba; l !== null; )
        hd(l, pu), l = l.next;
    if (l = e.types, l !== null) {
      for (var n = Ba; n !== null; )
        hd(n, l), n = n.next;
      if (Yn !== 0) {
        n = pu, n === null && (n = pu = []);
        for (var a = 0; a < l.length; a++) {
          var u = l[a];
          n.indexOf(u) === -1 && n.push(u);
        }
      }
    }
    gd !== null && gd(e, t);
  };
  var Gn = Ot(null);
  function Do() {
    var e = Gn.current;
    return e !== null ? e : Ce.pooledCache;
  }
  function Di(e, t) {
    t === null ? Se(Gn, Gn.current) : Se(Gn, t.pool);
  }
  function pd() {
    var e = Do();
    return e === null ? null : { parent: $e._currentValue, pool: e };
  }
  var wa = Error(c(460)), Uo = Error(c(474)), Ui = Error(c(542)), Hi = { then: function() {
  } };
  function yd(e) {
    return e = e.status, e === "fulfilled" || e === "rejected";
  }
  function vd(e, t, l) {
    switch (l = e[l], l === void 0 ? e.push(t) : l !== t && (t.then(vl, vl), t = l), t.status) {
      case "fulfilled":
        return t.value;
      case "rejected":
        throw e = t.reason, Sd(e), e === void 0 && !("reason" in t) ? Error(c(600)) : e;
      default:
        if (typeof t.status == "string") t.then(vl, vl);
        else {
          if (e = Ce, e !== null && 100 < e.shellSuspendCounter)
            throw Error(c(482));
          e = t, e.status = "pending", e.then(
            function(n) {
              if (t.status === "pending") {
                var a = t;
                a.status = "fulfilled", a.value = n;
              }
            },
            function(n) {
              if (t.status === "pending") {
                var a = t;
                a.status = "rejected", a.reason = n;
              }
            }
          );
        }
        switch (t.status) {
          case "fulfilled":
            return t.value;
          case "rejected":
            throw e = t.reason, Sd(e), e;
        }
        throw Qn = t, wa;
    }
  }
  function Kn(e) {
    try {
      var t = e._init;
      return t(e._payload);
    } catch (l) {
      throw l !== null && typeof l == "object" && typeof l.then == "function" ? (Qn = l, wa) : l;
    }
  }
  var Qn = null;
  function bd() {
    if (Qn === null) throw Error(c(459));
    var e = Qn;
    return Qn = null, e;
  }
  function Sd(e) {
    if (e === wa || e === Ui)
      throw Error(c(483));
  }
  var Oa = null, vu = 0;
  function qi(e) {
    var t = vu;
    return vu += 1, Oa === null && (Oa = []), vd(Oa, e, t);
  }
  function nn(e, t) {
    t = t.props.ref, e.ref = t !== void 0 ? t : null;
  }
  function ji(e, t) {
    throw t.$$typeof === ue ? Error(c(525)) : (e = Object.prototype.toString.call(t), Error(
      c(
        31,
        e === "[object Object]" ? "object with keys {" + Object.keys(t).join(", ") + "}" : e
      )
    ));
  }
  function Td(e) {
    function t(E, v) {
      if (e) {
        var _ = E.deletions;
        _ === null ? (E.deletions = [v], E.flags |= 16) : _.push(v);
      }
    }
    function l(E, v) {
      if (!e) return null;
      for (; v !== null; )
        t(E, v), v = v.sibling;
      return null;
    }
    function n(E) {
      for (var v = /* @__PURE__ */ new Map(); E !== null; )
        E.key === null ? v.set(E.index, E) : v.set(E.key, E), E = E.sibling;
      return v;
    }
    function a(E, v) {
      return E = ql(E, v), E.index = 0, E.sibling = null, E;
    }
    function u(E, v, _) {
      return E.index = _, e ? (_ = E.alternate, _ !== null ? (_ = _.index, _ < v ? (E.flags |= 2, v) : _) : (E.flags |= 134217730, v)) : (E.flags |= 1048576, v);
    }
    function o(E) {
      return e && E.alternate === null && (E.flags |= 134217730), E;
    }
    function d(E, v, _, N) {
      return v === null || v.tag !== 6 ? (v = _o(_, E.mode, N), v.return = E, v) : (v = a(v, _), v.return = E, v);
    }
    function p(E, v, _, N) {
      var G = _.type;
      return G === lt ? (E = z(
        E,
        v,
        _.props.children,
        N,
        _.key
      ), nn(E, _), E) : v !== null && (v.elementType === G || typeof G == "object" && G !== null && G.$$typeof === re && Kn(G) === v.type) ? (v = a(v, _.props), nn(v, _), v.return = E, v) : (v = Ai(
        _.type,
        _.key,
        _.props,
        null,
        E.mode,
        N
      ), nn(v, _), v.return = E, v);
    }
    function w(E, v, _, N) {
      return v === null || v.tag !== 4 || v.stateNode.containerInfo !== _.containerInfo || v.stateNode.implementation !== _.implementation ? (v = xo(_, E.mode, N), v.return = E, v) : (v = a(v, _.children || []), v.return = E, v);
    }
    function z(E, v, _, N, G) {
      return v === null || v.tag !== 7 ? (v = Hn(
        _,
        E.mode,
        N,
        G
      ), v.return = E, v) : (v = a(v, _), v.return = E, v);
    }
    function k(E, v, _) {
      if (typeof v == "string" && v !== "" || typeof v == "number" || typeof v == "bigint")
        return v = _o(
          "" + v,
          E.mode,
          _
        ), v.return = E, v;
      if (typeof v == "object" && v !== null) {
        switch (v.$$typeof) {
          case Ye:
            return _ = Ai(
              v.type,
              v.key,
              v.props,
              null,
              E.mode,
              _
            ), nn(_, v), _.return = E, _;
          case tt:
            return v = xo(
              v,
              E.mode,
              _
            ), v.return = E, v;
          case re:
            return v = Kn(v), k(E, v, _);
        }
        if (ve(v) || K(v))
          return v = Hn(
            v,
            E.mode,
            _,
            null
          ), v.return = E, v;
        if (typeof v.then == "function")
          return k(E, qi(v), _);
        if (v.$$typeof === je)
          return k(
            E,
            Ci(E, v),
            _
          );
        ji(E, v);
      }
      return null;
    }
    function S(E, v, _, N) {
      var G = v !== null ? v.key : null;
      if (typeof _ == "string" && _ !== "" || typeof _ == "number" || typeof _ == "bigint")
        return G !== null ? null : d(E, v, "" + _, N);
      if (typeof _ == "object" && _ !== null) {
        switch (_.$$typeof) {
          case Ye:
            return _.key === G ? p(E, v, _, N) : null;
          case tt:
            return _.key === G ? w(E, v, _, N) : null;
          case re:
            return _ = Kn(_), S(E, v, _, N);
        }
        if (ve(_) || K(_))
          return G !== null ? null : z(E, v, _, N, null);
        if (typeof _.then == "function")
          return S(
            E,
            v,
            qi(_),
            N
          );
        if (_.$$typeof === je)
          return S(
            E,
            v,
            Ci(E, _),
            N
          );
        ji(E, _);
      }
      return null;
    }
    function x(E, v, _, N, G) {
      if (typeof N == "string" && N !== "" || typeof N == "number" || typeof N == "bigint")
        return E = E.get(_) || null, d(v, E, "" + N, G);
      if (typeof N == "object" && N !== null) {
        switch (N.$$typeof) {
          case Ye:
            return E = E.get(
              N.key === null ? _ : N.key
            ) || null, p(v, E, N, G);
          case tt:
            return E = E.get(
              N.key === null ? _ : N.key
            ) || null, w(v, E, N, G);
          case re:
            return N = Kn(N), x(
              E,
              v,
              _,
              N,
              G
            );
        }
        if (ve(N) || K(N))
          return E = E.get(_) || null, z(v, E, N, G, null);
        if (typeof N.then == "function")
          return x(
            E,
            v,
            _,
            qi(N),
            G
          );
        if (N.$$typeof === je)
          return x(
            E,
            v,
            _,
            Ci(v, N),
            G
          );
        ji(v, N);
      }
      return null;
    }
    function j(E, v, _, N) {
      for (var G = null, ye = null, J = v, F = v = 0, Fe = null; J !== null && F < _.length; F++) {
        J.index > F ? (Fe = J, J = null) : Fe = J.sibling;
        var be = S(
          E,
          J,
          _[F],
          N
        );
        if (be === null) {
          J === null && (J = Fe);
          break;
        }
        e && J && be.alternate === null && t(E, J), v = u(be, v, F), ye === null ? G = be : ye.sibling = be, ye = be, J = Fe;
      }
      if (F === _.length)
        return l(E, J), ce && jl(E, F), G;
      if (J === null) {
        for (; F < _.length; F++)
          J = k(E, _[F], N), J !== null && (v = u(
            J,
            v,
            F
          ), ye === null ? G = J : ye.sibling = J, ye = J);
        return ce && jl(E, F), G;
      }
      for (J = n(J); F < _.length; F++)
        Fe = x(
          J,
          E,
          F,
          _[F],
          N
        ), Fe !== null && (e && (be = Fe.alternate, be !== null && J.delete(be.key === null ? F : be.key)), v = u(
          Fe,
          v,
          F
        ), ye === null ? G = Fe : ye.sibling = Fe, ye = Fe);
      return e && J.forEach(function(wn) {
        return t(E, wn);
      }), ce && jl(E, F), G;
    }
    function Q(E, v, _, N) {
      if (_ == null) throw Error(c(151));
      for (var G = null, ye = null, J = v, F = v = 0, Fe = null, be = _.next(); J !== null && !be.done; F++, be = _.next()) {
        J.index > F ? (Fe = J, J = null) : Fe = J.sibling;
        var wn = S(E, J, be.value, N);
        if (wn === null) {
          J === null && (J = Fe);
          break;
        }
        e && J && wn.alternate === null && t(E, J), v = u(wn, v, F), ye === null ? G = wn : ye.sibling = wn, ye = wn, J = Fe;
      }
      if (be.done)
        return l(E, J), ce && jl(E, F), G;
      if (J === null) {
        for (; !be.done; F++, be = _.next())
          be = k(E, be.value, N), be !== null && (v = u(be, v, F), ye === null ? G = be : ye.sibling = be, ye = be);
        return ce && jl(E, F), G;
      }
      for (J = n(J); !be.done; F++, be = _.next())
        be = x(J, E, F, be.value, N), be !== null && (e && (Fe = be.alternate, Fe !== null && J.delete(
          Fe.key === null ? F : Fe.key
        )), v = u(be, v, F), ye === null ? G = be : ye.sibling = be, ye = be);
      return e && J.forEach(function(Av) {
        return t(E, Av);
      }), ce && jl(E, F), G;
    }
    function se(E, v, _, N) {
      if (typeof _ == "object" && _ !== null && _.type === lt && _.key === null && _.props.ref === void 0 && (_ = _.props.children), typeof _ == "object" && _ !== null) {
        switch (_.$$typeof) {
          case Ye:
            e: {
              for (var G = _.key; v !== null; ) {
                if (v.key === G) {
                  if (G = _.type, G === lt) {
                    if (v.tag === 7) {
                      l(
                        E,
                        v.sibling
                      ), N = a(
                        v,
                        _.props.children
                      ), nn(N, _), N.return = E, E = N;
                      break e;
                    }
                  } else if (v.elementType === G || typeof G == "object" && G !== null && G.$$typeof === re && Kn(G) === v.type) {
                    l(
                      E,
                      v.sibling
                    ), N = a(v, _.props), nn(N, _), N.return = E, E = N;
                    break e;
                  }
                  l(E, v);
                  break;
                } else t(E, v);
                v = v.sibling;
              }
              _.type === lt ? (N = Hn(
                _.props.children,
                E.mode,
                N,
                _.key
              ), nn(N, _), N.return = E, E = N) : (N = Ai(
                _.type,
                _.key,
                _.props,
                null,
                E.mode,
                N
              ), nn(N, _), N.return = E, E = N);
            }
            return o(E);
          case tt:
            e: {
              for (G = _.key; v !== null; ) {
                if (v.key === G)
                  if (v.tag === 4 && v.stateNode.containerInfo === _.containerInfo && v.stateNode.implementation === _.implementation) {
                    l(
                      E,
                      v.sibling
                    ), N = a(v, _.children || []), N.return = E, E = N;
                    break e;
                  } else {
                    l(E, v);
                    break;
                  }
                else t(E, v);
                v = v.sibling;
              }
              N = xo(_, E.mode, N), N.return = E, E = N;
            }
            return o(E);
          case re:
            return _ = Kn(_), se(
              E,
              v,
              _,
              N
            );
        }
        if (ve(_))
          return j(
            E,
            v,
            _,
            N
          );
        if (K(_)) {
          if (G = K(_), typeof G != "function") throw Error(c(150));
          return _ = G.call(_), Q(
            E,
            v,
            _,
            N
          );
        }
        if (typeof _.then == "function")
          return se(
            E,
            v,
            qi(_),
            N
          );
        if (_.$$typeof === je)
          return se(
            E,
            v,
            Ci(E, _),
            N
          );
        ji(E, _);
      }
      return typeof _ == "string" && _ !== "" || typeof _ == "number" || typeof _ == "bigint" ? (_ = "" + _, v !== null && v.tag === 6 ? (l(E, v.sibling), N = a(v, _), N.return = E, E = N) : (l(E, v), N = _o(_, E.mode, N), N.return = E, E = N), o(E)) : l(E, v);
    }
    return function(E, v, _, N) {
      try {
        vu = 0;
        var G = se(
          E,
          v,
          _,
          N
        );
        return Oa = null, G;
      } catch (J) {
        if (J === wa || J === Ui) throw J;
        var ye = At(29, J, null, E.mode);
        return ye.lanes = N, ye.return = E, ye;
      }
    };
  }
  var Xn = Td(!0), Ed = Td(!1), an = !1;
  function Ho(e) {
    e.updateQueue = {
      baseState: e.memoizedState,
      firstBaseUpdate: null,
      lastBaseUpdate: null,
      shared: { pending: null, lanes: 0, hiddenCallbacks: null },
      callbacks: null
    };
  }
  function qo(e, t) {
    e = e.updateQueue, t.updateQueue === e && (t.updateQueue = {
      baseState: e.baseState,
      firstBaseUpdate: e.firstBaseUpdate,
      lastBaseUpdate: e.lastBaseUpdate,
      shared: e.shared,
      callbacks: null
    });
  }
  function un(e) {
    return { lane: e, tag: 0, payload: null, callback: null, next: null };
  }
  function sn(e, t, l) {
    var n = e.updateQueue;
    if (n === null) return null;
    if (n = n.shared, (Oe & 2) !== 0) {
      var a = n.pending;
      return a === null ? t.next = t : (t.next = a.next, a.next = t), n.pending = t, t = xi(e), ud(e, null, l), t;
    }
    return _i(e, n, t, l), xi(e);
  }
  function bu(e, t, l) {
    if (t = t.updateQueue, t !== null && (t = t.shared, (l & 4194048) !== 0)) {
      var n = t.lanes;
      n &= e.pendingLanes, l |= n, t.lanes = l, cf(e, l);
    }
  }
  function jo(e, t) {
    var l = e.updateQueue, n = e.alternate;
    if (n !== null && (n = n.updateQueue, l === n)) {
      var a = null, u = null;
      if (l = l.firstBaseUpdate, l !== null) {
        do {
          var o = {
            lane: l.lane,
            tag: l.tag,
            payload: l.payload,
            callback: null,
            next: null
          };
          u === null ? a = u = o : u = u.next = o, l = l.next;
        } while (l !== null);
        u === null ? a = u = t : u = u.next = t;
      } else a = u = t;
      l = {
        baseState: n.baseState,
        firstBaseUpdate: a,
        lastBaseUpdate: u,
        shared: n.shared,
        callbacks: n.callbacks
      }, e.updateQueue = l;
      return;
    }
    e = l.lastBaseUpdate, e === null ? l.firstBaseUpdate = t : e.next = t, l.lastBaseUpdate = t;
  }
  var Lo = !1;
  function Su() {
    if (Lo) {
      var e = Ea;
      if (e !== null) throw e;
    }
  }
  function Tu(e, t, l, n) {
    Lo = !1;
    var a = e.updateQueue;
    an = !1;
    var u = a.firstBaseUpdate, o = a.lastBaseUpdate, d = a.shared.pending;
    if (d !== null) {
      a.shared.pending = null;
      var p = d, w = p.next;
      p.next = null, o === null ? u = w : o.next = w, o = p;
      var z = e.alternate;
      z !== null && (z = z.updateQueue, d = z.lastBaseUpdate, d !== o && (d === null ? z.firstBaseUpdate = w : d.next = w, z.lastBaseUpdate = p));
    }
    if (u !== null) {
      var k = a.baseState;
      o = 0, z = w = p = null, d = u;
      do {
        var S = d.lane & -536870913, x = S !== d.lane;
        if (x ? (pe & S) === S : (n & S) === S) {
          S !== 0 && S === Yn && (Lo = !0), z !== null && (z = z.next = {
            lane: 0,
            tag: d.tag,
            payload: d.payload,
            callback: null,
            next: null
          });
          e: {
            var j = e, Q = d;
            S = t;
            var se = l;
            switch (Q.tag) {
              case 1:
                if (j = Q.payload, typeof j == "function") {
                  k = j.call(se, k, S);
                  break e;
                }
                k = j;
                break e;
              case 3:
                j.flags = j.flags & -65537 | 128;
              case 0:
                if (j = Q.payload, S = typeof j == "function" ? j.call(se, k, S) : j, S == null) break e;
                k = P({}, k, S);
                break e;
              case 2:
                an = !0;
            }
          }
          S = d.callback, S !== null && (e.flags |= 64, x && (e.flags |= 8192), x = a.callbacks, x === null ? a.callbacks = [S] : x.push(S));
        } else
          x = {
            lane: S,
            tag: d.tag,
            payload: d.payload,
            callback: d.callback,
            next: null
          }, z === null ? (w = z = x, p = k) : z = z.next = x, o |= S;
        if (d = d.next, d === null) {
          if (d = a.shared.pending, d === null)
            break;
          x = d, d = x.next, x.next = null, a.lastBaseUpdate = x, a.shared.pending = null;
        }
      } while (!0);
      z === null && (p = k), a.baseState = p, a.firstBaseUpdate = w, a.lastBaseUpdate = z, u === null && (a.shared.lanes = 0), mn |= o, e.lanes = o, e.memoizedState = k;
    }
  }
  function wd(e, t) {
    if (typeof e != "function")
      throw Error(c(191, e));
    e.call(t);
  }
  function Od(e, t) {
    var l = e.callbacks;
    if (l !== null)
      for (e.callbacks = null, e = 0; e < l.length; e++)
        wd(l[e], t);
  }
  var on = Ot(null), Li = Ot(0);
  function _d(e, t) {
    e = Xl, Se(Li, e), Se(on, t), Xl = e | t.baseLanes;
  }
  function Bo() {
    Se(Li, Xl), Se(on, on.current);
  }
  function Yo() {
    Xl = Li.current, Qe(on), Qe(Li);
  }
  var ft = Ot(null), vt = null;
  function cn(e) {
    var t = e.alternate;
    Se(dt, dt.current & 1), Se(ft, e), vt === null && (t === null || on.current !== null || t.memoizedState !== null) && (vt = e);
  }
  function Go(e) {
    Se(dt, dt.current), Se(ft, e), vt === null && (vt = e);
  }
  function xd(e) {
    e.tag === 22 ? (Se(dt, dt.current), Se(ft, e), vt === null && (vt = e)) : rn();
  }
  function rn() {
    Se(dt, dt.current), Se(ft, ft.current);
  }
  function qt(e) {
    Qe(ft), vt === e && (vt = null), Qe(dt);
  }
  var dt = Ot(0);
  function Eu(e, t) {
    Se(ft, ft.current), Se(dt, t);
  }
  function Ko(e) {
    Qe(dt), Qe(ft), vt === e && (vt = null);
  }
  function Bi(e) {
    for (var t = e; t !== null; ) {
      if (t.tag === 13) {
        var l = t.memoizedState;
        if (l !== null && (l = l.dehydrated, l === null || fr(l) || dr(l)))
          return t;
      } else if (t.tag === 19 && t.memoizedProps.revealOrder !== "independent") {
        if ((t.flags & 128) !== 0) return t;
      } else if (t.child !== null) {
        t.child.return = t, t = t.child;
        continue;
      }
      if (t === e) break;
      for (; t.sibling === null; ) {
        if (t.return === null || t.return === e) return null;
        t = t.return;
      }
      t.sibling.return = t.return, t = t.sibling;
    }
    return null;
  }
  var Yl = 0, ie = null, Ne = null, Ie = null, Yi = !1, _a = !1, Zn = !1, Gi = 0, wu = 0, xa = null, Jp = 0;
  function Ge() {
    throw Error(c(321));
  }
  function Qo(e, t) {
    if (t === null) return !1;
    for (var l = 0; l < t.length && l < e.length; l++)
      if (!Ht(e[l], t[l])) return !1;
    return !0;
  }
  function Xo(e, t, l, n, a, u) {
    return Yl = u, ie = t, t.memoizedState = null, t.updateQueue = null, t.lanes = 0, X.H = e === null || e.memoizedState === null ? ch : rh, Zn = !1, u = l(n, a), Zn = !1, _a && (u = zd(
      t,
      l,
      n,
      a
    )), Ad(e), u;
  }
  function Ad(e) {
    X.H = $i;
    var t = Ne !== null && Ne.next !== null;
    if (Yl = 0, Ie = Ne = ie = null, Yi = !1, wu = 0, xa = null, t) throw Error(c(300));
    e === null || We || (e = e.dependencies, e !== null && Mi(e) && (We = !0));
  }
  function zd(e, t, l, n) {
    ie = e;
    var a = 0;
    do {
      if (_a && (xa = null), wu = 0, _a = !1, 25 <= a) throw Error(c(301));
      if (a += 1, Ie = Ne = null, e.updateQueue != null) {
        var u = e.updateQueue;
        u.lastEffect = null, u.events = null, u.stores = null, u.memoCache != null && (u.memoCache.index = 0);
      }
      X.H = ly, u = t(l, n);
    } while (_a);
    return u;
  }
  function $p() {
    var e = X.H, t = e.useState()[0];
    return t = typeof t.then == "function" ? Ou(t) : t, e = e.useState()[0], (Ne !== null ? Ne.memoizedState : null) !== e && (ie.flags |= 1024), t;
  }
  function Zo() {
    var e = Gi !== 0;
    return Gi = 0, e;
  }
  function Vo(e, t, l) {
    t.updateQueue = e.updateQueue, t.flags &= -2053, e.lanes &= ~l;
  }
  function Jo(e) {
    if (Yi) {
      for (e = e.memoizedState; e !== null; ) {
        var t = e.queue;
        t !== null && (t.pending = null), e = e.next;
      }
      Yi = !1;
    }
    Yl = 0, Ie = Ne = ie = null, _a = !1, wu = Gi = 0, xa = null;
  }
  function St() {
    var e = {
      memoizedState: null,
      baseState: null,
      baseQueue: null,
      queue: null,
      next: null
    };
    return Ie === null ? ie.memoizedState = Ie = e : Ie = Ie.next = e, Ie;
  }
  function Ze() {
    if (Ne === null) {
      var e = ie.alternate;
      e = e !== null ? e.memoizedState : null;
    } else e = Ne.next;
    var t = Ie === null ? ie.memoizedState : Ie.next;
    if (t !== null)
      Ie = t, Ne = e;
    else {
      if (e === null)
        throw ie.alternate === null ? Error(c(467)) : Error(c(310));
      Ne = e, e = {
        memoizedState: Ne.memoizedState,
        baseState: Ne.baseState,
        baseQueue: Ne.baseQueue,
        queue: Ne.queue,
        next: null
      }, Ie === null ? ie.memoizedState = Ie = e : Ie = Ie.next = e;
    }
    return Ie;
  }
  function Ki() {
    return { lastEffect: null, events: null, stores: null, memoCache: null };
  }
  function Ou(e) {
    var t = wu;
    return wu += 1, xa === null && (xa = []), e = vd(xa, e, t), t = ie, (Ie === null ? t.memoizedState : Ie.next) === null && (t = t.alternate, X.H = t === null || t.memoizedState === null ? ch : rh), e;
  }
  function Qi(e) {
    if (e !== null && typeof e == "object") {
      if (typeof e.then == "function") return Ou(e);
      if (e.$$typeof === C) return;
      if (e.$$typeof === je) return rt(e);
    }
    throw Error(c(438, String(e)));
  }
  function $o(e) {
    var t = null, l = ie.updateQueue;
    if (l !== null && (t = l.memoCache), t == null) {
      var n = ie.alternate;
      n !== null && (n = n.updateQueue, n !== null && (n = n.memoCache, n != null && (t = {
        data: n.data.map(function(a) {
          return a.slice();
        }),
        index: 0
      })));
    }
    if (t == null && (t = { data: [], index: 0 }), l === null && (l = Ki(), ie.updateQueue = l), l.memoCache = t, l = t.data[t.index], l === void 0)
      for (l = t.data[t.index] = Array(e), n = 0; n < e; n++)
        l[n] = nl;
    return t.index++, l;
  }
  function Gl(e, t) {
    return typeof t == "function" ? t(e) : t;
  }
  function Xi(e) {
    var t = Ze();
    return Io(t, Ne, e);
  }
  function Io(e, t, l) {
    var n = e.queue;
    if (n === null) throw Error(c(311));
    n.lastRenderedReducer = l;
    var a = e.baseQueue, u = n.pending;
    if (u !== null) {
      if (a !== null) {
        var o = a.next;
        a.next = u.next, u.next = o;
      }
      t.baseQueue = a = u, n.pending = null;
    }
    if (u = e.baseState, a === null) e.memoizedState = u;
    else {
      t = a.next;
      var d = o = null, p = null, w = t, z = !1;
      do {
        var k = w.lane & -536870913;
        if (k !== w.lane ? (pe & k) === k : (Yl & k) === k) {
          var S = w.revertLane;
          if (S === 0)
            p !== null && (p = p.next = {
              lane: 0,
              revertLane: 0,
              gesture: null,
              action: w.action,
              hasEagerState: w.hasEagerState,
              eagerState: w.eagerState,
              next: null
            }), k === Yn && (z = !0);
          else if ((Yl & S) === S) {
            w = w.next, S === Yn && (z = !0);
            continue;
          } else
            k = {
              lane: 0,
              revertLane: w.revertLane,
              gesture: null,
              action: w.action,
              hasEagerState: w.hasEagerState,
              eagerState: w.eagerState,
              next: null
            }, p === null ? (d = p = k, o = u) : p = p.next = k, ie.lanes |= S, mn |= S;
          k = w.action, Zn && l(u, k), u = w.hasEagerState ? w.eagerState : l(u, k);
        } else
          S = {
            lane: k,
            revertLane: w.revertLane,
            gesture: w.gesture,
            action: w.action,
            hasEagerState: w.hasEagerState,
            eagerState: w.eagerState,
            next: null
          }, p === null ? (d = p = S, o = u) : p = p.next = S, ie.lanes |= k, mn |= k;
        w = w.next;
      } while (w !== null && w !== t);
      if (p === null ? o = u : p.next = d, !Ht(u, e.memoizedState) && (We = !0, z && (l = Ea, l !== null)))
        throw l;
      e.memoizedState = u, e.baseState = o, e.baseQueue = p, n.lastRenderedState = u;
    }
    return a === null && (n.lanes = 0), [e.memoizedState, n.dispatch];
  }
  function Wo(e) {
    var t = Ze(), l = t.queue;
    if (l === null) throw Error(c(311));
    l.lastRenderedReducer = e;
    var n = l.dispatch, a = l.pending, u = t.memoizedState;
    if (a !== null) {
      l.pending = null;
      var o = a = a.next;
      do
        u = e(u, o.action), o = o.next;
      while (o !== a);
      Ht(u, t.memoizedState) || (We = !0), t.memoizedState = u, t.baseQueue === null && (t.baseState = u), l.lastRenderedState = u;
    }
    return [u, n];
  }
  function Rd(e, t, l) {
    var n = ie, a = Ze(), u = ce;
    if (u) {
      if (l === void 0) throw Error(c(407));
      l = l();
    } else l = t();
    var o = !Ht(
      (Ne || a).memoizedState,
      l
    );
    if (o && (a.memoizedState = l, We = !0), a = a.queue, ec(Md.bind(null, n, a, e), [
      e
    ]), e = a.getSnapshot !== t || o || Ie !== null && (Ie.memoizedState.tag & 1) !== 0, Aa(
      e ? 9 : 8,
      { destroy: void 0 },
      kd.bind(null, n, a, l, t),
      null
    ), e) {
      if (n.flags |= 2048, Ce === null) throw Error(c(349));
      u || (Yl & 127) !== 0 || Nd(n, t, l);
    }
    return l;
  }
  function Nd(e, t, l) {
    e.flags |= 16384, e = { getSnapshot: t, value: l }, t = ie.updateQueue, t === null ? (t = Ki(), ie.updateQueue = t, t.stores = [e]) : (l = t.stores, l === null ? t.stores = [e] : l.push(e));
  }
  function kd(e, t, l, n) {
    t.value = l, t.getSnapshot = n, Cd(t) && Dd(e);
  }
  function Md(e, t, l) {
    return l(function() {
      Cd(t) && Dd(e);
    });
  }
  function Cd(e) {
    var t = e.getSnapshot;
    e = e.value;
    try {
      var l = t();
      return !Ht(e, l);
    } catch {
      return !0;
    }
  }
  function Dd(e) {
    var t = Un(e, 2);
    t !== null && kt(t, e, 2);
  }
  function Fo(e) {
    var t = St();
    if (typeof e == "function") {
      var l = e;
      if (e = l(), Zn) {
        Il(!0);
        try {
          l();
        } finally {
          Il(!1);
        }
      }
    }
    return t.memoizedState = t.baseState = e, t.queue = {
      pending: null,
      lanes: 0,
      dispatch: null,
      lastRenderedReducer: Gl,
      lastRenderedState: e
    }, t;
  }
  function Ud(e, t, l, n) {
    return e.baseState = l, Io(
      e,
      Ne,
      typeof n == "function" ? n : Gl
    );
  }
  function Ip(e, t, l, n, a) {
    if (Ji(e)) throw Error(c(485));
    if (e = t.action, e !== null) {
      var u = {
        payload: a,
        action: e,
        next: null,
        isTransition: !0,
        status: "pending",
        value: null,
        reason: null,
        listeners: [],
        then: function(o) {
          u.listeners.push(o);
        }
      };
      X.T !== null ? l(!0) : u.isTransition = !1, n(u), l = t.pending, l === null ? (u.next = t.pending = u, Hd(t, u)) : (u.next = l.next, t.pending = l.next = u);
    }
  }
  function Hd(e, t) {
    var l = t.action, n = t.payload, a = e.state;
    if (t.isTransition) {
      var u = X.T, o = {};
      o.types = u !== null ? u.types : null, X.T = o;
      try {
        var d = l(a, n), p = X.S;
        p !== null && p(o, d), qd(e, t, d);
      } catch (w) {
        Po(e, t, w);
      } finally {
        u !== null && o.types !== null && (u.types = o.types), X.T = u;
      }
    } else
      try {
        u = l(a, n), qd(e, t, u);
      } catch (w) {
        Po(e, t, w);
      }
  }
  function qd(e, t, l) {
    l !== null && typeof l == "object" && typeof l.then == "function" ? l.then(
      function(n) {
        jd(e, t, n);
      },
      function(n) {
        return Po(e, t, n);
      }
    ) : jd(e, t, l);
  }
  function jd(e, t, l) {
    t.status = "fulfilled", t.value = l, Ld(t), e.state = l, t = e.pending, t !== null && (l = t.next, l === t ? e.pending = null : (l = l.next, t.next = l, Hd(e, l)));
  }
  function Po(e, t, l) {
    var n = e.pending;
    if (e.pending = null, n !== null) {
      n = n.next;
      do
        t.status = "rejected", t.reason = l, Ld(t), t = t.next;
      while (t !== n);
    }
    e.action = null;
  }
  function Ld(e) {
    e = e.listeners;
    for (var t = 0; t < e.length; t++) (0, e[t])();
  }
  function Bd(e, t) {
    return t;
  }
  function Yd(e, t) {
    if (ce) {
      var l = Ce.formState;
      if (l !== null) {
        e: {
          var n = ie;
          if (ce) {
            if (Ue) {
              t: {
                for (var a = Ue, u = Ft; a.nodeType !== 8; ) {
                  if (!u) {
                    a = null;
                    break t;
                  }
                  if (a = el(
                    a.nextSibling
                  ), a === null) {
                    a = null;
                    break t;
                  }
                }
                u = a.data, a = u === "F!" || u === "F" ? a : null;
              }
              if (a) {
                Ue = el(
                  a.nextSibling
                ), n = a.data === "F!";
                break e;
              }
            }
            tn(n);
          }
          n = !1;
        }
        n && (t = l[0]);
      }
    }
    return l = St(), l.memoizedState = l.baseState = t, n = {
      pending: null,
      lanes: 0,
      dispatch: null,
      lastRenderedReducer: Bd,
      lastRenderedState: t
    }, l.queue = n, l = ih.bind(
      null,
      ie,
      n
    ), n.dispatch = l, n = Fo(!1), u = uc.bind(
      null,
      ie,
      !1,
      n.queue
    ), n = St(), a = {
      state: t,
      dispatch: null,
      action: e,
      pending: null
    }, n.queue = a, l = Ip.bind(
      null,
      ie,
      a,
      u,
      l
    ), a.dispatch = l, n.memoizedState = e, [t, l, !1];
  }
  function Gd(e) {
    var t = Ze();
    return Kd(t, Ne, e);
  }
  function Kd(e, t, l) {
    if (t = Io(
      e,
      t,
      Bd
    )[0], e = Xi(Gl)[0], typeof t == "object" && t !== null && typeof t.then == "function")
      try {
        var n = Ou(t);
      } catch (o) {
        throw o === wa ? Ui : o;
      }
    else n = t;
    t = Ze();
    var a = t.queue, u = a.dispatch;
    return l !== t.memoizedState && (ie.flags |= 2048, Aa(
      9,
      { destroy: void 0 },
      Wp.bind(null, a, l),
      null
    )), [n, u, e];
  }
  function Wp(e, t) {
    e.action = t;
  }
  function Qd(e) {
    var t = Ze(), l = Ne;
    if (l !== null)
      return Kd(t, l, e);
    Ze(), t = t.memoizedState, l = Ze();
    var n = l.queue.dispatch;
    return l.memoizedState = e, [t, n, !1];
  }
  function Aa(e, t, l, n) {
    return e = { tag: e, create: l, deps: n, inst: t, next: null }, t = ie.updateQueue, t === null && (t = Ki(), ie.updateQueue = t), l = t.lastEffect, l === null ? t.lastEffect = e.next = e : (n = l.next, l.next = e, e.next = n, t.lastEffect = e), e;
  }
  function Xd() {
    return Ze().memoizedState;
  }
  function Zi(e, t, l, n) {
    var a = St();
    ie.flags |= e, a.memoizedState = Aa(
      1 | t,
      { destroy: void 0 },
      l,
      n === void 0 ? null : n
    );
  }
  function Vi(e, t, l, n) {
    var a = Ze();
    n = n === void 0 ? null : n;
    var u = a.memoizedState.inst;
    Ne !== null && n !== null && Qo(n, Ne.memoizedState.deps) ? a.memoizedState = Aa(t, u, l, n) : (ie.flags |= e, a.memoizedState = Aa(
      1 | t,
      u,
      l,
      n
    ));
  }
  function Zd(e, t) {
    Zi(8390656, 8, e, t);
  }
  function ec(e, t) {
    Vi(2048, 8, e, t);
  }
  function Fp(e) {
    ie.flags |= 4;
    var t = ie.updateQueue;
    if (t === null)
      t = Ki(), ie.updateQueue = t, t.events = [e];
    else {
      var l = t.events;
      l === null ? t.events = [e] : l.push(e);
    }
  }
  function Vd(e) {
    var t = Ze().memoizedState;
    return Fp({ ref: t, nextImpl: e }), function() {
      if ((Oe & 2) !== 0) throw Error(c(440));
      return t.impl.apply(void 0, arguments);
    };
  }
  function Jd(e, t) {
    return Vi(4, 2, e, t);
  }
  function $d(e, t) {
    return Vi(4, 4, e, t);
  }
  function Id(e, t) {
    if (typeof t == "function") {
      e = e();
      var l = t(e);
      return function() {
        typeof l == "function" ? l() : t(null);
      };
    }
    if (t != null)
      return e = e(), t.current = e, function() {
        t.current = null;
      };
  }
  function Wd(e, t, l) {
    l = l != null ? l.concat([e]) : null, Vi(4, 4, Id.bind(null, t, e), l);
  }
  function tc() {
  }
  function Fd(e, t) {
    var l = Ze();
    t = t === void 0 ? null : t;
    var n = l.memoizedState;
    return t !== null && Qo(t, n[1]) ? n[0] : (l.memoizedState = [e, t], e);
  }
  function Pd(e, t) {
    var l = Ze();
    t = t === void 0 ? null : t;
    var n = l.memoizedState;
    if (t !== null && Qo(t, n[1]))
      return n[0];
    if (n = e(), Zn) {
      Il(!0);
      try {
        e();
      } finally {
        Il(!1);
      }
    }
    return l.memoizedState = [n, t], n;
  }
  function lc(e, t, l) {
    return l === void 0 || (Yl & 1073741824) !== 0 && (pe & 261930) === 0 ? e.memoizedState = t : (e.memoizedState = l, e = cm(), ie.lanes |= e, mn |= e, l);
  }
  function eh(e, t, l, n) {
    return Ht(l, t) ? l : on.current !== null ? (e = lc(e, l, n), Ht(e, t) || (We = !0), e) : (Yl & 106) === 0 || (Yl & 1073741824) !== 0 && (pe & 261930) === 0 ? (We = !0, e.memoizedState = l) : (e = cm(), ie.lanes |= e, mn |= e, t);
  }
  function th(e, t, l, n, a) {
    var u = ee.p;
    ee.p = u !== 0 && 8 > u ? u : 8;
    var o = X.T, d = {};
    d.types = o !== null ? o.types : null, X.T = d, uc(e, !1, t, l);
    try {
      var p = a(), w = X.S;
      if (w !== null && w(d, p), p !== null && typeof p == "object" && typeof p.then == "function") {
        var z = Vp(
          p,
          n
        );
        _u(
          e,
          t,
          z,
          Yt(e)
        );
      } else
        _u(
          e,
          t,
          n,
          Yt(e)
        );
    } catch (k) {
      _u(
        e,
        t,
        { then: function() {
        }, status: "rejected", reason: k },
        Yt()
      );
    } finally {
      ee.p = u, o !== null && d.types !== null && (o.types = d.types), X.T = o;
    }
  }
  function Pp() {
  }
  function nc(e, t, l, n) {
    if (e.tag !== 5) throw Error(c(476));
    var a = lh(e).queue;
    th(
      e,
      a,
      t,
      yt,
      l === null ? Pp : function() {
        return nh(e), l(n);
      }
    );
  }
  function lh(e) {
    var t = e.memoizedState;
    if (t !== null) return t;
    t = {
      memoizedState: yt,
      baseState: yt,
      baseQueue: null,
      queue: {
        pending: null,
        lanes: 0,
        dispatch: null,
        lastRenderedReducer: Gl,
        lastRenderedState: yt
      },
      next: null
    };
    var l = {};
    return t.next = {
      memoizedState: l,
      baseState: l,
      baseQueue: null,
      queue: {
        pending: null,
        lanes: 0,
        dispatch: null,
        lastRenderedReducer: Gl,
        lastRenderedState: l
      },
      next: null
    }, e.memoizedState = t, e = e.alternate, e !== null && (e.memoizedState = t), t;
  }
  function nh(e) {
    var t = lh(e);
    t.next === null && (t = e.alternate.memoizedState), _u(
      e,
      t.next.queue,
      {},
      Yt()
    );
  }
  function ac() {
    return rt(Za);
  }
  function ah() {
    return Ze().memoizedState;
  }
  function uh() {
    return Ze().memoizedState;
  }
  function ey(e) {
    for (var t = e.return; t !== null; ) {
      switch (t.tag) {
        case 24:
        case 3:
          var l = Yt();
          e = un(l);
          var n = sn(t, e, l);
          n !== null && (kt(n, t, l), bu(n, t, l)), t = { cache: Mo() }, e.payload = t;
          return;
      }
      t = t.return;
    }
  }
  function ty(e, t, l) {
    var n = Yt();
    l = {
      lane: n,
      revertLane: 0,
      gesture: null,
      action: l,
      hasEagerState: !1,
      eagerState: null,
      next: null
    }, Ji(e) ? sh(t, l) : (l = wo(e, t, l, n), l !== null && (kt(l, e, n), oh(l, t, n)));
  }
  function ih(e, t, l) {
    var n = Yt();
    _u(e, t, l, n);
  }
  function _u(e, t, l, n) {
    var a = {
      lane: n,
      revertLane: 0,
      gesture: null,
      action: l,
      hasEagerState: !1,
      eagerState: null,
      next: null
    };
    if (Ji(e)) sh(t, a);
    else {
      var u = e.alternate;
      if (e.lanes === 0 && (u === null || u.lanes === 0) && (u = t.lastRenderedReducer, u !== null))
        try {
          var o = t.lastRenderedState, d = u(o, l);
          if (a.hasEagerState = !0, a.eagerState = d, Ht(d, o))
            return _i(e, t, a, 0), Ce === null && Oi(), !1;
        } catch {
        }
      if (l = wo(e, t, a, n), l !== null)
        return kt(l, e, n), oh(l, t, n), !0;
    }
    return !1;
  }
  function uc(e, t, l, n) {
    if (n = {
      lane: 2,
      revertLane: $c(),
      gesture: null,
      action: n,
      hasEagerState: !1,
      eagerState: null,
      next: null
    }, Ji(e)) {
      if (t) throw Error(c(479));
    } else
      t = wo(
        e,
        l,
        n,
        2
      ), t !== null && kt(t, e, 2);
  }
  function Ji(e) {
    var t = e.alternate;
    return e === ie || t !== null && t === ie;
  }
  function sh(e, t) {
    _a = Yi = !0;
    var l = e.pending;
    l === null ? t.next = t : (t.next = l.next, l.next = t), e.pending = t;
  }
  function oh(e, t, l) {
    if ((l & 4194048) !== 0) {
      var n = t.lanes;
      n &= e.pendingLanes, l |= n, t.lanes = l, cf(e, l);
    }
  }
  var $i = {
    readContext: rt,
    use: Qi,
    useCallback: Ge,
    useContext: Ge,
    useEffect: Ge,
    useImperativeHandle: Ge,
    useLayoutEffect: Ge,
    useInsertionEffect: Ge,
    useMemo: Ge,
    useReducer: Ge,
    useRef: Ge,
    useState: Ge,
    useDebugValue: Ge,
    useDeferredValue: Ge,
    useTransition: Ge,
    useSyncExternalStore: Ge,
    useId: Ge,
    useHostTransitionStatus: Ge,
    useFormState: Ge,
    useActionState: Ge,
    useOptimistic: Ge,
    useMemoCache: Ge,
    useCacheRefresh: Ge,
    useEffectEvent: Ge
  }, ch = {
    readContext: rt,
    use: Qi,
    useCallback: function(e, t) {
      return St().memoizedState = [
        e,
        t === void 0 ? null : t
      ], e;
    },
    useContext: rt,
    useEffect: Zd,
    useImperativeHandle: function(e, t, l) {
      l = l != null ? l.concat([e]) : null, Zi(
        4194308,
        4,
        Id.bind(null, t, e),
        l
      );
    },
    useLayoutEffect: function(e, t) {
      return Zi(4194308, 4, e, t);
    },
    useInsertionEffect: function(e, t) {
      Zi(4, 2, e, t);
    },
    useMemo: function(e, t) {
      var l = St();
      t = t === void 0 ? null : t;
      var n = e();
      if (Zn) {
        Il(!0);
        try {
          e();
        } finally {
          Il(!1);
        }
      }
      return l.memoizedState = [n, t], n;
    },
    useReducer: function(e, t, l) {
      var n = St();
      if (l !== void 0) {
        var a = l(t);
        if (Zn) {
          Il(!0);
          try {
            l(t);
          } finally {
            Il(!1);
          }
        }
      } else a = t;
      return n.memoizedState = n.baseState = a, e = {
        pending: null,
        lanes: 0,
        dispatch: null,
        lastRenderedReducer: e,
        lastRenderedState: a
      }, n.queue = e, e = e.dispatch = ty.bind(
        null,
        ie,
        e
      ), [n.memoizedState, e];
    },
    useRef: function(e) {
      var t = St();
      return e = { current: e }, t.memoizedState = e;
    },
    useState: function(e) {
      e = Fo(e);
      var t = e.queue, l = ih.bind(null, ie, t);
      return t.dispatch = l, [e.memoizedState, l];
    },
    useDebugValue: tc,
    useDeferredValue: function(e, t) {
      var l = St();
      return lc(l, e, t);
    },
    useTransition: function() {
      var e = Fo(!1);
      return e = th.bind(
        null,
        ie,
        e.queue,
        !0,
        !1
      ), St().memoizedState = e, [!1, e];
    },
    useSyncExternalStore: function(e, t, l) {
      var n = ie, a = St();
      if (ce) {
        if (l === void 0)
          throw Error(c(407));
        l = l();
      } else {
        if (l = t(), Ce === null)
          throw Error(c(349));
        (pe & 127) !== 0 || Nd(n, t, l);
      }
      a.memoizedState = l;
      var u = { value: l, getSnapshot: t };
      return a.queue = u, Zd(Md.bind(null, n, u, e), [
        e
      ]), n.flags |= 2048, Aa(
        9,
        { destroy: void 0 },
        kd.bind(
          null,
          n,
          u,
          l,
          t
        ),
        null
      ), l;
    },
    useId: function() {
      var e = St(), t = Ce.identifierPrefix;
      if (ce) {
        var l = Sl, n = bl;
        l = (n & ~(1 << 32 - Dt(n) - 1)).toString(32) + l, t = "_" + t + "R_" + l, l = Gi++, 0 < l && (t += "H" + l.toString(32)), t += "_";
      } else
        l = Jp++, t = "_" + t + "r_" + l.toString(32) + "_";
      return e.memoizedState = t;
    },
    useHostTransitionStatus: ac,
    useFormState: Yd,
    useActionState: Yd,
    useOptimistic: function(e) {
      var t = St();
      t.memoizedState = t.baseState = e;
      var l = {
        pending: null,
        lanes: 0,
        dispatch: null,
        lastRenderedReducer: null,
        lastRenderedState: null
      };
      return t.queue = l, t = uc.bind(
        null,
        ie,
        !0,
        l
      ), l.dispatch = t, [e, t];
    },
    useMemoCache: $o,
    useCacheRefresh: function() {
      return St().memoizedState = ey.bind(
        null,
        ie
      );
    },
    useEffectEvent: function(e) {
      var t = St(), l = { impl: e };
      return t.memoizedState = l, function() {
        if ((Oe & 2) !== 0)
          throw Error(c(440));
        return l.impl.apply(void 0, arguments);
      };
    }
  }, rh = {
    readContext: rt,
    use: Qi,
    useCallback: Fd,
    useContext: rt,
    useEffect: ec,
    useImperativeHandle: Wd,
    useInsertionEffect: Jd,
    useLayoutEffect: $d,
    useMemo: Pd,
    useReducer: Xi,
    useRef: Xd,
    useState: function() {
      return Xi(Gl);
    },
    useDebugValue: tc,
    useDeferredValue: function(e, t) {
      var l = Ze();
      return eh(
        l,
        Ne.memoizedState,
        e,
        t
      );
    },
    useTransition: function() {
      var e = Xi(Gl)[0], t = Ze().memoizedState;
      return [
        typeof e == "boolean" ? e : Ou(e),
        t
      ];
    },
    useSyncExternalStore: Rd,
    useId: ah,
    useHostTransitionStatus: ac,
    useFormState: Gd,
    useActionState: Gd,
    useOptimistic: function(e, t) {
      var l = Ze();
      return Ud(l, Ne, e, t);
    },
    useMemoCache: $o,
    useCacheRefresh: uh,
    useEffectEvent: Vd
  }, ly = {
    readContext: rt,
    use: Qi,
    useCallback: Fd,
    useContext: rt,
    useEffect: ec,
    useImperativeHandle: Wd,
    useInsertionEffect: Jd,
    useLayoutEffect: $d,
    useMemo: Pd,
    useReducer: Wo,
    useRef: Xd,
    useState: function() {
      return Wo(Gl);
    },
    useDebugValue: tc,
    useDeferredValue: function(e, t) {
      var l = Ze();
      return Ne === null ? lc(l, e, t) : eh(
        l,
        Ne.memoizedState,
        e,
        t
      );
    },
    useTransition: function() {
      var e = Wo(Gl)[0], t = Ze().memoizedState;
      return [
        typeof e == "boolean" ? e : Ou(e),
        t
      ];
    },
    useSyncExternalStore: Rd,
    useId: ah,
    useHostTransitionStatus: ac,
    useFormState: Qd,
    useActionState: Qd,
    useOptimistic: function(e, t) {
      var l = Ze();
      return Ne !== null ? Ud(l, Ne, e, t) : (l.baseState = e, [e, l.queue.dispatch]);
    },
    useMemoCache: $o,
    useCacheRefresh: uh,
    useEffectEvent: Vd
  };
  function ic(e, t, l, n) {
    t = e.memoizedState, l = l(n, t), l = l == null ? t : P({}, t, l), e.memoizedState = l, e.lanes === 0 && (e.updateQueue.baseState = l);
  }
  var sc = {
    enqueueSetState: function(e, t, l) {
      e = e._reactInternals;
      var n = Yt(), a = un(n);
      a.payload = t, l != null && (a.callback = l), t = sn(e, a, n), t !== null && (kt(t, e, n), bu(t, e, n));
    },
    enqueueReplaceState: function(e, t, l) {
      e = e._reactInternals;
      var n = Yt(), a = un(n);
      a.tag = 1, a.payload = t, l != null && (a.callback = l), t = sn(e, a, n), t !== null && (kt(t, e, n), bu(t, e, n));
    },
    enqueueForceUpdate: function(e, t) {
      e = e._reactInternals;
      var l = Yt(), n = un(l);
      n.tag = 2, t != null && (n.callback = t), t = sn(e, n, l), t !== null && (kt(t, e, l), bu(t, e, l));
    }
  };
  function fh(e, t, l, n, a, u, o) {
    return e = e.stateNode, typeof e.shouldComponentUpdate == "function" ? e.shouldComponentUpdate(n, u, o) : t.prototype && t.prototype.isPureReactComponent ? !fu(l, n) || !fu(a, u) : !0;
  }
  function dh(e, t, l, n) {
    e = t.state, typeof t.componentWillReceiveProps == "function" && t.componentWillReceiveProps(l, n), typeof t.UNSAFE_componentWillReceiveProps == "function" && t.UNSAFE_componentWillReceiveProps(l, n), t.state !== e && sc.enqueueReplaceState(t, t.state, null);
  }
  function Vn(e, t) {
    var l = t;
    if ("ref" in t) {
      l = {};
      for (var n in t)
        n !== "ref" && (l[n] = t[n]);
    }
    if (e = e.defaultProps) {
      l === t && (l = P({}, l));
      for (var a in e)
        l[a] === void 0 && (l[a] = e[a]);
    }
    return l;
  }
  function hh(e) {
    wi(e);
  }
  function mh(e) {
    console.error(e);
  }
  function gh(e) {
    wi(e);
  }
  function Ii(e, t) {
    try {
      var l = e.onUncaughtError;
      l(t.value, { componentStack: t.stack });
    } catch (n) {
      setTimeout(function() {
        throw n;
      });
    }
  }
  function ph(e, t, l) {
    try {
      var n = e.onCaughtError;
      n(l.value, {
        componentStack: l.stack,
        errorBoundary: t.tag === 1 ? t.stateNode : null
      });
    } catch (a) {
      setTimeout(function() {
        throw a;
      });
    }
  }
  function oc(e, t, l) {
    return l = un(l), l.tag = 3, l.payload = { element: null }, l.callback = function() {
      Ii(e, t);
    }, l;
  }
  function yh(e) {
    return e = un(e), e.tag = 3, e;
  }
  function vh(e, t, l, n) {
    var a = l.type.getDerivedStateFromError;
    if (typeof a == "function") {
      var u = n.value;
      e.payload = function() {
        return a(u);
      }, e.callback = function() {
        ph(t, l, n);
      };
    }
    var o = l.stateNode;
    o !== null && typeof o.componentDidCatch == "function" && (e.callback = function() {
      ph(t, l, n), typeof a != "function" && (gn === null ? gn = /* @__PURE__ */ new Set([this]) : gn.add(this));
      var d = n.stack;
      this.componentDidCatch(n.value, {
        componentStack: d !== null ? d : ""
      });
    });
  }
  function ny(e, t, l, n, a) {
    if (l.flags |= 32768, n !== null && typeof n == "object" && typeof n.then == "function") {
      if (t = l.alternate, t !== null && Ln(
        t,
        l,
        a,
        !0
      ), l = ft.current, l !== null) {
        switch (l.tag) {
          case 31:
          case 13:
          case 19:
            return vt === null ? ys() : l.alternate === null && Ke === 0 && (Ke = 3), l.flags &= -257, l.flags |= 65536, l.lanes = a, n === Hi ? l.flags |= 16384 : (t = l.updateQueue, t === null ? l.updateQueue = /* @__PURE__ */ new Set([n]) : t.add(n), Zc(e, n, a)), !1;
          case 22:
            return l.flags |= 65536, n === Hi ? l.flags |= 16384 : (t = l.updateQueue, t === null ? (t = {
              transitions: null,
              markerInstances: null,
              retryQueue: /* @__PURE__ */ new Set([n])
            }, l.updateQueue = t) : (l = t.retryQueue, l === null ? t.retryQueue = /* @__PURE__ */ new Set([n]) : l.add(n)), Zc(e, n, a)), !1;
        }
        throw Error(c(435, l.tag));
      }
      return Zc(e, n, a), ys(), !1;
    }
    if (ce)
      return t = ft.current, t !== null ? ((t.flags & 65536) === 0 && (t.flags |= 256), t.flags |= 65536, t.lanes = a, n !== zo && (e = Error(c(422), { cause: n }), mu($t(e, l)))) : (n !== zo && (t = Error(c(423), {
        cause: n
      }), mu(
        $t(t, l)
      )), e = e.current.alternate, e.flags |= 65536, a &= -a, e.lanes |= a, n = $t(n, l), a = oc(
        e.stateNode,
        n,
        a
      ), jo(e, a), Ke !== 4 && (Ke = 2)), !1;
    var u = Error(c(520), { cause: n });
    if (u = $t(u, l), Cu === null ? Cu = [u] : Cu.push(u), Ke !== 4 && (Ke = 2), t === null) return !0;
    n = $t(n, l), l = t;
    do {
      switch (l.tag) {
        case 3:
          return l.flags |= 65536, e = a & -a, l.lanes |= e, e = oc(l.stateNode, n, e), jo(l, e), !1;
        case 1:
          if (t = l.type, u = l.stateNode, (l.flags & 128) === 0 && (typeof t.getDerivedStateFromError == "function" || u !== null && typeof u.componentDidCatch == "function" && (gn === null || !gn.has(u))))
            return l.flags |= 65536, a &= -a, l.lanes |= a, a = yh(a), vh(
              a,
              e,
              l,
              n
            ), jo(l, a), !1;
          break;
        case 22:
          if (l.memoizedState !== null)
            return l.flags |= 65536, !1;
      }
      l = l.return;
    } while (l !== null);
    return !1;
  }
  var cc = Error(c(461)), We = !1;
  function et(e, t, l, n) {
    t.child = e === null ? Ed(t, null, l, n) : Xn(
      t,
      e.child,
      l,
      n
    );
  }
  function bh(e, t, l, n, a) {
    l = l.render;
    var u = t.ref;
    if ("ref" in n) {
      var o = {};
      for (var d in n)
        d !== "ref" && (o[d] = n[d]);
    } else o = n;
    return Bn(t), n = Xo(
      e,
      t,
      l,
      o,
      u,
      a
    ), d = Zo(), e !== null && !We ? (Vo(e, t, a), Kl(e, t, a)) : (ce && d && Ri(t), t.flags |= 1, et(e, t, n, a), t.child);
  }
  function Sh(e, t, l, n, a) {
    if (e === null) {
      var u = l.type;
      return typeof u == "function" && !Oo(u) && u.defaultProps === void 0 && l.compare === null ? (t.tag = 15, t.type = u, Th(
        e,
        t,
        u,
        n,
        a
      )) : (e = Ai(
        l.type,
        null,
        n,
        t,
        t.mode,
        a
      ), e.ref = t.ref, e.return = t, t.child = e);
    }
    if (u = e.child, !yc(e, a)) {
      var o = u.memoizedProps;
      if (l = l.compare, l = l !== null ? l : fu, l(o, n) && e.ref === t.ref)
        return Kl(e, t, a);
    }
    return t.flags |= 1, e = ql(u, n), e.ref = t.ref, e.return = t, t.child = e;
  }
  function Th(e, t, l, n, a) {
    if (e !== null) {
      var u = e.memoizedProps;
      if (fu(u, n) && e.ref === t.ref)
        if (We = !1, t.pendingProps = n = u, yc(e, a))
          (e.flags & 131072) !== 0 && (We = !0);
        else
          return t.lanes = e.lanes, Kl(e, t, a);
    }
    return rc(
      e,
      t,
      l,
      n,
      a
    );
  }
  function Eh(e, t, l, n) {
    var a = n.children, u = e !== null ? e.memoizedState : null;
    if (e === null && t.stateNode === null && (t.stateNode = {
      _visibility: 1,
      _pendingMarkers: null,
      _retryCache: null,
      _transitions: null
    }), n.mode === "hidden") {
      if ((t.flags & 128) !== 0) {
        if (u = u !== null ? u.baseLanes | l : l, e !== null) {
          for (n = t.child = e.child, a = 0; n !== null; )
            a = a | n.lanes | n.childLanes, n = n.sibling;
          n = a & ~u;
        } else n = 0, t.child = null;
        return wh(
          e,
          t,
          u,
          l,
          n
        );
      }
      if ((l & 536870912) !== 0)
        t.memoizedState = { baseLanes: 0, cachePool: null }, e !== null && Di(
          t,
          u !== null ? u.cachePool : null
        ), u !== null ? _d(t, u) : Bo(), xd(t);
      else
        return n = t.lanes = 536870912, wh(
          e,
          t,
          u !== null ? u.baseLanes | l : l,
          l,
          n
        );
    } else
      u !== null ? (Di(t, u.cachePool), _d(t, u), rn(), t.memoizedState = null) : (e !== null && Di(t, null), Bo(), rn());
    return et(e, t, a, l), t.child;
  }
  function xu(e, t) {
    return e !== null && e.tag === 22 || t.stateNode !== null || (t.stateNode = {
      _visibility: 1,
      _pendingMarkers: null,
      _retryCache: null,
      _transitions: null
    }), t.sibling;
  }
  function wh(e, t, l, n, a) {
    var u = Do();
    return u = u === null ? null : { parent: $e._currentValue, pool: u }, t.memoizedState = {
      baseLanes: l,
      cachePool: u
    }, e !== null && Di(t, null), Bo(), xd(t), e !== null && Ln(e, t, n, !0), t.childLanes = a, null;
  }
  function Wi(e, t) {
    return t = Fi(
      { mode: t.mode, children: t.children },
      e.mode
    ), t.ref = e.ref, e.child = t, t.return = e, t;
  }
  function Oh(e, t, l) {
    return Xn(t, e.child, null, l), e = Wi(t, t.pendingProps), e.flags |= 2, qt(t), t.memoizedState = null, e;
  }
  function ay(e, t, l) {
    var n = t.pendingProps, a = (t.flags & 128) !== 0;
    if (t.flags &= -129, e === null) {
      if (ce) {
        if (n.mode === "hidden")
          return e = Wi(t, n), t.lanes = 536870912, e.memoizedState = { baseLanes: 0, cachePool: null }, xu(null, e);
        if (Go(t), (e = Ue) ? (e = Im(
          e,
          Ft
        ), e = e !== null && e.data === "&" ? e : null, e !== null && (t.memoizedState = {
          dehydrated: e,
          treeContext: Pl !== null ? { id: bl, overflow: Sl } : null,
          retryLane: 536870912,
          hydrationErrors: null
        }, l = sd(e), l.return = t, t.child = l, ut = t, Ue = null)) : e = null, e === null) throw tn(t);
        return t.lanes = 536870912, null;
      }
      return Wi(t, n);
    }
    var u = e.memoizedState;
    if (u !== null) {
      var o = u.dehydrated;
      if (Go(t), a)
        if (t.flags & 256)
          t.flags &= -257, t = Oh(
            e,
            t,
            l
          );
        else if (t.memoizedState !== null)
          t.child = e.child, t.flags |= 128, t = null;
        else throw Error(c(558));
      else if (We || Ln(e, t, l, !1), a = (l & e.childLanes) !== 0, We || a) {
        if (on.current === null) {
          if (n = Ce, n !== null && (o = rf(n, l), o !== 0 && o !== u.retryLane))
            throw u.retryLane = o, Un(e, o), kt(n, e, o), cc;
          ys();
        }
        t = Oh(
          e,
          t,
          l
        );
      } else
        e = u.treeContext, Ue = el(o.nextSibling), ut = t, ce = !0, en = null, Ft = !1, e !== null && rd(t, e), t = Wi(t, n), t.flags |= 134221824;
      return t;
    }
    return e = ql(e.child, {
      mode: n.mode,
      children: n.children
    }), e.ref = t.ref, t.child = e, e.return = t, e;
  }
  function za(e, t) {
    var l = t.ref;
    if (l === null)
      e !== null && e.ref !== null && (t.flags |= 4194816);
    else {
      if (typeof l != "function" && typeof l != "object")
        throw Error(c(284));
      (e === null || e.ref !== l) && (t.flags |= 4194816);
    }
  }
  function rc(e, t, l, n, a) {
    return Bn(t), l = Xo(
      e,
      t,
      l,
      n,
      void 0,
      a
    ), n = Zo(), e !== null && !We ? (Vo(e, t, a), Kl(e, t, a)) : (ce && n && Ri(t), t.flags |= 1, et(e, t, l, a), t.child);
  }
  function _h(e, t, l, n, a, u) {
    return Bn(t), t.updateQueue = null, l = zd(
      t,
      n,
      l,
      a
    ), Ad(e), n = Zo(), e !== null && !We ? (Vo(e, t, u), Kl(e, t, u)) : (ce && n && Ri(t), t.flags |= 1, et(e, t, l, u), t.child);
  }
  function xh(e, t, l, n, a) {
    if (Bn(t), t.stateNode === null) {
      var u = va, o = l.contextType;
      typeof o == "object" && o !== null && (u = rt(o)), u = new l(n, u), t.memoizedState = u.state !== null && u.state !== void 0 ? u.state : null, u.updater = sc, t.stateNode = u, u._reactInternals = t, u = t.stateNode, u.props = n, u.state = t.memoizedState, u.refs = {}, Ho(t), o = l.contextType, u.context = typeof o == "object" && o !== null ? rt(o) : va, u.state = t.memoizedState, o = l.getDerivedStateFromProps, typeof o == "function" && (ic(
        t,
        l,
        o,
        n
      ), u.state = t.memoizedState), typeof l.getDerivedStateFromProps == "function" || typeof u.getSnapshotBeforeUpdate == "function" || typeof u.UNSAFE_componentWillMount != "function" && typeof u.componentWillMount != "function" || (o = u.state, typeof u.componentWillMount == "function" && u.componentWillMount(), typeof u.UNSAFE_componentWillMount == "function" && u.UNSAFE_componentWillMount(), o !== u.state && sc.enqueueReplaceState(u, u.state, null), Tu(t, n, u, a), Su(), u.state = t.memoizedState), typeof u.componentDidMount == "function" && (t.flags |= 4194308), n = !0;
    } else if (e === null) {
      u = t.stateNode;
      var d = t.memoizedProps, p = Vn(l, d);
      u.props = p;
      var w = u.context, z = l.contextType;
      o = va, typeof z == "object" && z !== null && (o = rt(z));
      var k = l.getDerivedStateFromProps;
      z = typeof k == "function" || typeof u.getSnapshotBeforeUpdate == "function", d = t.pendingProps !== d, z || typeof u.UNSAFE_componentWillReceiveProps != "function" && typeof u.componentWillReceiveProps != "function" || (d || w !== o) && dh(
        t,
        u,
        n,
        o
      ), an = !1;
      var S = t.memoizedState;
      u.state = S, Tu(t, n, u, a), Su(), w = t.memoizedState, d || S !== w || an ? (typeof k == "function" && (ic(
        t,
        l,
        k,
        n
      ), w = t.memoizedState), (p = an || fh(
        t,
        l,
        p,
        n,
        S,
        w,
        o
      )) ? (z || typeof u.UNSAFE_componentWillMount != "function" && typeof u.componentWillMount != "function" || (typeof u.componentWillMount == "function" && u.componentWillMount(), typeof u.UNSAFE_componentWillMount == "function" && u.UNSAFE_componentWillMount()), typeof u.componentDidMount == "function" && (t.flags |= 4194308)) : (typeof u.componentDidMount == "function" && (t.flags |= 4194308), t.memoizedProps = n, t.memoizedState = w), u.props = n, u.state = w, u.context = o, n = p) : (typeof u.componentDidMount == "function" && (t.flags |= 4194308), n = !1);
    } else {
      u = t.stateNode, qo(e, t), o = t.memoizedProps, z = Vn(l, o), u.props = z, k = t.pendingProps, S = u.context, w = l.contextType, p = va, typeof w == "object" && w !== null && (p = rt(w)), d = l.getDerivedStateFromProps, (w = typeof d == "function" || typeof u.getSnapshotBeforeUpdate == "function") || typeof u.UNSAFE_componentWillReceiveProps != "function" && typeof u.componentWillReceiveProps != "function" || (o !== k || S !== p) && dh(
        t,
        u,
        n,
        p
      ), an = !1, S = t.memoizedState, u.state = S, Tu(t, n, u, a), Su();
      var x = t.memoizedState;
      o !== k || S !== x || an || e !== null && e.dependencies !== null && Mi(e.dependencies) ? (typeof d == "function" && (ic(
        t,
        l,
        d,
        n
      ), x = t.memoizedState), (z = an || fh(
        t,
        l,
        z,
        n,
        S,
        x,
        p
      ) || e !== null && e.dependencies !== null && Mi(e.dependencies)) ? (w || typeof u.UNSAFE_componentWillUpdate != "function" && typeof u.componentWillUpdate != "function" || (typeof u.componentWillUpdate == "function" && u.componentWillUpdate(n, x, p), typeof u.UNSAFE_componentWillUpdate == "function" && u.UNSAFE_componentWillUpdate(
        n,
        x,
        p
      )), typeof u.componentDidUpdate == "function" && (t.flags |= 4), typeof u.getSnapshotBeforeUpdate == "function" && (t.flags |= 1024)) : (typeof u.componentDidUpdate != "function" || o === e.memoizedProps && S === e.memoizedState || (t.flags |= 4), typeof u.getSnapshotBeforeUpdate != "function" || o === e.memoizedProps && S === e.memoizedState || (t.flags |= 1024), t.memoizedProps = n, t.memoizedState = x), u.props = n, u.state = x, u.context = p, n = z) : (typeof u.componentDidUpdate != "function" || o === e.memoizedProps && S === e.memoizedState || (t.flags |= 4), typeof u.getSnapshotBeforeUpdate != "function" || o === e.memoizedProps && S === e.memoizedState || (t.flags |= 1024), n = !1);
    }
    return u = n, za(e, t), n = (t.flags & 128) !== 0, u || n ? (u = t.stateNode, l = n && typeof l.getDerivedStateFromError != "function" ? null : u.render(), t.flags |= 1, e !== null && n ? (t.child = Xn(
      t,
      e.child,
      null,
      a
    ), t.child = Xn(
      t,
      null,
      l,
      a
    )) : et(e, t, l, a), t.memoizedState = u.state, e = t.child) : e = Kl(
      e,
      t,
      a
    ), e;
  }
  function Ah(e, t, l, n) {
    return qn(), t.flags |= 256, et(e, t, l, n), t.child;
  }
  var fc = {
    dehydrated: null,
    treeContext: null,
    retryLane: 0,
    hydrationErrors: null
  };
  function dc(e) {
    return { baseLanes: e, cachePool: pd() };
  }
  function hc(e, t, l) {
    return e = e !== null ? e.childLanes & ~l : 0, t && (e |= Bt), e;
  }
  function zh(e, t, l) {
    var n = t.pendingProps, a = !1, u = (t.flags & 128) !== 0, o;
    if ((o = u) || (o = e !== null && e.memoizedState === null ? !1 : (dt.current & 2) !== 0), o && (a = !0, t.flags &= -129), o = (t.flags & 32) !== 0, t.flags &= -33, e === null) {
      if (ce) {
        if (a ? cn(t) : rn(), (e = Ue) ? (e = Im(
          e,
          Ft
        ), e = e !== null && e.data !== "&" ? e : null, e !== null && (t.memoizedState = {
          dehydrated: e,
          treeContext: Pl !== null ? { id: bl, overflow: Sl } : null,
          retryLane: 536870912,
          hydrationErrors: null
        }, l = sd(e), l.return = t, t.child = l, ut = t, Ue = null)) : e = null, e === null) throw tn(t);
        return dr(e) ? t.lanes = 32 : t.lanes = 536870912, null;
      }
      return u = n.children, n = n.fallback, a ? (rn(), a = t.mode, u = Fi(
        { mode: "hidden", children: u },
        a
      ), n = Hn(
        n,
        a,
        l,
        null
      ), u.return = t, n.return = t, u.sibling = n, t.child = u, n = t.child, n.memoizedState = dc(l), n.childLanes = hc(
        e,
        o,
        l
      ), t.memoizedState = fc, xu(null, n)) : (cn(t), mc(t, u));
    }
    var d = e.memoizedState;
    if (d !== null) {
      var p = d.dehydrated;
      if (p !== null)
        return uy(
          e,
          t,
          u,
          o,
          n,
          p,
          d,
          l
        );
    }
    return a ? (rn(), a = n.fallback, u = t.mode, d = e.child, p = d.sibling, n = ql(d, {
      mode: "hidden",
      children: n.children
    }), n.subtreeFlags = d.subtreeFlags & 1206910976, p !== null ? a = ql(p, a) : (a = Hn(
      a,
      u,
      l,
      null
    ), a.flags |= 2), a.return = t, n.return = t, n.sibling = a, t.child = n, xu(null, n), n = t.child, a = e.child.memoizedState, a === null ? a = dc(l) : (u = a.cachePool, u !== null ? (d = $e._currentValue, u = u.parent !== d ? { parent: d, pool: d } : u) : u = pd(), a = {
      baseLanes: a.baseLanes | l,
      cachePool: u
    }), n.memoizedState = a, n.childLanes = hc(
      e,
      o,
      l
    ), t.memoizedState = fc, xu(e.child, n)) : (cn(t), l = e.child, e = l.sibling, l = ql(l, {
      mode: "visible",
      children: n.children
    }), l.return = t, l.sibling = null, e !== null && (o = t.deletions, o === null ? (t.deletions = [e], t.flags |= 16) : o.push(e)), t.child = l, t.memoizedState = null, l);
  }
  function mc(e, t) {
    return t = Fi(
      { mode: "visible", children: t },
      e.mode
    ), t.return = e, e.child = t;
  }
  function Fi(e, t) {
    return e = At(22, e, null, t), e.lanes = 0, e;
  }
  function Pi(e, t, l) {
    return Xn(t, e.child, null, l), e = mc(
      t,
      t.pendingProps.children
    ), e.flags |= 2, t.memoizedState = null, e;
  }
  function uy(e, t, l, n, a, u, o, d) {
    if (l)
      return t.flags & 256 ? (cn(t), t.flags &= -257, Pi(
        e,
        t,
        d
      )) : t.memoizedState !== null ? (rn(), t.child = e.child, t.flags |= 128, null) : (rn(), u = a.fallback, o = t.mode, a = Fi(
        { mode: "visible", children: a.children },
        o
      ), u = Hn(
        u,
        o,
        d,
        null
      ), u.flags |= 2, a.return = t, u.return = t, a.sibling = u, t.child = a, Xn(t, e.child, null, d), a = t.child, a.memoizedState = dc(d), a.childLanes = hc(
        e,
        n,
        d
      ), t.memoizedState = fc, xu(null, a));
    if (cn(t), dr(u)) {
      if (n = u.nextSibling && u.nextSibling.dataset, n) var p = n.dgst;
      return n = p, n !== "" && (a = Error(c(419)), a.stack = "", a.digest = n, mu({ value: a, source: null, stack: null })), Pi(
        e,
        t,
        d
      );
    }
    if (We || Ln(e, t, d, !1), n = (d & e.childLanes) !== 0, We || n) {
      if (on.current !== null)
        return Pi(
          e,
          t,
          d
        );
      if (n = Ce, n !== null && (a = rf(
        n,
        d
      ), a !== 0 && a !== o.retryLane))
        throw o.retryLane = a, Un(e, a), kt(n, e, a), cc;
      return fr(u) || ys(), Pi(
        e,
        t,
        d
      );
    }
    return fr(u) ? (t.flags |= 192, t.child = e.child, null) : (e = o.treeContext, Ue = el(u.nextSibling), ut = t, ce = !0, en = null, Ft = !1, e !== null && rd(t, e), t = mc(
      t,
      a.children
    ), t.flags |= 134221824, t);
  }
  function Rh(e, t, l) {
    e.lanes |= t;
    var n = e.alternate;
    n !== null && (n.lanes |= t), ki(e.return, t, l);
  }
  function Nh(e) {
    for (var t = null; e !== null; ) {
      var l = e.alternate;
      l !== null && Bi(l) === null && (t = e), e = e.sibling;
    }
    return t;
  }
  function es(e, t, l, n, a, u) {
    var o = e.memoizedState;
    o === null ? e.memoizedState = {
      isBackwards: t,
      rendering: null,
      renderingStartTime: 0,
      last: n,
      tail: l,
      tailMode: a,
      treeForkCount: u
    } : (o.isBackwards = t, o.rendering = null, o.renderingStartTime = 0, o.last = n, o.tail = l, o.tailMode = a, o.treeForkCount = u);
  }
  function gc(e) {
    var t = e.child;
    for (e.child = null; t !== null; ) {
      var l = t.sibling;
      t.sibling = e.child, e.child = t, t = l;
    }
  }
  function pc(e, t, l) {
    var n = t.pendingProps, a = n.revealOrder, u = n.tail;
    n = n.children;
    var o = dt.current;
    if (t.flags & 128)
      return Eu(t, o), null;
    var d = (o & 2) !== 0;
    if (d ? (o = o & 1 | 2, t.flags |= 128) : o &= 1, Eu(t, o), a === "backwards" && e !== null ? (gc(e), et(e, t, n, l), gc(e)) : et(e, t, n, l), n = ce ? hu : 0, !d && e !== null && (e.flags & 128) !== 0)
      e: for (e = t.child; e !== null; ) {
        if (e.tag === 13)
          e.memoizedState !== null && Rh(e, l, t);
        else if (e.tag === 19)
          Rh(e, l, t);
        else if (e.child !== null) {
          e.child.return = e, e = e.child;
          continue;
        }
        if (e === t) break e;
        for (; e.sibling === null; ) {
          if (e.return === null || e.return === t)
            break e;
          e = e.return;
        }
        e.sibling.return = e.return, e = e.sibling;
      }
    switch (a) {
      case "backwards":
        l = Nh(t.child), l === null ? (a = t.child, t.child = null) : (a = l.sibling, l.sibling = null, gc(t)), es(
          t,
          !0,
          a,
          null,
          u,
          n
        );
        break;
      case "unstable_legacy-backwards":
        for (l = null, a = t.child, t.child = null; a !== null; ) {
          if (e = a.alternate, e !== null && Bi(e) === null) {
            t.child = a;
            break;
          }
          e = a.sibling, a.sibling = l, l = a, a = e;
        }
        es(
          t,
          !0,
          l,
          null,
          u,
          n
        );
        break;
      case "together":
        es(
          t,
          !1,
          null,
          null,
          void 0,
          n
        );
        break;
      case "independent":
        t.memoizedState = null;
        break;
      default:
        l = Nh(t.child), l === null ? (a = t.child, t.child = null) : (a = l.sibling, l.sibling = null), es(
          t,
          !1,
          a,
          l,
          u,
          n
        );
    }
    return t.child;
  }
  function kh(e, t, l) {
    var n = t.pendingProps;
    return ln(t, t.type, n.value), et(e, t, n.children, l), t.child;
  }
  function Kl(e, t, l) {
    if (e !== null && (t.dependencies = e.dependencies), mn |= t.lanes, (l & t.childLanes) === 0)
      if (e !== null) {
        if (Ln(
          e,
          t,
          l,
          !1
        ), (l & t.childLanes) === 0)
          return null;
      } else return null;
    if (e !== null && t.child !== e.child)
      throw Error(c(153));
    if (t.child !== null) {
      for (e = t.child, l = ql(e, e.pendingProps), t.child = l, l.return = t; e.sibling !== null; )
        e = e.sibling, l = l.sibling = ql(e, e.pendingProps), l.return = t;
      l.sibling = null;
    }
    return t.child;
  }
  function yc(e, t) {
    return (e.lanes & t) !== 0 ? !0 : (e = e.dependencies, !!(e !== null && Mi(e)));
  }
  function iy(e, t, l) {
    switch (t.tag) {
      case 3:
        An(t, t.stateNode.containerInfo), ln(t, $e, e.memoizedState.cache), qn();
        break;
      case 27:
      case 5:
        ua(t);
        break;
      case 4:
        An(t, t.stateNode.containerInfo);
        break;
      case 10:
        ln(
          t,
          t.type,
          t.memoizedProps.value
        );
        break;
      case 31:
        if (t.memoizedState !== null)
          return t.flags |= 128, Go(t), null;
        break;
      case 13:
        var n = t.memoizedState;
        if (n !== null) {
          if (n.dehydrated !== null)
            return cn(t), t.flags |= 128, null;
          n = Ln(
            e,
            t,
            l,
            !1
          );
          var a = t.child.childLanes;
          return n || (l & a) !== 0 ? zh(e, t, l) : (cn(t), e = Kl(
            e,
            t,
            l
          ), e !== null ? e.sibling : null);
        }
        cn(t);
        break;
      case 19:
        if (t.flags & 128)
          return pc(
            e,
            t,
            l
          );
        if (a = (e.flags & 128) !== 0, n = (l & t.childLanes) !== 0, n || (Ln(
          e,
          t,
          l,
          !1
        ), n = (l & t.childLanes) !== 0), a) {
          if (n)
            return pc(
              e,
              t,
              l
            );
          t.flags |= 128;
        }
        if (a = t.memoizedState, a !== null && (a.rendering = null, a.tail = null, a.lastEffect = null), Eu(t, dt.current), n) break;
        return null;
      case 22:
        return t.lanes = 0, Eh(
          e,
          t,
          l,
          t.pendingProps
        );
      case 24:
        ln(t, $e, e.memoizedState.cache);
    }
    return Kl(e, t, l);
  }
  function Mh(e, t, l) {
    if (e !== null)
      if (e.memoizedProps !== t.pendingProps)
        We = !0;
      else {
        if (!yc(e, l) && (t.flags & 128) === 0)
          return We = !1, iy(
            e,
            t,
            l
          );
        We = (e.flags & 131072) !== 0;
      }
    else
      We = !1, ce && (t.flags & 1048576) !== 0 && cd(t, hu, t.index);
    switch (t.lanes = 0, t.tag) {
      case 16:
        e: {
          var n = t.pendingProps;
          if (e = Kn(t.elementType), t.type = e, typeof e == "function")
            Oo(e) ? (n = Vn(e, n), t.tag = 1, t = xh(
              null,
              t,
              e,
              n,
              l
            )) : (t.tag = 0, t = rc(
              null,
              t,
              e,
              n,
              l
            ));
          else {
            if (e != null) {
              var a = e.$$typeof;
              if (a === B) {
                t.tag = 11, t = bh(
                  null,
                  t,
                  e,
                  n,
                  l
                );
                break e;
              } else if (a === Te) {
                t.tag = 14, t = Sh(
                  null,
                  t,
                  e,
                  n,
                  l
                );
                break e;
              } else if (a === je) {
                t.tag = 10, t.type = e, t = kh(
                  null,
                  t,
                  l
                );
                break e;
              }
            }
            throw t = ge(e) || e, Error(c(306, t, ""));
          }
        }
        return t;
      case 0:
        return rc(
          e,
          t,
          t.type,
          t.pendingProps,
          l
        );
      case 1:
        return n = t.type, a = Vn(
          n,
          t.pendingProps
        ), xh(
          e,
          t,
          n,
          a,
          l
        );
      case 3:
        e: {
          if (An(
            t,
            t.stateNode.containerInfo
          ), e === null) throw Error(c(387));
          n = t.pendingProps;
          var u = t.memoizedState;
          a = u.element, qo(e, t), Tu(t, n, null, l);
          var o = t.memoizedState;
          if (n = o.cache, ln(t, $e, n), n !== u.cache && ko(
            t,
            [$e],
            l,
            !0
          ), Su(), n = o.element, u.isDehydrated)
            if (u = {
              element: n,
              isDehydrated: !1,
              cache: o.cache
            }, t.updateQueue.baseState = u, t.memoizedState = u, t.flags & 256) {
              t = Ah(
                e,
                t,
                n,
                l
              );
              break e;
            } else if (n !== a) {
              a = $t(
                Error(c(424)),
                t
              ), mu(a), t = Ah(
                e,
                t,
                n,
                l
              );
              break e;
            } else
              for (e = t.stateNode.containerInfo, e.nodeType === 9 ? e = e.body : e = e.nodeName === "HTML" ? e.ownerDocument.body : e, Ue = el(e.firstChild), ut = t, ce = !0, en = null, Ft = !0, l = Ed(
                t,
                null,
                n,
                l
              ), t.child = l; l; )
                l.flags = l.flags & -3 | 134221824, l = l.sibling;
          else {
            if (qn(), n === a) {
              t = Kl(
                e,
                t,
                l
              );
              break e;
            }
            et(e, t, n, l);
          }
          t = t.child;
        }
        return t;
      case 26:
        return za(e, t), e === null ? (l = ng(
          t.type,
          null,
          t.pendingProps,
          null
        )) ? t.memoizedState = l : ce || (t.stateNode = Hm(
          t.type,
          t.pendingProps,
          Xt.current,
          t
        )) : t.memoizedState = ng(
          t.type,
          e.memoizedProps,
          t.pendingProps,
          e.memoizedState
        ), null;
      case 27:
        return ua(t), e === null && ce && (n = t.stateNode = Pm(
          t.type,
          t.pendingProps,
          Xt.current
        ), ut = t, Ft = !0, a = Ue, vn(t.type) ? (hr = a, Ue = el(n.firstChild)) : Ue = a), et(
          e,
          t,
          t.pendingProps.children,
          l
        ), za(e, t), e === null && (t.flags |= 4194304), t.child;
      case 5:
        return e === null && ce && ((a = n = Ue) && (n = ev(
          n,
          t.type,
          t.pendingProps,
          Ft
        ), n !== null ? (t.stateNode = n, ut = t, Ue = el(n.firstChild), Ft = !1, a = !0) : a = !1), a || tn(t)), ua(t), a = t.type, u = t.pendingProps, o = e !== null ? e.memoizedProps : null, n = u.children, ar(a, u) ? n = null : o !== null && ar(a, o) && (t.flags |= 32), t.memoizedState !== null && (a = Xo(
          e,
          t,
          $p,
          null,
          null,
          l
        ), Za._currentValue = a), za(e, t), et(e, t, n, l), t.child;
      case 6:
        return e === null && ce && ((e = l = Ue) && (l = tv(
          l,
          t.pendingProps,
          Ft
        ), l !== null ? (t.stateNode = l, ut = t, Ue = null, e = !0) : e = !1), e || tn(t)), null;
      case 13:
        return zh(e, t, l);
      case 4:
        return An(
          t,
          t.stateNode.containerInfo
        ), n = t.pendingProps, e === null ? t.child = Xn(
          t,
          null,
          n,
          l
        ) : et(e, t, n, l), t.child;
      case 11:
        return bh(
          e,
          t,
          t.type,
          t.pendingProps,
          l
        );
      case 7:
        return n = t.pendingProps, za(e, t), et(e, t, n, l), t.child;
      case 8:
        return et(
          e,
          t,
          t.pendingProps.children,
          l
        ), t.child;
      case 12:
        return et(
          e,
          t,
          t.pendingProps.children,
          l
        ), t.child;
      case 10:
        return kh(e, t, l);
      case 9:
        return a = t.type._context, n = t.pendingProps.children, Bn(t), a = rt(a), n = n(a), t.flags |= 1, et(e, t, n, l), t.child;
      case 14:
        return Sh(
          e,
          t,
          t.type,
          t.pendingProps,
          l
        );
      case 15:
        return Th(
          e,
          t,
          t.type,
          t.pendingProps,
          l
        );
      case 19:
        return pc(e, t, l);
      case 31:
        return ay(e, t, l);
      case 22:
        return Eh(
          e,
          t,
          l,
          t.pendingProps
        );
      case 24:
        return Bn(t), n = rt($e), e === null ? (a = Do(), a === null && (a = Ce, u = Mo(), a.pooledCache = u, u.refCount++, u !== null && (a.pooledCacheLanes |= l), a = u), t.memoizedState = { parent: n, cache: a }, Ho(t), ln(t, $e, a)) : ((e.lanes & l) !== 0 && (qo(e, t), Tu(t, null, null, l), Su()), a = e.memoizedState, u = t.memoizedState, a.parent !== n ? (a = { parent: n, cache: n }, t.memoizedState = a, t.lanes === 0 && (t.memoizedState = t.updateQueue.baseState = a), ln(t, $e, n)) : (n = u.cache, ln(t, $e, n), n !== a.cache && ko(
          t,
          [$e],
          l,
          !0
        ))), et(
          e,
          t,
          t.pendingProps.children,
          l
        ), t.child;
      case 30:
        return t.stateNode === null && (t.stateNode = {
          autoName: null,
          paired: null,
          clones: null,
          ref: null
        }), n = t.pendingProps, n.name != null && n.name !== "auto" ? t.flags |= e === null ? 18882560 : 18874368 : ce && Ri(t), e !== null && e.memoizedProps.name !== n.name ? t.flags |= 4194816 : za(e, t), et(e, t, n.children, l), t.child;
      case 29:
        throw t.pendingProps;
    }
    throw Error(c(156, t.tag));
  }
  function Ql(e) {
    e.flags |= 4;
  }
  function vc(e, t, l, n, a) {
    var u;
    if ((u = (e.mode & 32) !== 0) && (u = l === null ? sg(t, n) : sg(t, n) && (n.src !== l.src || n.srcSet !== l.srcSet)), u) {
      if (e.flags |= 16777216, (a & 335544128) === a)
        if (e.stateNode.complete) e.flags |= 8192;
        else if (hm()) e.flags |= 8192;
        else
          throw Qn = Hi, Uo;
    } else e.flags &= -16777217;
  }
  function Ch(e, t) {
    if (t.type !== "stylesheet" || (t.state.loading & 4) !== 0)
      e.flags &= -16777217;
    else if (e.flags |= 16777216, !og(t))
      if (hm()) e.flags |= 8192;
      else
        throw Qn = Hi, Uo;
  }
  function ts(e, t) {
    t !== null && (e.flags |= 4), e.flags & 16384 && (t = e.tag !== 22 ? sf() : 536870912, e.lanes |= t, Ca |= t);
  }
  function Au(e, t) {
    if (!ce)
      switch (e.tailMode) {
        case "visible":
          break;
        case "collapsed":
          for (var l = e.tail, n = null; l !== null; )
            l.alternate !== null && (n = l), l = l.sibling;
          n === null ? t || e.tail === null ? e.tail = null : e.tail.sibling = null : n.sibling = null;
          break;
        default:
          for (t = e.tail, l = null; t !== null; )
            t.alternate !== null && (l = t), t = t.sibling;
          l === null ? e.tail = null : l.sibling = null;
      }
  }
  function He(e) {
    var t = e.alternate !== null && e.alternate.child === e.child, l = 0, n = 0;
    if (t)
      for (var a = e.child; a !== null; )
        l |= a.lanes | a.childLanes, n |= a.subtreeFlags & 1206910976, n |= a.flags & 1206910976, a.return = e, a = a.sibling;
    else
      for (a = e.child; a !== null; )
        l |= a.lanes | a.childLanes, n |= a.subtreeFlags, n |= a.flags, a.return = e, a = a.sibling;
    return e.subtreeFlags |= n, e.childLanes = l, t;
  }
  function sy(e, t, l) {
    var n = t.pendingProps;
    switch (Ao(t), t.tag) {
      case 16:
      case 15:
      case 0:
      case 11:
      case 7:
      case 8:
      case 12:
      case 9:
      case 14:
        return He(t), null;
      case 1:
        return He(t), null;
      case 3:
        return l = t.stateNode, n = null, e !== null && (n = e.memoizedState.cache), t.memoizedState.cache !== n && (t.flags |= 2048), Bl($e), gl(), l.pendingContext && (l.context = l.pendingContext, l.pendingContext = null), (e === null || e.child === null) && (Ta(t) ? Ql(t) : e === null || e.memoizedState.isDehydrated && (t.flags & 256) === 0 || (t.flags |= 1024, Ro())), He(t), null;
      case 26:
        var a = t.type, u = t.memoizedState;
        return e === null ? (Ql(t), u !== null ? (He(t), Ch(t, u)) : (He(t), vc(
          t,
          a,
          null,
          n,
          l
        ))) : u ? u !== e.memoizedState ? (Ql(t), He(t), Ch(t, u)) : (He(t), t.flags &= -16777217) : (e = e.memoizedProps, e !== n && Ql(t), He(t), vc(
          t,
          a,
          e,
          n,
          l
        )), null;
      case 27:
        if (zn(t), l = Xt.current, a = t.type, e !== null && t.stateNode != null)
          e.memoizedProps !== n && Ql(t);
        else {
          if (!n) {
            if (t.stateNode === null)
              throw Error(c(166));
            return He(t), t.subtreeFlags &= -33554433, null;
          }
          e = Mt.current, Ta(t) ? fd(t) : (e = Pm(a, n, l), t.stateNode = e, Ql(t));
        }
        return He(t), t.subtreeFlags &= -33554433, null;
      case 5:
        if (zn(t), a = t.type, e !== null && t.stateNode != null)
          e.memoizedProps !== n && Ql(t);
        else {
          if (!n) {
            if (t.stateNode === null)
              throw Error(c(166));
            return He(t), t.subtreeFlags &= -33554433, null;
          }
          if (u = Mt.current, Ta(t))
            fd(t);
          else {
            var o = ju(
              Xt.current
            );
            switch (u) {
              case 1:
                u = o.createElementNS(
                  "http://www.w3.org/2000/svg",
                  a
                );
                break;
              case 2:
                u = o.createElementNS(
                  "http://www.w3.org/1998/Math/MathML",
                  a
                );
                break;
              default:
                switch (a) {
                  case "svg":
                    u = o.createElementNS(
                      "http://www.w3.org/2000/svg",
                      a
                    );
                    break;
                  case "math":
                    u = o.createElementNS(
                      "http://www.w3.org/1998/Math/MathML",
                      a
                    );
                    break;
                  case "script":
                    u = o.createElement("div"), u.innerHTML = "<script><\/script>", u = u.removeChild(
                      u.firstChild
                    );
                    break;
                  case "select":
                    u = typeof n.is == "string" ? o.createElement("select", {
                      is: n.is
                    }) : o.createElement("select"), n.multiple ? u.multiple = !0 : n.size && (u.size = n.size);
                    break;
                  default:
                    u = typeof n.is == "string" ? o.createElement(a, { is: n.is }) : o.createElement(a);
                }
            }
            u[ct] = t, u[xt] = n;
            e: for (o = t.child; o !== null; ) {
              if (o.tag === 5 || o.tag === 6)
                u.appendChild(o.stateNode);
              else if (o.tag !== 4 && o.tag !== 27 && o.child !== null) {
                o.child.return = o, o = o.child;
                continue;
              }
              if (o === t) break e;
              for (; o.sibling === null; ) {
                if (o.return === null || o.return === t)
                  break e;
                o = o.return;
              }
              o.sibling.return = o.return, o = o.sibling;
            }
            t.stateNode = u;
            e: switch (mt(u, a, n), a) {
              case "button":
              case "input":
              case "select":
              case "textarea":
                n = !!n.autoFocus;
                break e;
              case "img":
                n = !0;
                break e;
              default:
                n = !1;
            }
            n && Ql(t);
          }
        }
        return He(t), t.subtreeFlags &= -33554433, vc(
          t,
          t.type,
          e === null ? null : e.memoizedProps,
          t.pendingProps,
          l
        ), null;
      case 6:
        if (e && t.stateNode != null)
          e.memoizedProps !== n && Ql(t);
        else {
          if (typeof n != "string" && t.stateNode === null)
            throw Error(c(166));
          if (e = Xt.current, Ta(t)) {
            if (e = t.stateNode, l = t.memoizedProps, n = null, a = ut, a !== null)
              switch (a.tag) {
                case 27:
                case 5:
                  n = a.memoizedProps;
              }
            e[ct] = t, e = !!(e.nodeValue === l || n !== null && n.suppressHydrationWarning === !0 || Mm(e.nodeValue, l)), e || tn(t, !0);
          } else
            e = ju(e).createTextNode(
              n
            ), e[ct] = t, t.stateNode = e;
        }
        return He(t), null;
      case 31:
        if (l = t.memoizedState, e === null || e.memoizedState !== null) {
          if (n = Ta(t), l !== null) {
            if (e === null) {
              if (!n) throw Error(c(318));
              if (e = t.memoizedState, e = e !== null ? e.dehydrated : null, !e) throw Error(c(557));
              e[ct] = t;
            } else
              qn(), (t.flags & 128) === 0 && (t.memoizedState = null), t.flags |= 4;
            He(t), e = !1;
          } else
            l = Ro(), e !== null && e.memoizedState !== null && (e.memoizedState.hydrationErrors = l), e = !0;
          if (!e)
            return t.flags & 256 ? (qt(t), t) : (qt(t), null);
          if ((t.flags & 128) !== 0)
            throw Error(c(558));
        }
        return He(t), null;
      case 13:
        if (n = t.memoizedState, e === null || e.memoizedState !== null && e.memoizedState.dehydrated !== null) {
          if (a = Ta(t), n !== null && n.dehydrated !== null) {
            if (e === null) {
              if (!a) throw Error(c(318));
              if (a = t.memoizedState, a = a !== null ? a.dehydrated : null, !a) throw Error(c(317));
              a[ct] = t;
            } else
              qn(), (t.flags & 128) === 0 && (t.memoizedState = null), t.flags |= 4;
            He(t), a = !1;
          } else
            a = Ro(), e !== null && e.memoizedState !== null && (e.memoizedState.hydrationErrors = a), a = !0;
          if (!a)
            return t.flags & 256 ? (qt(t), t) : (qt(t), null);
        }
        return qt(t), (t.flags & 128) !== 0 ? (t.lanes = l, t) : (l = n !== null, e = e !== null && e.memoizedState !== null, l && (n = t.child, a = null, n.alternate !== null && n.alternate.memoizedState !== null && n.alternate.memoizedState.cachePool !== null && (a = n.alternate.memoizedState.cachePool.pool), u = null, n.memoizedState !== null && n.memoizedState.cachePool !== null && (u = n.memoizedState.cachePool.pool), u !== a && (n.flags |= 2048)), l !== e && l && (t.child.flags |= 8192), ts(t, t.updateQueue), He(t), null);
      case 4:
        return gl(), e === null && Pc(t.stateNode.containerInfo), t.flags |= 67108864, He(t), null;
      case 10:
        return Bl(t.type), He(t), null;
      case 19:
        if (Ko(t), n = t.memoizedState, n === null) return He(t), null;
        if (a = (t.flags & 128) !== 0, u = n.rendering, u === null)
          if (a) Au(n, !1);
          else {
            if (Ke !== 0 || e !== null && (e.flags & 128) !== 0)
              for (e = t.child; e !== null; ) {
                if (u = Bi(e), u !== null) {
                  for (t.flags |= 128, Au(n, !1), e = u.updateQueue, t.updateQueue = e, ts(t, e), t.subtreeFlags = 0, e = l, l = t.child; l !== null; )
                    id(l, e), l = l.sibling;
                  return Eu(
                    t,
                    dt.current & 1 | 2
                  ), ce && jl(t, n.treeForkCount), t.child;
                }
                e = e.sibling;
              }
            n.tail !== null && Le() > hs && (t.flags |= 128, a = !0, Au(n, !1), t.lanes = 4194304);
          }
        else {
          if (!a)
            if (e = Bi(u), e !== null) {
              if (t.flags |= 128, a = !0, e = e.updateQueue, t.updateQueue = e, ts(t, e), Au(n, !0), n.tail === null && n.tailMode !== "collapsed" && n.tailMode !== "visible" && !u.alternate && !ce)
                return He(t), null;
            } else
              2 * Le() - n.renderingStartTime > hs && l !== 536870912 && (t.flags |= 128, a = !0, Au(n, !1), t.lanes = 4194304);
          n.isBackwards ? (u.sibling = t.child, t.child = u) : (e = n.last, e !== null ? e.sibling = u : t.child = u, n.last = u);
        }
        if (n.tail !== null) {
          e = n.tail;
          e: {
            for (l = e; l !== null; ) {
              if (l.alternate !== null) {
                l = !1;
                break e;
              }
              l = l.sibling;
            }
            l = !0;
          }
          return n.rendering = e, n.tail = e.sibling, n.renderingStartTime = Le(), e.sibling = null, u = dt.current, u = a ? u & 1 | 2 : u & 1, n.tailMode === "visible" || n.tailMode === "collapsed" || !l || ce ? Eu(t, u) : (l = u, Se(ft, t), Se(dt, l), vt === null && (vt = t)), ce && jl(t, n.treeForkCount), e;
        }
        return He(t), null;
      case 22:
      case 23:
        return qt(t), Yo(), n = t.memoizedState !== null, e !== null ? e.memoizedState !== null !== n && (t.flags |= 8192) : n && (t.flags |= 8192), n ? (l & 536870912) !== 0 && (t.flags & 128) === 0 && (He(t), t.subtreeFlags & 6 && (t.flags |= 8192)) : He(t), l = t.updateQueue, l !== null && ts(t, l.retryQueue), l = null, e !== null && e.memoizedState !== null && e.memoizedState.cachePool !== null && (l = e.memoizedState.cachePool.pool), n = null, t.memoizedState !== null && t.memoizedState.cachePool !== null && (n = t.memoizedState.cachePool.pool), n !== l && (t.flags |= 2048), e !== null && Qe(Gn), null;
      case 24:
        return l = null, e !== null && (l = e.memoizedState.cache), t.memoizedState.cache !== l && (t.flags |= 2048), Bl($e), He(t), null;
      case 25:
        return null;
      case 30:
        return t.flags |= 33554432, He(t), null;
    }
    throw Error(c(156, t.tag));
  }
  function oy(e, t) {
    switch (Ao(t), t.tag) {
      case 1:
        return e = t.flags, e & 65536 ? (t.flags = e & -65537 | 128, t) : null;
      case 3:
        return Bl($e), gl(), e = t.flags, (e & 65536) !== 0 && (e & 128) === 0 ? (t.flags = e & -65537 | 128, t) : null;
      case 26:
      case 27:
      case 5:
        return zn(t), null;
      case 31:
        if (t.memoizedState !== null) {
          if (qt(t), t.alternate === null)
            throw Error(c(340));
          qn();
        }
        return e = t.flags, e & 65536 ? (t.flags = e & -65537 | 128, t) : null;
      case 13:
        if (qt(t), e = t.memoizedState, e !== null && e.dehydrated !== null) {
          if (t.alternate === null)
            throw Error(c(340));
          qn();
        }
        return e = t.flags, e & 65536 ? (t.flags = e & -65537 | 128, t) : null;
      case 19:
        return Ko(t), e = t.flags, e & 65536 ? (t.flags = e & -65537 | 128, e = t.memoizedState, e !== null && (e.rendering = null, e.tail = null), t.flags |= 4, t) : null;
      case 4:
        return gl(), null;
      case 10:
        return Bl(t.type), null;
      case 22:
      case 23:
        return qt(t), Yo(), e !== null && Qe(Gn), e = t.flags, e & 65536 ? (t.flags = e & -65537 | 128, t) : null;
      case 24:
        return Bl($e), null;
      case 25:
        return null;
      default:
        return null;
    }
  }
  function Dh(e, t) {
    switch (Ao(t), t.tag) {
      case 3:
        Bl($e), gl();
        break;
      case 26:
      case 27:
      case 5:
        zn(t);
        break;
      case 4:
        gl();
        break;
      case 31:
        t.memoizedState !== null && qt(t);
        break;
      case 13:
        qt(t);
        break;
      case 19:
        Ko(t);
        break;
      case 10:
        Bl(t.type);
        break;
      case 22:
      case 23:
        qt(t), Yo(), e !== null && Qe(Gn);
        break;
      case 24:
        Bl($e);
    }
  }
  function zu(e, t) {
    try {
      var l = t.updateQueue, n = l !== null ? l.lastEffect : null;
      if (n !== null) {
        var a = n.next;
        l = a;
        do {
          if ((l.tag & e) === e) {
            n = void 0;
            var u = l.create, o = l.inst;
            n = u(), o.destroy = n;
          }
          l = l.next;
        } while (l !== a);
      }
    } catch (d) {
      ze(t, t.return, d);
    }
  }
  function fn(e, t, l) {
    try {
      var n = t.updateQueue, a = n !== null ? n.lastEffect : null;
      if (a !== null) {
        var u = a.next;
        n = u;
        do {
          if ((n.tag & e) === e) {
            var o = n.inst, d = o.destroy;
            if (d !== void 0) {
              o.destroy = void 0, a = t;
              var p = l, w = d;
              try {
                w();
              } catch (z) {
                ze(
                  a,
                  p,
                  z
                );
              }
            }
          }
          n = n.next;
        } while (n !== u);
      }
    } catch (z) {
      ze(t, t.return, z);
    }
  }
  function Uh(e) {
    var t = e.updateQueue;
    if (t !== null) {
      var l = e.stateNode;
      try {
        Od(t, l);
      } catch (n) {
        ze(e, e.return, n);
      }
    }
  }
  function Hh(e, t, l) {
    l.props = Vn(
      e.type,
      e.memoizedProps
    ), l.state = e.memoizedState;
    try {
      l.componentWillUnmount();
    } catch (n) {
      ze(e, t, n);
    }
  }
  function Tl(e, t) {
    try {
      var l = e.ref;
      if (l !== null) {
        switch (e.tag) {
          case 26:
          case 27:
          case 5:
            var n = e.stateNode;
            break;
          case 30:
            var a = e.stateNode, u = Ul(e.memoizedProps, a);
            (a.ref === null || a.ref.name !== u) && (a.ref = Km(u)), n = a.ref;
            break;
          case 7:
            if (e.stateNode === null) {
              var o = new Gt(e);
              m(
                e.child,
                !1,
                Fy,
                o,
                void 0,
                void 0
              ), e.stateNode = o;
            }
            n = e.stateNode;
            break;
          default:
            n = e.stateNode;
        }
        typeof l == "function" ? e.refCleanup = l(n) : l.current = n;
      }
    } catch (d) {
      ze(e, t, d);
    }
  }
  function ht(e, t) {
    var l = e.ref, n = e.refCleanup;
    if (l !== null)
      if (typeof n == "function")
        try {
          n();
        } catch (a) {
          ze(e, t, a);
        } finally {
          e.refCleanup = null, e = e.alternate, e != null && (e.refCleanup = null);
        }
      else if (typeof l == "function")
        try {
          l(null);
        } catch (a) {
          ze(e, t, a);
        }
      else l.current = null;
  }
  function ls(e, t) {
    if ((e.tag === 5 || e.tag === 27 || e.tag === 6) && e.alternate === null && t !== null)
      for (var l = 0; l < t.length; l++)
        $m(
          e.stateNode,
          t[l]
        );
  }
  function qh(e) {
    for (var t = e.return; t !== null && (Sc(t) && $m(e.stateNode, t.stateNode), !bc(t)); )
      t = t.return;
  }
  function Ru(e) {
    for (var t = e.return; t !== null && (Sc(t) && Py(e.stateNode, t.stateNode), !bc(t)); )
      t = t.return;
  }
  function bc(e) {
    return e.tag === 5 || e.tag === 3 || e.tag === 27;
  }
  function Sc(e) {
    return e && e.tag === 7 && e.stateNode !== null;
  }
  function Tc(e) {
    var t = e.type, l = e.memoizedProps, n = e.stateNode;
    try {
      e: switch (t) {
        case "button":
        case "input":
        case "select":
        case "textarea":
          l.autoFocus && n.focus();
          break e;
        case "img":
          l.src ? n.src = l.src : l.srcSet && (n.srcset = l.srcSet);
      }
    } catch (a) {
      ze(e, e.return, a);
    }
  }
  function Ec(e, t, l) {
    try {
      var n = e.stateNode;
      Dy(n, e.type, l, t), n[xt] = t;
    } catch (a) {
      ze(e, e.return, a);
    }
  }
  function jh(e) {
    return e.tag === 5 || e.tag === 3 || e.tag === 26 || e.tag === 27 && vn(e.type) || e.tag === 4;
  }
  function wc(e) {
    e: for (; ; ) {
      for (; e.sibling === null; ) {
        if (e.return === null || jh(e.return)) return null;
        e = e.return;
      }
      for (e.sibling.return = e.return, e = e.sibling; e.tag !== 5 && e.tag !== 6 && e.tag !== 18; ) {
        if (e.tag === 27 && vn(e.type) || e.flags & 2 || e.child === null || e.tag === 4) continue e;
        e.child.return = e, e = e.child;
      }
      if (!(e.flags & 2)) return e.stateNode;
    }
  }
  function Oc(e, t, l, n) {
    var a = e.tag;
    if (a === 5 || a === 6)
      a = e.stateNode, t ? (l.nodeType === 9 ? l.body : l.nodeName === "HTML" ? l.ownerDocument.body : l).insertBefore(a, t) : (t = l.nodeType === 9 ? l.body : l.nodeName === "HTML" ? l.ownerDocument.body : l, t.appendChild(a), l = l._reactRootContainer, l != null || t.onclick !== null || (t.onclick = vl)), ls(e, n), Ee = !0;
    else if (a !== 4 && (a === 27 && (ls(e, n), n = null, vn(e.type) && (l = e.stateNode, t = null)), e = e.child, e !== null))
      for (Oc(
        e,
        t,
        l,
        n
      ), e = e.sibling; e !== null; )
        Oc(
          e,
          t,
          l,
          n
        ), e = e.sibling;
  }
  function ns(e, t, l, n) {
    var a = e.tag;
    if (a === 5 || a === 6)
      a = e.stateNode, t ? l.insertBefore(a, t) : l.appendChild(a), ls(e, n), Ee = !0;
    else if (a !== 4 && (a === 27 && (ls(e, n), n = null, vn(e.type) && (l = e.stateNode)), e = e.child, e !== null))
      for (ns(
        e,
        t,
        l,
        n
      ), e = e.sibling; e !== null; )
        ns(
          e,
          t,
          l,
          n
        ), e = e.sibling;
  }
  function Lh(e) {
    var t = e.stateNode, l = e.memoizedProps;
    try {
      for (var n = e.type, a = t.attributes; a.length; )
        t.removeAttributeNode(a[0]);
      mt(t, n, l), t[ct] = e, t[xt] = l;
    } catch (u) {
      ze(e, e.return, u);
    }
  }
  var as = !1, jt = null;
  function Bh(e) {
    (e.tag === 30 || (e.subtreeFlags & 33554432) !== 0) && (as = !0);
  }
  var El = null;
  function Yh() {
    var e = El;
    return El = null, e;
  }
  var zt = 0;
  function Ra(e, t, l, n, a) {
    return zt = 0, Gh(
      e.child,
      t,
      l,
      n,
      a
    );
  }
  function Gh(e, t, l, n, a) {
    for (var u = !1; e !== null; ) {
      if (e.tag === 5) {
        var o = e.stateNode;
        if (n !== null) {
          var d = sr(o);
          n.push(d), d.view && (u = !0);
        } else
          u || sr(o).view && (u = !0);
        as = !0, Ym(
          o,
          zt === 0 ? t : t + "_" + zt,
          l
        ), zt++;
      } else (e.tag !== 22 || e.memoizedState === null) && (e.tag === 30 && a || Gh(
        e.child,
        t,
        l,
        n,
        a
      ) && (u = !0));
      e = e.sibling;
    }
    return u;
  }
  function wl(e, t) {
    for (; e !== null; )
      e.tag === 5 ? Gm(e.stateNode, e.memoizedProps) : (e.tag !== 22 || e.memoizedState === null) && (e.tag === 30 && t || wl(
        e.child,
        t
      )), e = e.sibling;
  }
  function us(e) {
    if ((e.subtreeFlags & 18874368) !== 0)
      for (e = e.child; e !== null; ) {
        if ((e.tag !== 22 || e.memoizedState === null) && (us(e), e.tag === 30 && (e.flags & 18874368) !== 0 && e.stateNode.paired)) {
          var t = e.memoizedProps;
          if (t.name == null || t.name === "auto")
            throw Error(c(544));
          var l = t.name;
          t = Hl(t.default, t.share), t !== "none" && (Ra(
            e,
            l,
            t,
            null,
            !1
          ) || wl(e.child, !1));
        }
        e = e.sibling;
      }
  }
  function _c(e, t) {
    if (e.tag === 30) {
      var l = e.stateNode, n = e.memoizedProps, a = Ul(n, l), u = Hl(
        n.default,
        l.paired ? n.share : n.enter
      );
      u !== "none" ? Ra(e, a, u, null, !1) ? (us(e), l.paired || t || qa(e, n.onEnter)) : wl(e.child, !1) : us(e);
    } else if ((e.subtreeFlags & 33554432) !== 0)
      for (e = e.child; e !== null; )
        _c(e, t), e = e.sibling;
    else us(e);
  }
  function xc(e) {
    if (jt !== null && jt.size !== 0) {
      var t = jt;
      if ((e.subtreeFlags & 18874368) !== 0)
        for (e = e.child; e !== null; ) {
          if (e.tag !== 22 || e.memoizedState === null) {
            if (e.tag === 30 && (e.flags & 18874368) !== 0) {
              var l = e.memoizedProps, n = l.name;
              if (n != null && n !== "auto") {
                var a = t.get(n);
                if (a !== void 0) {
                  var u = Hl(
                    l.default,
                    l.share
                  );
                  if (u !== "none" && (Ra(
                    e,
                    n,
                    u,
                    null,
                    !1
                  ) ? (u = e.stateNode, a.paired = u, u.paired = a, qa(e, l.onShare)) : wl(e.child, !1)), t.delete(n), t.size === 0) break;
                }
              }
            }
            xc(e);
          }
          e = e.sibling;
        }
    }
  }
  function Ac(e) {
    if (e.tag === 30) {
      var t = e.memoizedProps, l = Ul(t, e.stateNode), n = jt !== null ? jt.get(l) : void 0, a = Hl(
        t.default,
        n !== void 0 ? t.share : t.exit
      );
      a !== "none" && (Ra(e, l, a, null, !1) ? n !== void 0 ? (a = e.stateNode, n.paired = a, a.paired = n, jt.delete(l), qa(e, t.onShare)) : qa(e, t.onExit) : wl(e.child, !1)), jt !== null && xc(e);
    } else if ((e.subtreeFlags & 33554432) !== 0)
      for (e = e.child; e !== null; )
        Ac(e), e = e.sibling;
    else
      jt !== null && xc(e);
  }
  function Kh(e) {
    for (e = e.child; e !== null; ) {
      if (e.tag === 30) {
        var t = e.memoizedProps, l = Ul(t, e.stateNode);
        t = Hl(t.default, t.update), e.flags &= -5, t !== "none" && Ra(
          e,
          l,
          t,
          e.memoizedState = [],
          !1
        );
      } else
        (e.subtreeFlags & 33554432) !== 0 && Kh(e);
      e = e.sibling;
    }
  }
  function zc(e) {
    if ((e.subtreeFlags & 18874368) !== 0)
      for (e = e.child; e !== null; ) {
        if (e.tag !== 22 || e.memoizedState === null) {
          if (e.tag === 30 && (e.flags & 18874368) !== 0) {
            var t = e.stateNode;
            t.paired !== null && (t.paired = null, wl(e.child, !1));
          }
          zc(e);
        }
        e = e.sibling;
      }
  }
  function is(e) {
    if (e.tag === 30)
      e.stateNode.paired = null, wl(e.child, !1), zc(e);
    else if ((e.subtreeFlags & 33554432) !== 0)
      for (e = e.child; e !== null; )
        is(e), e = e.sibling;
    else zc(e);
  }
  function Qh(e) {
    for (e = e.child; e !== null; )
      e.tag === 30 ? wl(e.child, !1) : (e.subtreeFlags & 33554432) !== 0 && Qh(e), e = e.sibling;
  }
  function Rc(e, t, l, n, a, u, o) {
    for (var d = !1; t !== null; ) {
      if (t.tag === 5) {
        var p = t.stateNode;
        if (u !== null && zt < u.length) {
          var w = u[zt], z = sr(p);
          (w.view || z.view) && (d = !0);
          var k;
          if (k = (e.flags & 4) === 0)
            if (z.clip) k = !0;
            else {
              k = w.rect;
              var S = z.rect;
              k = k.y !== S.y || k.x !== S.x || k.height !== S.height || k.width !== S.width;
            }
          k && (e.flags |= 4), z.abs ? z = !w.abs : (w = w.rect, z = z.rect, z = w.height !== z.height || w.width !== z.width), z && (e.flags |= 32);
        } else e.flags |= 32;
        (e.flags & 4) !== 0 && Ym(
          p,
          zt === 0 ? l : l + "_" + zt,
          a
        ), d && (e.flags & 4) !== 0 || (El === null && (El = []), El.push(
          p,
          zt === 0 ? n : n + "_" + zt,
          t.memoizedProps
        )), zt++;
      } else (t.tag !== 22 || t.memoizedState === null) && (t.tag === 30 && o ? e.flags |= t.flags & 32 : Rc(
        e,
        t.child,
        l,
        n,
        a,
        u,
        o
      ) && (d = !0));
      t = t.sibling;
    }
    return d;
  }
  function Xh(e, t) {
    for (e = e.child; e !== null; ) {
      if (e.tag === 30) {
        var l = e.memoizedProps, n = e.stateNode, a = Ul(l, n), u = Hl(l.default, l.update), o;
        o = e.memoizedState, e.memoizedState = null, n = e;
        var d = e.child;
        zt = 0, a = Rc(
          n,
          d,
          a,
          a,
          u,
          o,
          !1
        ), (e.flags & 4) !== 0 && a && qa(e, l.onUpdate);
      } else
        (e.subtreeFlags & 33554432) !== 0 && Xh(e);
      e = e.sibling;
    }
  }
  var it = !1, _e = !1, Ol = !1, Nc = !1, Zh = typeof WeakSet == "function" ? WeakSet : Set, st = null, _l = !1, Nu = !1, ss = !1, kc = !1;
  function cy(e, t, l) {
    if (e = e.containerInfo, lr = Va, e = If(e), yo(e)) {
      if ("selectionStart" in e)
        var n = {
          start: e.selectionStart,
          end: e.selectionEnd
        };
      else
        e: {
          n = (n = e.ownerDocument) && n.defaultView || window;
          var a = n.getSelection && n.getSelection();
          if (a && a.rangeCount !== 0) {
            n = a.anchorNode;
            var u = a.anchorOffset, o = a.focusNode;
            a = a.focusOffset;
            try {
              n.nodeType, o.nodeType;
            } catch {
              n = null;
              break e;
            }
            var d = 0, p = -1, w = -1, z = 0, k = 0, S = e, x = null;
            t: for (; ; ) {
              for (var j; S !== n || u !== 0 && S.nodeType !== 3 || (p = d + u), S !== o || a !== 0 && S.nodeType !== 3 || (w = d + a), S.nodeType === 3 && (d += S.nodeValue.length), (j = S.firstChild) !== null; )
                x = S, S = j;
              for (; ; ) {
                if (S === e) break t;
                if (x === n && ++z === u && (p = d), x === o && ++k === a && (w = d), (j = S.nextSibling) !== null) break;
                S = x, x = S.parentNode;
              }
              S = j;
            }
            n = p === -1 || w === -1 ? null : { start: p, end: w };
          } else n = null;
        }
      n = n || { start: 0, end: 0 };
    } else n = null;
    for (nr = { focusedElem: e, selectionRange: n }, Va = !1, l = (l & 335544064) === l, st = t, t = l ? 9270 : 1024; st !== null; ) {
      if (e = st, l && (n = e.deletions, n !== null))
        for (u = 0; u < n.length; u++)
          l && Ac(n[u]);
      if (e.alternate === null && (e.flags & 2) !== 0)
        l && Bh(e), os(l);
      else {
        if (e.tag === 22) {
          if (n = e.alternate, e.memoizedState !== null) {
            n !== null && n.memoizedState === null && l && Ac(n), os(l);
            continue;
          } else if (n !== null && n.memoizedState !== null) {
            l && Bh(e), os(l);
            continue;
          }
        }
        n = e.child, (e.subtreeFlags & t) !== 0 && n !== null ? (n.return = e, st = n) : (l && Kh(e), os(l));
      }
    }
    jt = null;
  }
  function os(e) {
    for (; st !== null; ) {
      var t = st, l = e, n = t.alternate, a = t.flags;
      switch (t.tag) {
        case 0:
        case 11:
        case 15:
          break;
        case 1:
          if ((a & 1024) !== 0 && n !== null) {
            l = void 0, a = n.memoizedProps, n = n.memoizedState;
            var u = t.stateNode;
            try {
              var o = Vn(
                t.type,
                a
              );
              l = u.getSnapshotBeforeUpdate(
                o,
                n
              ), u.__reactInternalSnapshotBeforeUpdate = l;
            } catch (d) {
              ze(t, t.return, d);
            }
          }
          break;
        case 3:
          if ((a & 1024) !== 0) {
            if (n = t.stateNode.containerInfo, l = n.nodeType, l === 9)
              rr(n);
            else if (l === 1)
              switch (n.nodeName) {
                case "HEAD":
                case "HTML":
                case "BODY":
                  rr(n);
                  break;
                default:
                  n.textContent = "";
              }
          }
          break;
        case 5:
        case 26:
        case 27:
        case 6:
        case 4:
        case 17:
          break;
        case 30:
          l && n !== null && (l = Ul(
            n.memoizedProps,
            n.stateNode
          ), a = t.memoizedProps, a = Hl(a.default, a.update), a !== "none" && Ra(
            n,
            l,
            a,
            n.memoizedState = [],
            !0
          ));
          break;
        default:
          if ((a & 1024) !== 0) throw Error(c(163));
      }
      if (n = t.sibling, n !== null) {
        n.return = t.return, st = n;
        break;
      }
      st = t.return;
    }
  }
  function Vh(e, t, l) {
    var n = l.flags;
    switch (l.tag) {
      case 0:
      case 11:
      case 15:
        xl(e, l), n & 4 && zu(5, l);
        break;
      case 1:
        if (xl(e, l), n & 4)
          if (e = l.stateNode, t === null)
            try {
              e.componentDidMount();
            } catch (o) {
              ze(l, l.return, o);
            }
          else {
            var a = Vn(
              l.type,
              t.memoizedProps
            );
            t = t.memoizedState;
            try {
              e.componentDidUpdate(
                a,
                t,
                e.__reactInternalSnapshotBeforeUpdate
              );
            } catch (o) {
              ze(
                l,
                l.return,
                o
              );
            }
          }
        n & 64 && Uh(l), n & 512 && Tl(l, l.return);
        break;
      case 3:
        if (xl(e, l), n & 64 && (e = l.updateQueue, e !== null)) {
          if (t = null, l.child !== null)
            switch (l.child.tag) {
              case 27:
              case 5:
                t = l.child.stateNode;
                break;
              case 1:
                t = l.child.stateNode;
            }
          try {
            Od(e, t);
          } catch (o) {
            ze(l, l.return, o);
          }
        }
        break;
      case 27:
        t === null && n & 4 && Lh(l);
      case 26:
      case 5:
        xl(e, l), t === null && n & 4 && Tc(l), n & 512 && Tl(l, l.return);
        break;
      case 12:
        xl(e, l);
        break;
      case 31:
        xl(e, l), n & 4 && Wh(e, l);
        break;
      case 13:
        xl(e, l), n & 4 && Fh(e, l), n & 64 && (e = l.memoizedState, e !== null && (e = e.dehydrated, e !== null && (l = Ty.bind(
          null,
          l
        ), lv(e, l))));
        break;
      case 22:
        if (n = l.memoizedState !== null || it, !n) {
          var u = t !== null && t.memoizedState !== null || _e;
          t = it, a = _e, it = n, (_e = u) && !a ? (n = 2, (l.subtreeFlags & 8772) !== 0 && (n |= 1), cl(
            e,
            l,
            n
          )) : xl(e, l), it = t, _e = a;
        }
        break;
      case 30:
        xl(e, l), n & 512 && Tl(l, l.return);
        break;
      case 7:
        n & 512 && Tl(l, l.return);
      default:
        xl(e, l);
    }
  }
  function Mc(e, t) {
    for (e = e.child; e !== null; )
      Jh(e, t), e = e.sibling;
  }
  function Jh(e, t) {
    switch (e.tag) {
      case 5:
      case 26:
        try {
          var l = e.stateNode;
          if (t) {
            var n = l.style;
            typeof n.setProperty == "function" ? n.setProperty("display", "none", "important") : n.display = "none";
          } else {
            var a = e.stateNode, u = e.memoizedProps.style, o = u != null && u.hasOwnProperty("display") ? u.display : null;
            a.style.display = o == null || typeof o == "boolean" ? "" : ("" + o).trim();
          }
        } catch (p) {
          ze(e, e.return, p);
        }
        Cc(e, t);
        break;
      case 6:
        try {
          e.stateNode.nodeValue = t ? "" : e.memoizedProps, Ee = !0;
        } catch (p) {
          ze(e, e.return, p);
        }
        break;
      case 18:
        try {
          var d = e.stateNode;
          t ? Bm(d, !0) : Bm(e.stateNode, !1);
        } catch (p) {
          ze(e, e.return, p);
        }
        break;
      case 22:
      case 23:
        e.memoizedState === null && Mc(e, t);
        break;
      default:
        Mc(e, t);
    }
  }
  function Cc(e, t) {
    if (e.subtreeFlags & 67108864)
      for (e = e.child; e !== null; ) {
        e: {
          var l = e, n = t;
          switch (l.tag) {
            case 4:
              Jh(l, n);
              break e;
            case 22:
              l.memoizedState === null && Cc(l, n);
              break e;
            default:
              Cc(l, n);
          }
        }
        e = e.sibling;
      }
  }
  function $h(e) {
    var t = e.alternate;
    t !== null && (e.alternate = null, $h(t)), e.child = null, e.deletions = null, e.sibling = null, e.tag === 5 && (t = e.stateNode, t !== null && hi(t)), e.stateNode = null, e.return = null, e.dependencies = null, e.memoizedProps = null, e.memoizedState = null, e.pendingProps = null, e.stateNode = null, e.updateQueue = null;
  }
  var qe = null, Rt = !1;
  function sl(e, t, l) {
    for (l = l.child; l !== null; )
      Ih(e, t, l), l = l.sibling;
  }
  function Ih(e, t, l) {
    if (Ct && typeof Ct.onCommitFiberUnmount == "function")
      try {
        Ct.onCommitFiberUnmount(Pa, l);
      } catch {
      }
    switch (l.tag) {
      case 26:
        _e || ht(l, t), sl(
          e,
          t,
          l
        ), l.memoizedState ? l.memoizedState.count-- : l.stateNode && !_e && (l = l.stateNode, l.parentNode.removeChild(l));
        break;
      case 27:
        _e || ht(l, t), Ru(l);
        var n = qe, a = Rt;
        vn(l.type) && (qe = l.stateNode, Rt = !1), sl(
          e,
          t,
          l
        ), eg(
          l.stateNode,
          l.type,
          l.memoizedProps
        ), qe = n, Rt = a;
        break;
      case 5:
        _e || ht(l, t), Ru(l);
      case 6:
        if (l.tag === 6 && Ru(l), n = qe, a = Rt, qe = null, sl(
          e,
          t,
          l
        ), qe = n, Rt = a, qe !== null)
          if (Rt)
            try {
              (qe.nodeType === 9 ? qe.body : qe.nodeName === "HTML" ? qe.ownerDocument.body : qe).removeChild(l.stateNode), Ee = !0;
            } catch (u) {
              ze(
                l,
                t,
                u
              );
            }
          else
            try {
              qe.removeChild(l.stateNode), Ee = !0;
            } catch (u) {
              ze(
                l,
                t,
                u
              );
            }
        break;
      case 18:
        qe !== null && (Rt ? (e = qe, Lm(
          e.nodeType === 9 ? e.body : e.nodeName === "HTML" ? e.ownerDocument.body : e,
          l.stateNode
        ), Ja(e)) : Lm(qe, l.stateNode));
        break;
      case 4:
        n = qe, a = Rt, qe = l.stateNode.containerInfo, Rt = !0, sl(
          e,
          t,
          l
        ), qe = n, Rt = a;
        break;
      case 0:
      case 11:
      case 14:
      case 15:
        fn(2, l, t), _e || fn(4, l, t), sl(
          e,
          t,
          l
        );
        break;
      case 1:
        _e || (ht(l, t), n = l.stateNode, typeof n.componentWillUnmount == "function" && Hh(
          l,
          t,
          n
        )), sl(
          e,
          t,
          l
        );
        break;
      case 21:
        sl(
          e,
          t,
          l
        );
        break;
      case 22:
        _e = (n = _e) || l.memoizedState !== null, sl(
          e,
          t,
          l
        ), _e = n;
        break;
      case 30:
        ht(l, t), sl(
          e,
          t,
          l
        );
        break;
      case 7:
        _e || ht(l, t), sl(
          e,
          t,
          l
        );
        break;
      default:
        sl(
          e,
          t,
          l
        );
    }
  }
  function Wh(e, t) {
    if (t.memoizedState === null && (e = t.alternate, e !== null && (e = e.memoizedState, e !== null))) {
      e = e.dehydrated;
      try {
        Ja(e);
      } catch (l) {
        ze(t, t.return, l);
      }
    }
  }
  function Fh(e, t) {
    if (t.memoizedState === null && (e = t.alternate, e !== null && (e = e.memoizedState, e !== null && (e = e.dehydrated, e !== null))))
      try {
        Ja(e);
      } catch (l) {
        ze(t, t.return, l);
      }
  }
  function ry(e) {
    switch (e.tag) {
      case 31:
      case 13:
      case 19:
        var t = e.stateNode;
        return t === null && (t = e.stateNode = new Zh()), t;
      case 22:
        return e = e.stateNode, t = e._retryCache, t === null && (t = e._retryCache = new Zh()), t;
      default:
        throw Error(c(435, e.tag));
    }
  }
  function cs(e, t) {
    var l = ry(e);
    t.forEach(function(n) {
      if (!l.has(n)) {
        l.add(n);
        var a = Ey.bind(null, e, n);
        n.then(a, a);
      }
    });
  }
  function Tt(e, t, l) {
    var n = t.deletions;
    if (n !== null)
      for (var a = 0; a < n.length; a++) {
        var u = n[a], o = e, d = t, p = d;
        e: for (; p !== null; ) {
          switch (p.tag) {
            case 27:
              if (vn(p.type)) {
                qe = p.stateNode, Rt = !1;
                break e;
              }
              break;
            case 5:
              qe = p.stateNode, Rt = !1;
              break e;
            case 3:
            case 4:
              qe = p.stateNode.containerInfo, Rt = !0;
              break e;
          }
          p = p.return;
        }
        if (qe === null) throw Error(c(160));
        Ih(o, d, u), qe = null, Rt = !1, o = u.alternate, o !== null && (o.return = null), u.return = null;
      }
    if (t.subtreeFlags & 13886)
      for (t = t.child; t !== null; )
        Ph(t, e, l), t = t.sibling;
  }
  var ol = null;
  function Ph(e, t, l) {
    var n = e.alternate, a = e.flags;
    switch (e.tag) {
      case 0:
      case 11:
      case 14:
      case 15:
        if (a & 4 && (n = e.updateQueue, n = n !== null ? n.events : null, n !== null))
          for (var u = 0; u < n.length; u++) {
            var o = n[u];
            o.ref.impl = o.nextImpl;
          }
        Tt(t, e, l), Et(e), a & 4 && (fn(3, e, e.return), zu(3, e), fn(5, e, e.return));
        break;
      case 1:
        Tt(t, e, l), Et(e), a & 512 && (_e || n === null || ht(n, n.return)), a & 64 && it && (e = e.updateQueue, e !== null && (t = e.callbacks, t !== null && (l = e.shared.hiddenCallbacks, e.shared.hiddenCallbacks = l === null ? t : l.concat(t))));
        break;
      case 26:
        if (u = ol, Tt(t, e, l), Et(e), a & 512 && (_e || n === null || ht(n, n.return)), a & 4)
          if (a = n !== null ? n.memoizedState : null, l = e.memoizedState, n === null)
            if (l === null)
              if (e.stateNode === null)
                if (it)
                  e.stateNode = Hm(
                    e.type,
                    e.memoizedProps,
                    t.containerInfo,
                    e
                  );
                else {
                  e: {
                    t = e.type, l = e.memoizedProps, a = u.ownerDocument || u;
                    t: switch (t) {
                      case "title":
                        n = a.getElementsByTagName("title")[0], (!n || n[lu] || n[ct] || n.namespaceURI === "http://www.w3.org/2000/svg" || n.hasAttribute("itemprop")) && (n = a.createElement(t), a.head.insertBefore(
                          n,
                          a.querySelector("head > title")
                        )), mt(n, t, l), n[ct] = e, at(n), t = n;
                        break e;
                      case "link":
                        if (u = ig(
                          "link",
                          "href",
                          a
                        ).get(t + (l.href || ""))) {
                          for (o = 0; o < u.length; o++)
                            if (n = u[o], n.getAttribute("href") === (l.href == null || l.href === "" ? null : l.href) && n.getAttribute("rel") === (l.rel == null ? null : l.rel) && n.getAttribute("title") === (l.title == null ? null : l.title) && n.getAttribute("crossorigin") === (l.crossOrigin == null ? null : l.crossOrigin)) {
                              u.splice(o, 1);
                              break t;
                            }
                        }
                        n = a.createElement(t), mt(n, t, l), a.head.appendChild(n);
                        break;
                      case "meta":
                        if (u = ig(
                          "meta",
                          "content",
                          a
                        ).get(t + (l.content || ""))) {
                          for (o = 0; o < u.length; o++)
                            if (n = u[o], n.getAttribute("content") === (l.content == null ? null : "" + l.content) && n.getAttribute("name") === (l.name == null ? null : l.name) && n.getAttribute("property") === (l.property == null ? null : l.property) && n.getAttribute("http-equiv") === (l.httpEquiv == null ? null : l.httpEquiv) && n.getAttribute("charset") === (l.charSet == null ? null : l.charSet)) {
                              u.splice(o, 1);
                              break t;
                            }
                        }
                        n = a.createElement(t), mt(n, t, l), a.head.appendChild(n);
                        break;
                      default:
                        throw Error(c(468, t));
                    }
                    n[ct] = e, at(n), t = n;
                  }
                  e.stateNode = t;
                }
              else
                it || yr(u, e.type, e.stateNode);
            else
              e.stateNode = ug(
                u,
                l,
                e.memoizedProps
              );
          else
            a !== l ? (a === null ? (t = n.stateNode, t === null || _e || t.parentNode.removeChild(t)) : a.count--, l === null ? it || yr(u, e.type, e.stateNode) : ug(u, l, e.memoizedProps)) : l === null && e.stateNode !== null && Ec(
              e,
              e.memoizedProps,
              n.memoizedProps
            );
        break;
      case 27:
        Tt(t, e, l), Et(e), a & 512 && (_e || n === null || ht(n, n.return)), n !== null && a & 4 && Ec(
          e,
          e.memoizedProps,
          n.memoizedProps
        );
        break;
      case 5:
        if (u = Ol, Ol = !1, Tt(t, e, l), Ol = u, Et(e), a & 512 && (_e || n === null || ht(n, n.return)), e.flags & 32) {
          t = e.stateNode;
          try {
            fa(t, ""), Ee = !0;
          } catch (z) {
            ze(e, e.return, z);
          }
        }
        a & 4 && e.stateNode != null && (t = e.memoizedProps, Ec(
          e,
          t,
          n !== null ? n.memoizedProps : t
        )), a & 1024 && (Nc = !0);
        break;
      case 6:
        if (Tt(t, e, l), Et(e), a & 4) {
          if (e.stateNode === null)
            throw Error(c(162));
          t = e.memoizedProps, l = e.stateNode;
          try {
            l.nodeValue = t, Ee = !0;
          } catch (z) {
            ze(e, e.return, z);
          }
        }
        break;
      case 3:
        if (Ee = !1, Os = null, u = ol, ol = Lu(t.containerInfo), Tt(t, e, l), ol = u, Et(e), a & 4 && n !== null && n.memoizedState.isDehydrated)
          try {
            Ja(t.containerInfo);
          } catch (z) {
            ze(e, e.return, z);
          }
        Nc && (Nc = !1, em(e)), Ee = !1;
        break;
      case 4:
        a = Ol, Ol = it, n = Sf(), u = ol, ol = Lu(
          e.stateNode.containerInfo
        ), Tt(t, e, l), Et(e), ol = u, Ee && Nu && (ss = !0), Ee = n, Ol = a;
        break;
      case 12:
        Tt(t, e, l), Et(e);
        break;
      case 31:
        Tt(t, e, l), Et(e), a & 4 && (t = e.updateQueue, t !== null && (e.updateQueue = null, cs(e, t)));
        break;
      case 13:
        Tt(t, e, l), Et(e), e.child.flags & 8192 && e.memoizedState !== null != (n !== null && n.memoizedState !== null) && (ds = Le()), a & 4 && (t = e.updateQueue, t !== null && (e.updateQueue = null, cs(e, t)));
        break;
      case 22:
        u = e.memoizedState !== null, o = n !== null && n.memoizedState !== null;
        var d = it, p = _e, w = Ol;
        it = d || u, Ol = w || u, _e = p || o, Tt(t, e, l), _e = p, Ol = w, it = d, Et(e), a & 8192 && (t = e.stateNode, t._visibility = u ? t._visibility & -2 : t._visibility | 1, !u || n === null || o || it || _e || (t = o || _e, l = it, n = _e, it = u || it, _e = t, dn(e, 2), it = l, _e = n), !u && Ol || Mc(e, u)), a & 4 && (t = e.updateQueue, t !== null && (l = t.retryQueue, l !== null && (t.retryQueue = null, cs(e, l))));
        break;
      case 19:
        Tt(t, e, l), Et(e), a & 4 && (t = e.updateQueue, t !== null && (e.updateQueue = null, cs(e, t)));
        break;
      case 30:
        a & 512 && (_e || n === null || ht(n, n.return)), a = Sf(), u = Nu, o = (l & 335544064) === l, d = e.memoizedProps, Nu = o && Hl(
          d.default,
          d.update
        ) !== "none", Tt(t, e, l), Et(e), o && n !== null && Ee && (e.flags |= 4), Nu = u, Ee = a;
        break;
      case 21:
        break;
      case 7:
        a & 512 && (_e || n === null || ht(n, n.return)), n && n.stateNode !== null && (n.stateNode._fragmentFiber = e);
      default:
        Tt(t, e, l), Et(e);
    }
  }
  function Et(e) {
    var t = e.flags;
    if (t & 2) {
      try {
        for (var l, n = e.return; n !== null; ) {
          if (jh(n)) {
            l = n;
            break;
          }
          n = n.return;
        }
        n = null;
        for (var a = e.return; a !== null; ) {
          if (Sc(a)) {
            var u = a.stateNode;
            n === null ? n = [u] : n.push(u);
          }
          if (bc(a)) break;
          a = a.return;
        }
        var o = n;
        if (l == null) throw Error(c(160));
        switch (l.tag) {
          case 27:
            var d = l.stateNode, p = wc(e);
            ns(
              e,
              p,
              d,
              o
            );
            break;
          case 5:
            var w = l.stateNode;
            l.flags & 32 && (fa(w, ""), l.flags &= -33);
            var z = wc(e);
            ns(
              e,
              z,
              w,
              o
            );
            break;
          case 3:
          case 4:
            var k = l.stateNode.containerInfo, S = wc(e);
            Oc(
              e,
              S,
              k,
              o
            );
            break;
          default:
            throw Error(c(161));
        }
      } catch (x) {
        ze(e, e.return, x);
      }
      e.flags &= -3;
    }
    t & 4096 && (e.flags &= -4097);
  }
  function em(e) {
    if (e.subtreeFlags & 1024)
      for (e = e.child; e !== null; ) {
        var t = e;
        em(t), t.tag === 5 && t.flags & 1024 && (t = t.stateNode, Va = !0, t.reset(), Va = !1), e = e.sibling;
      }
  }
  function Na(e, t) {
    if (t.subtreeFlags & 9270)
      for (t = t.child; t !== null; )
        tm(t, e), t = t.sibling;
    else Xh(t);
  }
  function tm(e, t) {
    var l = e.alternate;
    if (l === null) _c(e, !1);
    else
      switch (e.tag) {
        case 3:
          if (kc = _l = !1, Yh(), Na(t, e), !_l && !ss) {
            if (e = El, e !== null)
              for (var n = 0; n < e.length; n += 3) {
                l = e[n];
                var a = e[n + 1];
                Gm(l, e[n + 2]), l = l.ownerDocument.documentElement, l !== null && l.animate(
                  { opacity: [0, 0], pointerEvents: ["none", "none"] },
                  {
                    duration: 0,
                    fill: "forwards",
                    pseudoElement: "::view-transition-group(" + a + ")"
                  }
                );
              }
            e = t.containerInfo, e = e.nodeType === 9 ? e.documentElement : e.ownerDocument.documentElement, e !== null && e.style.viewTransitionName === "" && (e.style.viewTransitionName = "none", e.animate(
              { opacity: [0, 0], pointerEvents: ["none", "none"] },
              {
                duration: 0,
                fill: "forwards",
                pseudoElement: "::view-transition-group(root)"
              }
            ), e.animate(
              { width: [0, 0], height: [0, 0] },
              {
                duration: 0,
                fill: "forwards",
                pseudoElement: "::view-transition"
              }
            )), kc = !0;
          }
          El = null;
          break;
        case 5:
          Na(t, e);
          break;
        case 4:
          n = _l, _l = !1, Na(t, e), _l && (ss = !0), _l = n;
          break;
        case 22:
          e.memoizedState === null && (l.memoizedState !== null ? _c(e, !1) : Na(t, e));
          break;
        case 30:
          n = _l, a = Yh(), _l = !1, Na(t, e), _l && (e.flags |= 4);
          var u = e.memoizedProps, o = e.stateNode;
          t = Ul(u, o), o = Ul(l.memoizedProps, o);
          var d = Hl(u.default, u.update);
          d === "none" ? t = !1 : (u = l.memoizedState, l.memoizedState = null, l = e.child, zt = 0, t = Rc(
            e,
            l,
            t,
            o,
            d,
            u,
            !0
          ), zt !== (u === null ? 0 : u.length) && (e.flags |= 32)), (e.flags & 4) !== 0 && t ? (qa(
            e,
            e.memoizedProps.onUpdate
          ), El = a) : a !== null && (a.push.apply(a, El), El = a), _l = (e.flags & 32) !== 0 ? !0 : n;
          break;
        default:
          Na(t, e);
      }
  }
  function xl(e, t) {
    if (t.subtreeFlags & 8772)
      for (t = t.child; t !== null; )
        Vh(e, t.alternate, t), t = t.sibling;
  }
  function dn(e, t) {
    for (e = e.child; e !== null; ) {
      var l = e, n = t;
      switch (l.tag) {
        case 0:
        case 11:
        case 14:
        case 15:
          fn(4, l, l.return), dn(
            l,
            n
          );
          break;
        case 1:
          ht(l, l.return);
          var a = l.stateNode;
          typeof a.componentWillUnmount == "function" && Hh(
            l,
            l.return,
            a
          ), dn(
            l,
            n
          );
          break;
        case 27:
          (n & 2) !== 0 && eg(
            l.stateNode,
            l.type,
            l.memoizedProps
          );
        case 5:
          ht(l, l.return), l.tag !== 5 && l.tag !== 27 || Ru(l), dn(
            l,
            n
          );
          break;
        case 6:
          Ru(l);
          break;
        case 26:
          ht(l, l.return), a = l.stateNode, l.memoizedState !== null || a === null || _e || a.parentNode.removeChild(a), dn(
            l,
            n
          );
          break;
        case 22:
          l.memoizedState === null && dn(
            l,
            n
          );
          break;
        case 30:
          ht(l, l.return), dn(
            l,
            n
          );
          break;
        case 7:
          ht(l, l.return);
        default:
          dn(
            l,
            n
          );
      }
      e = e.sibling;
    }
  }
  function cl(e, t, l) {
    for (l = (t.subtreeFlags & 8772) !== 0 ? l : l & -2, t = t.child; t !== null; ) {
      var n = t.alternate, a = e, u = t, o = u.flags, d = (l & 1) !== 0;
      switch (u.tag) {
        case 0:
        case 11:
        case 15:
          cl(
            a,
            u,
            l
          ), zu(4, u);
          break;
        case 1:
          if (cl(
            a,
            u,
            l
          ), n = u, a = n.stateNode, typeof a.componentDidMount == "function")
            try {
              a.componentDidMount();
            } catch (z) {
              ze(n, n.return, z);
            }
          if (n = u, a = n.updateQueue, a !== null) {
            var p = n.stateNode;
            try {
              var w = a.shared.hiddenCallbacks;
              if (w !== null)
                for (a.shared.hiddenCallbacks = null, a = 0; a < w.length; a++)
                  wd(w[a], p);
            } catch (z) {
              ze(n, n.return, z);
            }
          }
          d && o & 64 && Uh(u), Tl(u, u.return);
          break;
        case 27:
          (l & 2) !== 0 && Lh(u);
        case 5:
          u.tag !== 5 && u.tag !== 27 || qh(u), cl(
            a,
            u,
            l
          ), d && n === null && o & 4 && Tc(u), Tl(u, u.return);
          break;
        case 6:
          qh(u);
          break;
        case 26:
          p = u.stateNode, u.memoizedState !== null || p === null || it || yr(
            Lu(p.ownerDocument),
            u.type,
            p
          ), cl(
            a,
            u,
            l
          ), d && n === null && o & 4 && Tc(u), Tl(u, u.return);
          break;
        case 12:
          cl(
            a,
            u,
            l
          );
          break;
        case 31:
          cl(
            a,
            u,
            l
          ), d && o & 4 && Wh(a, u);
          break;
        case 13:
          cl(
            a,
            u,
            l
          ), d && o & 4 && Fh(a, u);
          break;
        case 22:
          u.memoizedState === null && cl(
            a,
            u,
            l
          ), Tl(u, u.return);
          break;
        case 30:
          cl(
            a,
            u,
            l
          ), Tl(u, u.return);
          break;
        case 7:
          Tl(u, u.return);
        default:
          cl(
            a,
            u,
            l
          );
      }
      t = t.sibling;
    }
  }
  function Dc(e, t) {
    var l = null;
    e !== null && e.memoizedState !== null && e.memoizedState.cachePool !== null && (l = e.memoizedState.cachePool.pool), e = null, t.memoizedState !== null && t.memoizedState.cachePool !== null && (e = t.memoizedState.cachePool.pool), e !== l && (e != null && e.refCount++, l != null && gu(l));
  }
  function Uc(e, t) {
    e = null, t.alternate !== null && (e = t.alternate.memoizedState.cache), t = t.memoizedState.cache, t !== e && (t.refCount++, e != null && gu(e));
  }
  function Pt(e, t, l, n) {
    var a = (l & 335544064) === l;
    if (t.subtreeFlags & (a ? 10262 : 10256))
      for (t = t.child; t !== null; )
        lm(
          e,
          t,
          l,
          n
        ), t = t.sibling;
    else a && Qh(t);
  }
  function lm(e, t, l, n) {
    var a = (l & 335544064) === l;
    a && t.alternate === null && t.return !== null && t.return.alternate !== null && is(t);
    var u = t.flags;
    switch (t.tag) {
      case 0:
      case 11:
      case 15:
        Pt(
          e,
          t,
          l,
          n
        ), u & 2048 && zu(9, t);
        break;
      case 1:
        Pt(
          e,
          t,
          l,
          n
        );
        break;
      case 3:
        Pt(
          e,
          t,
          l,
          n
        ), a && kc && (e = e.containerInfo, e = e.nodeType === 9 ? e.body : e.nodeName === "HTML" ? e.ownerDocument.body : e, e.style.viewTransitionName === "root" && (e.style.viewTransitionName = ""), e = e.ownerDocument.documentElement, e !== null && e.style.viewTransitionName === "none" && (e.style.viewTransitionName = "")), u & 2048 && (u = null, t.alternate !== null && (u = t.alternate.memoizedState.cache), t = t.memoizedState.cache, t !== u && (t.refCount++, u != null && gu(u)));
        break;
      case 12:
        if (u & 2048) {
          Pt(
            e,
            t,
            l,
            n
          ), u = t.stateNode;
          try {
            var o = t.memoizedProps, d = o.id, p = o.onPostCommit;
            typeof p == "function" && p(
              d,
              t.alternate === null ? "mount" : "update",
              u.passiveEffectDuration,
              -0
            );
          } catch (w) {
            ze(t, t.return, w);
          }
        } else
          Pt(
            e,
            t,
            l,
            n
          );
        break;
      case 31:
        Pt(
          e,
          t,
          l,
          n
        );
        break;
      case 13:
        Pt(
          e,
          t,
          l,
          n
        );
        break;
      case 23:
        break;
      case 22:
        o = t.stateNode, d = t.alternate, t.memoizedState !== null ? (a && d !== null && d.memoizedState === null && is(d), o._visibility & 2 ? Pt(
          e,
          t,
          l,
          n
        ) : ku(
          e,
          t
        )) : (a && d !== null && d.memoizedState !== null && is(t), o._visibility & 2 ? Pt(
          e,
          t,
          l,
          n
        ) : (o._visibility |= 2, ka(
          e,
          t,
          l,
          n,
          (t.subtreeFlags & 10256) !== 0 || !1
        ))), u & 2048 && Dc(d, t);
        break;
      case 24:
        Pt(
          e,
          t,
          l,
          n
        ), u & 2048 && Uc(t.alternate, t);
        break;
      case 30:
        a && (u = t.alternate, u !== null && (wl(u.child, !0), wl(t.child, !0))), Pt(
          e,
          t,
          l,
          n
        );
        break;
      default:
        Pt(
          e,
          t,
          l,
          n
        );
    }
  }
  function ka(e, t, l, n, a) {
    for (a = a && ((t.subtreeFlags & 10256) !== 0 || !1), t = t.child; t !== null; ) {
      var u = e, o = t, d = l, p = n, w = o.flags;
      switch (o.tag) {
        case 0:
        case 11:
        case 15:
          ka(
            u,
            o,
            d,
            p,
            a
          ), zu(8, o);
          break;
        case 23:
          break;
        case 22:
          var z = o.stateNode;
          o.memoizedState !== null ? z._visibility & 2 ? ka(
            u,
            o,
            d,
            p,
            a
          ) : ku(
            u,
            o
          ) : (z._visibility |= 2, ka(
            u,
            o,
            d,
            p,
            a
          )), a && w & 2048 && Dc(
            o.alternate,
            o
          );
          break;
        case 24:
          ka(
            u,
            o,
            d,
            p,
            a
          ), a && w & 2048 && Uc(o.alternate, o);
          break;
        default:
          ka(
            u,
            o,
            d,
            p,
            a
          );
      }
      t = t.sibling;
    }
  }
  function ku(e, t) {
    if (t.subtreeFlags & 10256)
      for (t = t.child; t !== null; ) {
        var l = e, n = t, a = n.flags;
        switch (n.tag) {
          case 22:
            ku(l, n), a & 2048 && Dc(
              n.alternate,
              n
            );
            break;
          case 24:
            ku(l, n), a & 2048 && Uc(n.alternate, n);
            break;
          default:
            ku(l, n);
        }
        t = t.sibling;
      }
  }
  var Jn = 8192;
  function $n(e, t, l) {
    if (e.subtreeFlags & Jn)
      for (e = e.child; e !== null; )
        nm(
          e,
          t,
          l
        ), e = e.sibling;
  }
  function nm(e, t, l) {
    switch (e.tag) {
      case 26:
        $n(
          e,
          t,
          l
        ), e.flags & Jn && (e.memoizedState !== null ? pv(
          l,
          ol,
          e.memoizedState,
          e.memoizedProps
        ) : (e = e.stateNode, (t & 335544128) === t && rg(l, e)));
        break;
      case 5:
        $n(
          e,
          t,
          l
        ), e.flags & Jn && (e = e.stateNode, (t & 335544128) === t && rg(l, e));
        break;
      case 3:
      case 4:
        var n = ol;
        ol = Lu(e.stateNode.containerInfo), $n(
          e,
          t,
          l
        ), ol = n;
        break;
      case 22:
        e.memoizedState === null && (n = e.alternate, n !== null && n.memoizedState !== null ? (n = Jn, Jn = 16777216, $n(
          e,
          t,
          l
        ), Jn = n) : $n(
          e,
          t,
          l
        ));
        break;
      case 30:
        if ((e.flags & Jn) !== 0 && (n = e.memoizedProps.name, n != null && n !== "auto")) {
          var a = e.stateNode;
          a.paired = null, jt === null && (jt = /* @__PURE__ */ new Map()), jt.set(n, a);
        }
        $n(
          e,
          t,
          l
        );
        break;
      default:
        $n(
          e,
          t,
          l
        );
    }
  }
  function am(e) {
    var t = e.alternate;
    if (t !== null && (e = t.child, e !== null)) {
      t.child = null;
      do
        t = e.sibling, e.sibling = null, e = t;
      while (e !== null);
    }
  }
  function Mu(e) {
    var t = e.deletions;
    if ((e.flags & 16) !== 0) {
      if (t !== null)
        for (var l = 0; l < t.length; l++) {
          var n = t[l];
          st = n, im(
            n,
            e
          );
        }
      am(e);
    }
    if (e.subtreeFlags & 10256)
      for (e = e.child; e !== null; )
        um(e), e = e.sibling;
  }
  function um(e) {
    switch (e.tag) {
      case 0:
      case 11:
      case 15:
        Mu(e), e.flags & 2048 && fn(9, e, e.return);
        break;
      case 3:
        Mu(e);
        break;
      case 12:
        Mu(e);
        break;
      case 22:
        var t = e.stateNode;
        e.memoizedState !== null && t._visibility & 2 && (e.return === null || e.return.tag !== 13) ? (t._visibility &= -3, rs(e)) : Mu(e);
        break;
      default:
        Mu(e);
    }
  }
  function rs(e) {
    var t = e.deletions;
    if ((e.flags & 16) !== 0) {
      if (t !== null)
        for (var l = 0; l < t.length; l++) {
          var n = t[l];
          st = n, im(
            n,
            e
          );
        }
      am(e);
    }
    for (e = e.child; e !== null; ) {
      switch (t = e, t.tag) {
        case 0:
        case 11:
        case 15:
          fn(8, t, t.return), rs(t);
          break;
        case 22:
          l = t.stateNode, l._visibility & 2 && (l._visibility &= -3, rs(t));
          break;
        default:
          rs(t);
      }
      e = e.sibling;
    }
  }
  function im(e, t) {
    for (; st !== null; ) {
      var l = st;
      switch (l.tag) {
        case 0:
        case 11:
        case 15:
          fn(8, l, t);
          break;
        case 23:
        case 22:
          if (l.memoizedState !== null && l.memoizedState.cachePool !== null) {
            var n = l.memoizedState.cachePool.pool;
            n != null && n.refCount++;
          }
          break;
        case 24:
          gu(l.memoizedState.cache);
      }
      if (n = l.child, n !== null) n.return = l, st = n;
      else
        e: for (l = e; st !== null; ) {
          n = st;
          var a = n.sibling, u = n.return;
          if ($h(n), n === l) {
            st = null;
            break e;
          }
          if (a !== null) {
            a.return = u, st = a;
            break e;
          }
          st = u;
        }
    }
  }
  var fy = {
    getCacheForType: function(e) {
      var t = rt($e), l = t.data.get(e);
      return l === void 0 && (l = e(), t.data.set(e, l)), l;
    },
    cacheSignal: function() {
      return rt($e).controller.signal;
    }
  }, dy = typeof WeakMap == "function" ? WeakMap : Map, Oe = 0, Ce = null, fe = null, pe = 0, Ae = 0, Lt = null, hn = !1, Ma = !1, Hc = !1, Xl = 0, Ke = 0, mn = 0, In = 0, fs = 0, Bt = 0, Ca = 0, Cu = null, Nt = null, qc = !1, ds = 0, sm = 0, hs = 1 / 0, ms = null, gn = null, Be = 0, rl = null, Wn = null, Al = 0, jc = 0, Lc = null, om = null, Da = null, Ua = null, Ha = null, Du = 0, gs = null;
  function Yt() {
    return (Oe & 2) !== 0 && pe !== 0 ? pe & -pe : X.T !== null ? $c() : ff();
  }
  function cm() {
    if (Bt === 0)
      if ((pe & 536870912) === 0 || ce) {
        var e = ci;
        ci <<= 1, (ci & 3932160) === 0 && (ci = 262144), Bt = e;
      } else Bt = 536870912;
    return e = ft.current, e !== null && (e.flags |= 32), Bt;
  }
  function qa(e, t) {
    if (t != null) {
      var l = e.stateNode, n = l.ref;
      n === null && (n = l.ref = Km(
        Ul(e.memoizedProps, l)
      )), Ua === null && (Ua = []), Ua.push(t.bind(null, n));
    }
  }
  function kt(e, t, l) {
    (e === Ce && (Ae === 2 || Ae === 9) || e.cancelPendingCommit !== null) && (ja(e, 0), pn(
      e,
      pe,
      Bt,
      !1
    )), tu(e, l), ((Oe & 2) === 0 || e !== Ce) && (e === Ce && ((Oe & 2) === 0 && (In |= l), Ke === 4 && pn(
      e,
      pe,
      Bt,
      !1
    )), zl(e));
  }
  function rm(e, t, l) {
    if ((Oe & 6) !== 0) throw Error(c(327));
    var n = !l && (t & 127) === 0 && (t & e.expiredLanes) === 0 || eu(e, t), a = n ? gy(e, t) : Yc(e, t, !0), u = n;
    do {
      if (a === 0) {
        Ma && !n && pn(e, t, 0, !1);
        break;
      } else {
        if (l = e.current.alternate, u && !hy(l)) {
          a = Yc(e, t, !1), u = !1;
          continue;
        }
        if (a === 2) {
          if (u = t, e.errorRecoveryDisabledLanes & u)
            var o = 0;
          else
            o = e.pendingLanes & -536870913, o = o !== 0 ? o : o & 536870912 ? 536870912 : 0;
          if (o !== 0) {
            t = o;
            e: {
              var d = e;
              a = Cu;
              var p = d.current.memoizedState.isDehydrated;
              if (p && (ja(d, o).flags |= 256), o = Yc(
                d,
                o,
                !1
              ), o !== 2 && o !== 6) {
                if (Hc && !p) {
                  d.errorRecoveryDisabledLanes |= u, In |= u, a = 4;
                  break e;
                }
                u = Nt, Nt = a, u !== null && (Nt === null ? Nt = u : Nt.push.apply(
                  Nt,
                  u
                ));
              }
              a = o;
            }
            if (u = !1, a !== 2) continue;
          }
        }
        if (a === 1) {
          ja(e, 0), pn(e, t, 0, !0);
          break;
        }
        e: {
          switch (n = e, u = a, u) {
            case 0:
            case 1:
              throw Error(c(345));
            case 4:
              if ((t & 4194048) !== t && (t & 62914560) !== t)
                break;
            case 6:
              pn(
                n,
                t,
                Bt,
                !hn
              );
              break e;
            case 2:
              Nt = null;
              break;
            case 3:
            case 5:
              break;
            default:
              throw Error(c(329));
          }
          if ((t & 62914560) === t && (a = ds + 300 - Le(), 10 < a)) {
            if (pn(
              n,
              t,
              Bt,
              !hn
            ), fi(n, 0, !0) !== 0) break e;
            Al = t, n.timeoutHandle = ir(
              fm.bind(
                null,
                n,
                l,
                Nt,
                ms,
                qc,
                t,
                Bt,
                In,
                Ca,
                hn,
                u,
                "Throttled",
                -0,
                0
              ),
              a
            );
            break e;
          }
          fm(
            n,
            l,
            Nt,
            ms,
            qc,
            t,
            Bt,
            In,
            Ca,
            hn,
            u,
            null,
            -0,
            0
          );
        }
      }
      break;
    } while (!0);
    zl(e);
  }
  function fm(e, t, l, n, a, u, o, d, p, w, z, k, S, x) {
    e.timeoutHandle = -1;
    var j = t.subtreeFlags, Q = (u & 335544064) === u;
    if (k = null, (Q || j & 8192 || (j & 16785408) === 16785408) && (k = {
      stylesheets: null,
      count: 0,
      imgCount: 0,
      imgBytes: 0,
      suspenseyImages: [],
      waitingForImages: !0,
      waitingForViewTransition: !1,
      unsuspend: vl
    }, jt = null, nm(
      t,
      u,
      k
    ), Q && (j = k, Q = e.containerInfo, Q = (Q.nodeType === 9 ? Q : Q.ownerDocument).__reactViewTransition, Q != null && (j.count++, j.waitingForViewTransition = !0, j = Gu.bind(j), Q.finished.then(j, j))), j = (u & 62914560) === u ? ds - Le() : (u & 4194048) === u ? sm - Le() : 0, j = yv(
      k,
      j
    ), j !== null)) {
      Al = u, e.cancelPendingCommit = j(
        bm.bind(
          null,
          e,
          t,
          u,
          l,
          n,
          a,
          o,
          d,
          p,
          w,
          z,
          k,
          null,
          S,
          x
        )
      ), pn(e, u, o, !w);
      return;
    }
    bm(
      e,
      t,
      u,
      l,
      n,
      a,
      o,
      d,
      p,
      w,
      z,
      k
    );
  }
  function hy(e) {
    for (var t = e; ; ) {
      var l = t.tag;
      if ((l === 0 || l === 11 || l === 15) && t.flags & 16384 && (l = t.updateQueue, l !== null && (l = l.stores, l !== null)))
        for (var n = 0; n < l.length; n++) {
          var a = l[n], u = a.getSnapshot;
          a = a.value;
          try {
            if (!Ht(u(), a)) return !1;
          } catch {
            return !1;
          }
        }
      if (l = t.child, t.subtreeFlags & 16384 && l !== null)
        l.return = t, t = l;
      else {
        if (t === e) break;
        for (; t.sibling === null; ) {
          if (t.return === null || t.return === e) return !0;
          t = t.return;
        }
        t.sibling.return = t.return, t = t.sibling;
      }
    }
    return !0;
  }
  function pn(e, t, l, n) {
    t = uf(e, t), t &= ~fs, t &= ~In, e.suspendedLanes |= t, e.pingedLanes &= ~t, n && (e.warmLanes |= t), n = e.expirationTimes;
    for (var a = t; 0 < a; ) {
      var u = 31 - Dt(a), o = 1 << u;
      n[u] = -1, a &= ~o;
    }
    l !== 0 && of(e, l, t);
  }
  function ps() {
    return (Oe & 6) === 0 ? (Uu(0), !1) : !0;
  }
  function Bc() {
    if (fe !== null) {
      if (Ae === 0)
        var e = fe.return;
      else
        e = fe, Ll = jn = null, Jo(e), Oa = null, vu = 0, e = fe;
      for (; e !== null; )
        Dh(e.alternate, e), e = e.return;
      fe = null;
    }
  }
  function ja(e, t) {
    var l = e.timeoutHandle;
    return l !== -1 && (e.timeoutHandle = -1, qy(l)), l = e.cancelPendingCommit, l !== null && (e.cancelPendingCommit = null, l()), Al = 0, Bc(), Ce = e, fe = l = ql(e.current, null), pe = t, Ae = 0, Lt = null, hn = !1, Ma = eu(e, t), Hc = !1, Ca = Bt = fs = In = mn = Ke = 0, Nt = Cu = null, qc = !1, Xl = uf(e, t), Oi(), l;
  }
  function dm(e, t) {
    ie = null, X.H = $i, t === wa || t === Ui ? (t = bd(), Ae = 3) : t === Uo ? (t = bd(), Ae = 4) : Ae = t === cc ? 8 : t !== null && typeof t == "object" && typeof t.then == "function" ? 6 : 1, Lt = t, fe === null && (Ke = 1, Ii(
      e,
      $t(t, e.current)
    ));
  }
  function hm() {
    var e = ft.current;
    return e === null ? !0 : (pe & 4194048) === pe ? vt === null : (pe & 62914560) === pe || (pe & 536870912) !== 0 ? e === vt : !1;
  }
  function mm() {
    var e = X.H;
    return X.H = $i, e === null ? $i : e;
  }
  function gm() {
    var e = X.A;
    return X.A = fy, e;
  }
  function ys() {
    Ke = 4, hn || (pe & 4194048) !== pe && ft.current !== null || (Ma = !0), (mn & 134217727) === 0 && (In & 134217727) === 0 || Ce === null || pn(
      Ce,
      pe,
      Bt,
      !1
    );
  }
  function Yc(e, t, l) {
    var n = Oe;
    Oe |= 2;
    var a = mm(), u = gm();
    (Ce !== e || pe !== t) && (ms = null, ja(e, t)), t = !1;
    var o = Ke;
    e: do
      try {
        if (Ae !== 0 && fe !== null) {
          var d = fe, p = Lt;
          switch (Ae) {
            case 8:
              Bc(), o = 6;
              break e;
            case 3:
            case 2:
            case 9:
            case 6:
              ft.current === null && (t = !0);
              var w = Ae;
              if (Ae = 0, Lt = null, La(e, d, p, w), l && Ma) {
                o = 0;
                break e;
              }
              break;
            default:
              w = Ae, Ae = 0, Lt = null, La(e, d, p, w);
          }
        }
        my(), o = Ke;
        break;
      } catch (z) {
        dm(e, z);
      }
    while (!0);
    return t && e.shellSuspendCounter++, Ll = jn = null, Oe = n, X.H = a, X.A = u, fe === null && (Ce = null, pe = 0, Oi()), o;
  }
  function my() {
    for (; fe !== null; ) pm(fe);
  }
  function gy(e, t) {
    var l = Oe;
    Oe |= 2;
    var n = mm(), a = gm();
    Ce !== e || pe !== t ? (ms = null, hs = Le() + 500, ja(e, t)) : Ma = eu(
      e,
      t
    );
    e: do
      try {
        if (Ae !== 0 && fe !== null) {
          t = fe;
          var u = Lt;
          t: switch (Ae) {
            case 1:
              Ae = 0, Lt = null, La(e, t, u, 1);
              break;
            case 2:
            case 9:
              if (yd(u)) {
                Ae = 0, Lt = null, ym(t);
                break;
              }
              t = function() {
                Ae !== 2 && Ae !== 9 || Ce !== e || (Ae = 7), zl(e);
              }, u.then(t, t);
              break e;
            case 3:
              Ae = 7;
              break e;
            case 4:
              Ae = 5;
              break e;
            case 7:
              yd(u) ? (Ae = 0, Lt = null, ym(t)) : (Ae = 0, Lt = null, La(e, t, u, 7));
              break;
            case 5:
              var o = null;
              switch (fe.tag) {
                case 26:
                  o = fe.memoizedState;
                case 5:
                case 27:
                  var d = fe;
                  if (o ? og(o) : d.stateNode.complete) {
                    Ae = 0, Lt = null;
                    var p = d.sibling;
                    if (p !== null) fe = p;
                    else {
                      var w = d.return;
                      w !== null ? (fe = w, vs(w)) : fe = null;
                    }
                    break t;
                  }
              }
              Ae = 0, Lt = null, La(e, t, u, 5);
              break;
            case 6:
              Ae = 0, Lt = null, La(e, t, u, 6);
              break;
            case 8:
              Bc(), Ke = 6;
              break e;
            default:
              throw Error(c(462));
          }
        }
        py();
        break;
      } catch (z) {
        dm(e, z);
      }
    while (!0);
    return Ll = jn = null, X.H = n, X.A = a, Oe = l, fe !== null ? 0 : (Ce = null, pe = 0, Oi(), Ke);
  }
  function py() {
    for (; fe !== null && !pl(); )
      pm(fe);
  }
  function pm(e) {
    var t = Mh(e.alternate, e, Xl);
    e.memoizedProps = e.pendingProps, t === null ? vs(e) : fe = t;
  }
  function ym(e) {
    var t = e, l = t.alternate;
    switch (t.tag) {
      case 15:
      case 0:
        t = _h(
          l,
          t,
          t.pendingProps,
          t.type,
          void 0,
          pe
        );
        break;
      case 11:
        t = _h(
          l,
          t,
          t.pendingProps,
          t.type.render,
          t.ref,
          pe
        );
        break;
      case 5:
        Jo(t);
        var n = t;
        n === ut && (ce ? (Ni(n), n.tag === 5 && n.stateNode != null && (Ue = n.stateNode)) : (Ni(n), ce = !0));
      default:
        Dh(l, t), t = fe = id(t, Xl), t = Mh(l, t, Xl);
    }
    e.memoizedProps = e.pendingProps, t === null ? vs(e) : fe = t;
  }
  function La(e, t, l, n) {
    Ll = jn = null, Jo(t), Oa = null, vu = 0;
    var a = t.return;
    try {
      if (ny(
        e,
        a,
        t,
        l,
        pe
      )) {
        Ke = 1, Ii(
          e,
          $t(l, e.current)
        ), fe = null;
        return;
      }
    } catch (u) {
      if (a !== null) throw fe = a, u;
      Ke = 1, Ii(
        e,
        $t(l, e.current)
      ), fe = null;
      return;
    }
    t.flags & 32768 ? (ce || n === 1 ? e = !0 : Ma || (pe & 536870912) !== 0 ? e = !1 : (hn = e = !0, (n === 2 || n === 9 || n === 3 || n === 6) && (n = ft.current, n !== null && n.tag === 13 && (n.flags |= 16384))), vm(t, e)) : vs(t);
  }
  function vs(e) {
    var t = e;
    do {
      if ((t.flags & 32768) !== 0) {
        vm(
          t,
          hn
        );
        return;
      }
      e = t.return;
      var l = sy(
        t.alternate,
        t,
        Xl
      );
      if (l !== null) {
        fe = l;
        return;
      }
      if (t = t.sibling, t !== null) {
        fe = t;
        return;
      }
      fe = t = e;
    } while (t !== null);
    Ke === 0 && (Ke = 5);
  }
  function vm(e, t) {
    do {
      var l = oy(e.alternate, e);
      if (l !== null) {
        l.flags &= 32767, fe = l;
        return;
      }
      if (l = e.return, l !== null && (l.flags |= 32768, l.subtreeFlags = 0, l.deletions = null), !t && (e = e.sibling, e !== null)) {
        fe = e;
        return;
      }
      fe = e = l;
    } while (e !== null);
    Ke = 6, fe = null;
  }
  function bm(e, t, l, n, a, u, o, d, p, w, z, k) {
    e.cancelPendingCommit = null;
    do
      bs();
    while (Be !== 0);
    if ((Oe & 6) !== 0) throw Error(c(327));
    if (t !== null) {
      if (t === e.current) throw Error(c(177));
      e === Ce && (fe = Ce = null, pe = 0), Wn = t, rl = e, Al = l, Lc = a, om = n, yy(
        e,
        t,
        l,
        o,
        d,
        p,
        k
      );
    }
  }
  function yy(e, t, l, n, a, u, o) {
    var d = t.lanes | t.childLanes;
    if (jc = d, d |= Eo, K0(
      e,
      l,
      d,
      n,
      a,
      u
    ), Ua = null, (l & 335544064) === l ? (Ha = Xp(e), n = 10262) : (Ha = null, n = 10256), (t.subtreeFlags & n) !== 0 || (t.flags & n) !== 0 ? (e.callbackNode = null, e.callbackPriority = 0, wy(Rn, function() {
      return Xc(), null;
    })) : (e.callbackNode = null, e.callbackPriority = 0), as = !1, n = (t.flags & 13878) !== 0, (t.subtreeFlags & 13878) !== 0 || n) {
      n = X.T, X.T = null, a = ee.p, ee.p = 2, u = Oe, Oe |= 4;
      try {
        cy(e, t, l);
      } finally {
        Oe = u, ee.p = a, X.T = n;
      }
    }
    Be = 1, as ? Da = Ky(
      o,
      e.containerInfo,
      Ha,
      Gc,
      Kc,
      by,
      Qc,
      Xc,
      vy
    ) : (Gc(), Kc(), Qc());
  }
  function vy(e) {
    if (Be !== 0) {
      var t = rl.onRecoverableError;
      t(e, { componentStack: null });
    }
  }
  function by() {
    Be === 3 && (Be = 0, tm(Wn, rl), Be = 4);
  }
  function Gc() {
    if (Be === 1) {
      Be = 0;
      var e = rl, t = Wn, l = Al, n = (t.flags & 13878) !== 0;
      if ((t.subtreeFlags & 13878) !== 0 || n) {
        n = X.T, X.T = null;
        var a = ee.p;
        ee.p = 2;
        var u = Oe;
        Oe |= 4;
        try {
          Nu = ss = !1, Ph(t, e, l), l = nr;
          var o = If(e.containerInfo), d = l.focusedElem, p = l.selectionRange;
          if (o !== d && d && d.ownerDocument && $f(
            d.ownerDocument.documentElement,
            d
          )) {
            if (p !== null && yo(d)) {
              var w = p.start, z = p.end;
              if (z === void 0 && (z = w), "selectionStart" in d)
                d.selectionStart = w, d.selectionEnd = Math.min(
                  z,
                  d.value.length
                );
              else {
                var k = d.ownerDocument || document, S = k && k.defaultView || window;
                if (S.getSelection) {
                  var x = S.getSelection(), j = d.textContent.length, Q = Math.min(p.start, j), se = p.end === void 0 ? Q : Math.min(p.end, j);
                  !x.extend && Q > se && (o = se, se = Q, Q = o);
                  var E = Jf(
                    d,
                    Q
                  ), v = Jf(
                    d,
                    se
                  );
                  if (E && v && (x.rangeCount !== 1 || x.anchorNode !== E.node || x.anchorOffset !== E.offset || x.focusNode !== v.node || x.focusOffset !== v.offset)) {
                    var _ = k.createRange();
                    _.setStart(E.node, E.offset), x.removeAllRanges(), Q > se ? (x.addRange(_), x.extend(v.node, v.offset)) : (_.setEnd(v.node, v.offset), x.addRange(_));
                  }
                }
              }
            }
            for (k = [], x = d; x = x.parentNode; )
              x.nodeType === 1 && k.push({
                element: x,
                left: x.scrollLeft,
                top: x.scrollTop
              });
            for (typeof d.focus == "function" && d.focus(), d = 0; d < k.length; d++) {
              var N = k[d];
              N.element.scrollLeft = N.left, N.element.scrollTop = N.top;
            }
          }
          Va = !!lr, nr = lr = null;
        } finally {
          Oe = u, ee.p = a, X.T = n;
        }
      }
      e.current = t, Be = 2;
    }
  }
  function Kc() {
    if (Be === 2) {
      Be = 0;
      var e = rl, t = Wn, l = (t.flags & 8772) !== 0;
      if ((t.subtreeFlags & 8772) !== 0 || l) {
        l = X.T, X.T = null;
        var n = ee.p;
        ee.p = 2;
        var a = Oe;
        Oe |= 4;
        try {
          Vh(e, t.alternate, t);
        } finally {
          Oe = a, ee.p = n, X.T = l;
        }
      }
      Be = 3;
    }
  }
  function Qc() {
    if (Be === 4 || Be === 3) {
      Be = 0;
      var e = Da;
      Da = null, _t();
      var t = rl, l = Wn, n = Al, a = om, u = (n & 335544064) === n ? 10262 : 10256;
      if ((l.subtreeFlags & u) !== 0 || (l.flags & u) !== 0 ? Be = 5 : (Be = 0, Wn = rl = null, Sm(t, t.pendingLanes)), u = t.pendingLanes, u === 0 && (gn = null), Fs(n), l = l.stateNode, Ct && typeof Ct.onCommitFiberRoot == "function")
        try {
          Ct.onCommitFiberRoot(
            Pa,
            l,
            void 0,
            (l.current.flags & 128) === 128
          );
        } catch {
        }
      if (a !== null) {
        l = X.T, u = ee.p, ee.p = 2, X.T = null;
        try {
          for (var o = t.onRecoverableError, d = 0; d < a.length; d++) {
            var p = a[d];
            o(p.value, {
              componentStack: p.stack
            });
          }
        } finally {
          X.T = l, ee.p = u;
        }
      }
      if (a = Ua, o = Ha, Ha = null, a !== null && (Ua = null, o === null && (o = []), e !== null))
        for (p = 0; p < a.length; p++)
          l = (0, a[p])(
            o
          ), l !== void 0 && e.finished.finally(l);
      (Al & 3) !== 0 && bs(), zl(t), u = t.pendingLanes, (n & 261930) !== 0 && (u & 42) !== 0 ? t === gs ? Du++ : (Du = 0, gs = t) : (Du = 0, gs = null), Uu(0);
    }
  }
  function Sm(e, t) {
    (e.pooledCacheLanes &= t) === 0 && (t = e.pooledCache, t != null && (e.pooledCache = null, gu(t)));
  }
  function bs() {
    return Da !== null && (Da.skipTransition(), Da = null), Gc(), Kc(), Qc(), Xc();
  }
  function Xc() {
    if (Be !== 5) return !1;
    var e = rl, t = jc;
    jc = 0;
    var l = Fs(Al), n = X.T, a = ee.p;
    try {
      ee.p = 32 > l ? 32 : l, X.T = null, l = Lc, Lc = null;
      var u = rl, o = Al;
      if (Be = 0, Wn = rl = null, Al = 0, (Oe & 6) !== 0) throw Error(c(331));
      var d = Oe;
      if (Oe |= 4, um(u.current), lm(
        u,
        u.current,
        o,
        l
      ), Oe = d, Uu(0, !1), Ct && typeof Ct.onPostCommitFiberRoot == "function")
        try {
          Ct.onPostCommitFiberRoot(Pa, u);
        } catch {
        }
      return !0;
    } finally {
      ee.p = a, X.T = n, Sm(e, t);
    }
  }
  function Tm(e, t, l) {
    t = $t(l, t), t = oc(e.stateNode, t, 2), e = sn(e, t, 2), e !== null && (tu(e, 2), zl(e));
  }
  function ze(e, t, l) {
    if (e.tag === 3)
      Tm(e, e, l);
    else
      for (; t !== null; ) {
        if (t.tag === 3) {
          Tm(
            t,
            e,
            l
          );
          break;
        } else if (t.tag === 1) {
          var n = t.stateNode;
          if (typeof t.type.getDerivedStateFromError == "function" || typeof n.componentDidCatch == "function" && (gn === null || !gn.has(n))) {
            e = $t(l, e), l = yh(2), n = sn(t, l, 2), n !== null && (vh(
              l,
              n,
              t,
              e
            ), tu(n, 2), zl(n));
            break;
          }
        }
        t = t.return;
      }
  }
  function Zc(e, t, l) {
    var n = e.pingCache;
    if (n === null) {
      n = e.pingCache = new dy();
      var a = /* @__PURE__ */ new Set();
      n.set(t, a);
    } else
      a = n.get(t), a === void 0 && (a = /* @__PURE__ */ new Set(), n.set(t, a));
    a.has(l) || (Hc = !0, a.add(l), e = Sy.bind(null, e, t, l), t.then(e, e));
  }
  function Sy(e, t, l) {
    var n = e.pingCache;
    n !== null && n.delete(t), e.pingedLanes |= e.suspendedLanes & l, e.warmLanes &= ~l, Ce === e && (pe & l) === l && ((Ke === 4 || Ke === 3 && (pe & 62914560) === pe && 300 > Le() - ds) && (Oe & 2) === 0 ? ja(e, 0) : fs |= l, Ca === pe && (Ca = 0)), zl(e);
  }
  function Em(e, t) {
    t === 0 && (t = sf()), e = Un(e, t), e !== null && (tu(e, t), zl(e));
  }
  function Ty(e) {
    var t = e.memoizedState, l = 0;
    t !== null && (l = t.retryLane), Em(e, l);
  }
  function Ey(e, t) {
    var l = 0;
    switch (e.tag) {
      case 31:
      case 13:
        var n = e.stateNode, a = e.memoizedState;
        a !== null && (l = a.retryLane);
        break;
      case 19:
        n = e.stateNode;
        break;
      case 22:
        n = e.stateNode._retryCache;
        break;
      default:
        throw Error(c(314));
    }
    n !== null && n.delete(t), Em(e, l);
  }
  function wy(e, t) {
    return ul(e, t);
  }
  var Ba = null, Ya = null, Vc = !1, Ss = !1, Jc = !1, yn = 0;
  function zl(e) {
    e !== Ya && e.next === null && (Ya === null ? Ba = Ya = e : Ya = Ya.next = e), Ss = !0, Vc || (Vc = !0, _y());
  }
  function Uu(e, t) {
    if (!Jc && Ss) {
      Jc = !0;
      do
        for (var l = !1, n = Ba; n !== null; ) {
          if (e !== 0) {
            var a = n.pendingLanes;
            if (a === 0) var u = 0;
            else {
              var o = n.suspendedLanes, d = n.pingedLanes;
              u = (1 << 31 - Dt(42 | e) + 1) - 1, u &= a & ~(o & ~d), u = u & 201326741 ? u & 201326741 | 1 : u ? u | 2 : 0;
            }
            u !== 0 && (l = !0, xm(n, u));
          } else
            u = pe, u = fi(
              n,
              n === Ce ? u : 0,
              n.cancelPendingCommit !== null || n.timeoutHandle !== -1
            ), (u & 3) === 0 || eu(n, u) || (l = !0, xm(n, u));
          n = n.next;
        }
      while (l);
      Jc = !1;
    }
  }
  function Oy() {
    wm();
  }
  function wm() {
    Ss = Vc = !1;
    var e = 0;
    yn !== 0 && Hy() && (e = yn);
    for (var t = Le(), l = null, n = Ba; n !== null; ) {
      var a = n.next, u = Om(n, t);
      u === 0 ? (n.next = null, l === null ? Ba = a : l.next = a, a === null && (Ya = l)) : (l = n, (e !== 0 || (u & 3) !== 0) && (Ss = !0)), n = a;
    }
    Be !== 0 && Be !== 5 || Uu(e), yn !== 0 && (yn = 0);
  }
  function Om(e, t) {
    for (var l = e.suspendedLanes, n = e.pingedLanes, a = e.expirationTimes, u = e.pendingLanes & -62914561; 0 < u; ) {
      var o = 31 - Dt(u), d = 1 << o, p = a[o];
      p === -1 ? ((d & l) === 0 || (d & n) !== 0) && (a[o] = G0(d, t)) : p <= t && (e.expiredLanes |= d), u &= ~d;
    }
    if (t = Ce, l = pe, l = fi(
      e,
      e === t ? l : 0,
      e.cancelPendingCommit !== null || e.timeoutHandle !== -1
    ), n = e.callbackNode, l === 0 || e === t && (Ae === 2 || Ae === 9) || e.cancelPendingCommit !== null)
      return n !== null && n !== null && Xe(n), e.callbackNode = null, e.callbackPriority = 0;
    if ((l & 3) === 0 || eu(e, l)) {
      if (t = l & -l, t === e.callbackPriority) return t;
      switch (n !== null && Xe(n), Fs(l)) {
        case 2:
        case 8:
          l = $l;
          break;
        case 32:
          l = Rn;
          break;
        case 268435456:
          l = af;
          break;
        default:
          l = Rn;
      }
      return n = _m.bind(null, e), l = ul(l, n), e.callbackPriority = t, e.callbackNode = l, t;
    }
    return n !== null && n !== null && Xe(n), e.callbackPriority = 2, e.callbackNode = null, 2;
  }
  function _m(e, t) {
    if (Be !== 0 && Be !== 5)
      return e.callbackNode = null, e.callbackPriority = 0, null;
    var l = e.callbackNode;
    if (bs() && e.callbackNode !== l)
      return null;
    var n = pe;
    return n = fi(
      e,
      e === Ce ? n : 0,
      e.cancelPendingCommit !== null || e.timeoutHandle !== -1
    ), n === 0 ? null : (rm(e, n, t), Om(e, Le()), e.callbackNode != null && e.callbackNode === l ? _m.bind(null, e) : null);
  }
  function xm(e, t) {
    if (bs()) return null;
    rm(e, t, !0);
  }
  function _y() {
    jy(function() {
      (Oe & 6) !== 0 ? ul(
        ot,
        Oy
      ) : wm();
    });
  }
  function $c() {
    if (yn === 0) {
      var e = Yn;
      e === 0 && (e = oi, oi <<= 1, (oi & 261888) === 0 && (oi = 256)), yn = e;
    }
    return yn;
  }
  function Am(e) {
    return e == null || typeof e == "symbol" || typeof e == "boolean" ? null : typeof e == "function" ? e : pi(e);
  }
  function xy(e, t, l, n, a) {
    if (t === "submit" && l && l.stateNode === a) {
      var u = Am(
        (a[xt] || null).action
      ), o = n.submitter;
      o && (t = (t = o[xt] || null) ? Am(t.formAction) : o.getAttribute("formAction"), t !== null && (u = t, o = null));
      var d = new Si(
        "action",
        "action",
        null,
        n,
        a
      );
      e.push({
        event: d,
        listeners: [
          {
            instance: null,
            listener: function() {
              if (n.defaultPrevented) {
                if (yn !== 0) {
                  var p = new FormData(a, o);
                  nc(
                    l,
                    {
                      pending: !0,
                      data: p,
                      method: a.method,
                      action: u
                    },
                    null,
                    p
                  );
                }
              } else
                typeof u == "function" && (d.preventDefault(), p = new FormData(a, o), nc(
                  l,
                  {
                    pending: !0,
                    data: p,
                    method: a.method,
                    action: u
                  },
                  u,
                  p
                ));
            },
            currentTarget: a
          }
        ]
      });
    }
  }
  for (var Ic = 0; Ic < To.length; Ic++) {
    var Wc = To[Ic], Ay = Wc.toLowerCase(), zy = Wc[0].toUpperCase() + Wc.slice(1);
    il(
      Ay,
      "on" + zy
    );
  }
  il(Pf, "onAnimationEnd"), il(ed, "onAnimationIteration"), il(td, "onAnimationStart"), il("dblclick", "onDoubleClick"), il("focusin", "onFocus"), il("focusout", "onBlur"), il(qp, "onTransitionRun"), il(jp, "onTransitionStart"), il(Lp, "onTransitionCancel"), il(ld, "onTransitionEnd"), ca("onMouseEnter", ["mouseout", "mouseover"]), ca("onMouseLeave", ["mouseout", "mouseover"]), ca("onPointerEnter", ["pointerout", "pointerover"]), ca("onPointerLeave", ["pointerout", "pointerover"]), Mn(
    "onChange",
    "change click focusin focusout input keydown keyup selectionchange".split(" ")
  ), Mn(
    "onSelect",
    "focusout contextmenu dragend focusin keydown keyup mousedown mouseup selectionchange".split(
      " "
    )
  ), Mn("onBeforeInput", [
    "compositionend",
    "keypress",
    "textInput",
    "paste"
  ]), Mn(
    "onCompositionEnd",
    "compositionend focusout keydown keypress keyup mousedown".split(" ")
  ), Mn(
    "onCompositionStart",
    "compositionstart focusout keydown keypress keyup mousedown".split(" ")
  ), Mn(
    "onCompositionUpdate",
    "compositionupdate focusout keydown keypress keyup mousedown".split(" ")
  );
  var Hu = "abort canplay canplaythrough durationchange emptied encrypted ended error loadeddata loadedmetadata loadstart pause play playing progress ratechange resize seeked seeking stalled suspend timeupdate volumechange waiting".split(
    " "
  ), Ry = new Set(
    "beforetoggle cancel close invalid load scroll scrollend toggle".split(" ").concat(Hu)
  );
  function zm(e, t) {
    t = (t & 4) !== 0;
    for (var l = 0; l < e.length; l++) {
      var n = e[l], a = n.event;
      n = n.listeners;
      e: {
        var u = void 0;
        if (t)
          for (var o = n.length - 1; 0 <= o; o--) {
            var d = n[o], p = d.instance, w = d.currentTarget;
            if (d = d.listener, p !== u && a.isPropagationStopped())
              break e;
            u = d, a.currentTarget = w;
            try {
              u(a);
            } catch (z) {
              wi(z);
            }
            a.currentTarget = null, u = p;
          }
        else
          for (o = 0; o < n.length; o++) {
            if (d = n[o], p = d.instance, w = d.currentTarget, d = d.listener, p !== u && a.isPropagationStopped())
              break e;
            u = d, a.currentTarget = w;
            try {
              u(a);
            } catch (z) {
              wi(z);
            }
            a.currentTarget = null, u = p;
          }
      }
    }
  }
  function de(e, t) {
    var l = t[hf];
    l === void 0 && (l = t[hf] = /* @__PURE__ */ new Set());
    var n = e + "__bubble";
    l.has(n) || (Rm(t, e, 2, !1), l.add(n));
  }
  function Fc(e, t, l) {
    var n = 0;
    t && (n |= 4), Rm(
      l,
      e,
      n,
      t
    );
  }
  var Ts = "_reactListening" + Math.random().toString(36).slice(2);
  function Pc(e) {
    if (!e[Ts]) {
      e[Ts] = !0, pf.forEach(function(l) {
        l !== "selectionchange" && (Ry.has(l) || Fc(l, !1, e), Fc(l, !0, e));
      });
      var t = e.nodeType === 9 ? e : e.ownerDocument;
      t === null || t[Ts] || (t[Ts] = !0, Fc("selectionchange", !1, t));
    }
  }
  function Rm(e, t, l, n) {
    switch (vg(t)) {
      case 2:
        var a = Tv;
        break;
      case 8:
        a = Ev;
        break;
      default:
        a = br;
    }
    l = a.bind(
      null,
      t,
      l,
      e
    ), a = void 0, !io || t !== "touchstart" && t !== "touchmove" && t !== "wheel" || (a = !0), n ? a !== void 0 ? e.addEventListener(t, l, {
      capture: !0,
      passive: a
    }) : e.addEventListener(t, l, !0) : a !== void 0 ? e.addEventListener(t, l, {
      passive: a
    }) : e.addEventListener(t, l, !1);
  }
  function er(e, t, l, n, a) {
    var u = n;
    if ((t & 1) === 0 && (t & 2) === 0 && n !== null)
      e: for (; ; ) {
        if (n === null) return;
        var o = n.tag;
        if (o === 3 || o === 4) {
          var d = n.stateNode.containerInfo;
          if (d === a) break;
          if (o === 4)
            for (o = n.return; o !== null; ) {
              var p = o.tag;
              if ((p === 3 || p === 4) && o.stateNode.containerInfo === a)
                return;
              o = o.return;
            }
          for (; d !== null; ) {
            if (o = kn(d), o === null) return;
            if (p = o.tag, p === 5 || p === 6 || p === 26 || p === 27) {
              n = u = o;
              continue e;
            }
            d = d.parentNode;
          }
        }
        n = n.return;
      }
    Rf(function() {
      var w = u, z = ao(l), k = [];
      e: {
        var S = nd.get(e);
        if (S !== void 0) {
          var x = Si, j = e;
          switch (e) {
            case "keypress":
              if (vi(l) === 0) break e;
            case "keydown":
            case "keyup":
              x = hp;
              break;
            case "focusin":
              j = "focus", x = ro;
              break;
            case "focusout":
              j = "blur", x = ro;
              break;
            case "beforeblur":
            case "afterblur":
              x = ro;
              break;
            case "click":
              if (l.button === 2) break e;
            case "auxclick":
            case "dblclick":
            case "mousedown":
            case "mousemove":
            case "mouseup":
            case "mouseout":
            case "mouseover":
            case "contextmenu":
              x = Mf;
              break;
            case "drag":
            case "dragend":
            case "dragenter":
            case "dragexit":
            case "dragleave":
            case "dragover":
            case "dragstart":
            case "drop":
              x = tp;
              break;
            case "touchcancel":
            case "touchend":
            case "touchmove":
            case "touchstart":
              x = vp;
              break;
            case Pf:
            case ed:
            case td:
              x = ap;
              break;
            case ld:
              x = Sp;
              break;
            case "scroll":
            case "scrollend":
              x = P0;
              break;
            case "wheel":
              x = Ep;
              break;
            case "copy":
            case "cut":
            case "paste":
              x = ip;
              break;
            case "gotpointercapture":
            case "lostpointercapture":
            case "pointercancel":
            case "pointerdown":
            case "pointermove":
            case "pointerout":
            case "pointerover":
            case "pointerup":
              x = Df;
              break;
            case "submit":
              x = pp;
              break;
            case "toggle":
            case "beforetoggle":
              x = Op;
          }
          var Q = (t & 4) !== 0, se = !Q && (e === "scroll" || e === "scrollend"), E = Q ? S !== null ? S + "Capture" : null : S;
          Q = [];
          for (var v = w, _; v !== null; ) {
            var N = v;
            if (_ = N.stateNode, N = N.tag, N !== 5 && N !== 26 && N !== 27 || _ === null || E === null || (N = au(v, E), N != null && Q.push(
              qu(v, N, _)
            )), se) break;
            v = v.return;
          }
          0 < Q.length && (S = new x(
            S,
            j,
            null,
            l,
            z
          ), k.push({ event: S, listeners: Q }));
        }
      }
      if ((t & 7) === 0) {
        e: {
          if (x = e === "mouseover" || e === "pointerover", S = e === "mouseout" || e === "pointerout", x && l !== no && (j = l.relatedTarget || l.fromElement) && (kn(j) || j[ia]))
            break e;
          (S || x) && (j = z.window === z ? z : (x = z.ownerDocument) ? x.defaultView || x.parentWindow : window, S ? (x = l.relatedTarget || l.toElement, S = w, x = x ? kn(x) : null, x !== null && (se = h(x), Q = x.tag, x !== se || Q !== 5 && Q !== 27 && Q !== 6) && (x = null)) : (S = null, x = w), S !== x && (Q = Mf, N = "onMouseLeave", E = "onMouseEnter", v = "mouse", (e === "pointerout" || e === "pointerover") && (Q = Df, N = "onPointerLeave", E = "onPointerEnter", v = "pointer"), se = S == null ? j : nu(S), _ = x == null ? j : nu(x), j = new Q(
            N,
            v + "leave",
            S,
            l,
            z
          ), j.target = se, j.relatedTarget = _, N = null, kn(z) === w && (Q = new Q(
            E,
            v + "enter",
            x,
            l,
            z
          ), Q.target = _, Q.relatedTarget = se, N = Q), se = N, Q = S && x ? he(
            S,
            x,
            Ny
          ) : null, S !== null && Nm(
            k,
            j,
            S,
            Q,
            !1
          ), x !== null && se !== null && Nm(
            k,
            se,
            x,
            Q,
            !0
          )));
        }
        e: {
          if (S = w ? nu(w) : window, x = S.nodeName && S.nodeName.toLowerCase(), x === "select" || x === "input" && S.type === "file")
            var G = Gf;
          else if (Bf(S))
            if (Kf)
              G = Dp;
            else {
              G = Mp;
              var ye = kp;
            }
          else
            x = S.nodeName, !x || x.toLowerCase() !== "input" || S.type !== "checkbox" && S.type !== "radio" ? w && lo(w.elementType) && (G = Gf) : G = Cp;
          if (G && (G = G(e, w))) {
            Yf(
              k,
              G,
              l,
              z
            );
            break e;
          }
          ye && ye(e, S, w);
        }
        switch (ye = w ? nu(w) : window, e) {
          case "focusin":
            (Bf(ye) || ye.contentEditable === "true") && (ga = ye, vo = w, du = null);
            break;
          case "focusout":
            du = vo = ga = null;
            break;
          case "mousedown":
            bo = !0;
            break;
          case "contextmenu":
          case "mouseup":
          case "dragend":
            bo = !1, Wf(k, l, z);
            break;
          case "selectionchange":
            if (Hp) break;
          case "keydown":
          case "keyup":
            Wf(k, l, z);
        }
        var J;
        if (ho)
          e: {
            switch (e) {
              case "compositionstart":
                var F = "onCompositionStart";
                break e;
              case "compositionend":
                F = "onCompositionEnd";
                break e;
              case "compositionupdate":
                F = "onCompositionUpdate";
                break e;
            }
            F = void 0;
          }
        else
          ma ? jf(e, l) && (F = "onCompositionEnd") : e === "keydown" && l.keyCode === 229 && (F = "onCompositionStart");
        F && (Uf && l.locale !== "ko" && (ma || F !== "onCompositionStart" ? F === "onCompositionEnd" && ma && (J = Nf()) : (Wl = z, so = "value" in Wl ? Wl.value : Wl.textContent, ma = !0)), ye = Es(w, F), 0 < ye.length && (F = new Cf(
          F,
          e,
          null,
          l,
          z
        ), k.push({ event: F, listeners: ye }), J ? F.data = J : (J = Lf(l), J !== null && (F.data = J)))), (J = xp ? Ap(e, l) : zp(e, l)) && (F = Es(w, "onBeforeInput"), 0 < F.length && (ye = new Cf(
          "onBeforeInput",
          "beforeinput",
          null,
          l,
          z
        ), k.push({
          event: ye,
          listeners: F
        }), ye.data = J)), xy(
          k,
          e,
          w,
          l,
          z
        );
      }
      zm(k, t);
    });
  }
  function qu(e, t, l) {
    return {
      instance: e,
      listener: t,
      currentTarget: l
    };
  }
  function Es(e, t) {
    for (var l = t + "Capture", n = []; e !== null; ) {
      var a = e, u = a.stateNode;
      if (a = a.tag, a !== 5 && a !== 26 && a !== 27 || u === null || (a = au(e, l), a != null && n.unshift(
        qu(e, a, u)
      ), a = au(e, t), a != null && n.push(
        qu(e, a, u)
      )), e.tag === 3) return n;
      e = e.return;
    }
    return [];
  }
  function Ny(e) {
    if (e === null) return null;
    do
      e = e.return;
    while (e && e.tag !== 5 && e.tag !== 27);
    return e || null;
  }
  function Nm(e, t, l, n, a) {
    for (var u = t._reactName, o = []; l !== null && l !== n; ) {
      var d = l, p = d.alternate, w = d.stateNode;
      if (d = d.tag, p !== null && p === n) break;
      d !== 5 && d !== 26 && d !== 27 || w === null || (p = w, a ? (w = au(l, u), w != null && o.unshift(
        qu(l, w, p)
      )) : a || (w = au(l, u), w != null && o.push(
        qu(l, w, p)
      ))), l = l.return;
    }
    o.length !== 0 && e.push({ event: t, listeners: o });
  }
  var ky = /\r\n?/g, My = /\u0000|\uFFFD/g;
  function km(e) {
    return (typeof e == "string" ? e : "" + e).replace(ky, `
`).replace(My, "");
  }
  function Mm(e, t) {
    return t = km(t), km(e) === t;
  }
  function Re(e, t, l, n, a, u) {
    switch (l) {
      case "children":
        if (typeof n == "string")
          t === "body" || t === "textarea" && n === "" || fa(e, n);
        else if (typeof n == "number" || typeof n == "bigint")
          t !== "body" && fa(e, "" + n);
        else return;
        break;
      case "className":
        gi(e, "class", n);
        break;
      case "tabIndex":
        gi(e, "tabindex", n);
        break;
      case "dir":
      case "role":
      case "viewBox":
      case "width":
      case "height":
        gi(e, l, n);
        break;
      case "style":
        Af(e, n, u);
        return;
      case "data":
        if (t !== "object") {
          gi(e, "data", n);
          break;
        }
      case "src":
      case "href":
        if (n === "" && (t !== "a" || l !== "href")) {
          e.removeAttribute(l);
          break;
        }
        if (n == null || typeof n == "function" || typeof n == "symbol" || typeof n == "boolean") {
          e.removeAttribute(l);
          break;
        }
        n = pi(n), e.setAttribute(l, n);
        break;
      case "action":
      case "formAction":
        if (typeof n == "function") {
          e.setAttribute(
            l,
            "javascript:throw new Error('A React form was unexpectedly submitted. If you called form.submit() manually, consider using form.requestSubmit() instead. If you\\'re trying to use event.stopPropagation() in a submit event handler, consider also calling event.preventDefault().')"
          );
          break;
        } else
          typeof u == "function" && (l === "formAction" ? (t !== "input" && Re(e, t, "name", a.name, a, null), Re(
            e,
            t,
            "formEncType",
            a.formEncType,
            a,
            null
          ), Re(
            e,
            t,
            "formMethod",
            a.formMethod,
            a,
            null
          ), Re(
            e,
            t,
            "formTarget",
            a.formTarget,
            a,
            null
          )) : (Re(e, t, "encType", a.encType, a, null), Re(e, t, "method", a.method, a, null), Re(e, t, "target", a.target, a, null)));
        if (n == null || typeof n == "symbol" || typeof n == "boolean") {
          e.removeAttribute(l);
          break;
        }
        n = pi(n), e.setAttribute(l, n);
        break;
      case "onClick":
        n != null && (e.onclick = vl);
        return;
      case "onScroll":
        n != null && de("scroll", e);
        return;
      case "onScrollEnd":
        n != null && de("scrollend", e);
        return;
      case "dangerouslySetInnerHTML":
        if (n != null) {
          if (typeof n != "object" || !("__html" in n))
            throw Error(c(61));
          if (l = n.__html, l != null) {
            if (a.children != null) throw Error(c(60));
            u?.__html !== l && (e.innerHTML = l);
          }
        }
        break;
      case "multiple":
        e.multiple = n && typeof n != "function" && typeof n != "symbol";
        break;
      case "muted":
        e.muted = n && typeof n != "function" && typeof n != "symbol";
        break;
      case "suppressContentEditableWarning":
      case "suppressHydrationWarning":
      case "defaultValue":
      case "defaultChecked":
      case "innerHTML":
      case "ref":
        break;
      case "autoFocus":
        break;
      case "xlinkHref":
        if (n == null || typeof n == "function" || typeof n == "boolean" || typeof n == "symbol") {
          e.removeAttribute("xlink:href");
          break;
        }
        l = pi(n), e.setAttributeNS(
          "http://www.w3.org/1999/xlink",
          "xlink:href",
          l
        );
        break;
      case "contentEditable":
      case "spellCheck":
      case "draggable":
      case "value":
      case "autoReverse":
      case "externalResourcesRequired":
      case "focusable":
      case "preserveAlpha":
        n != null && typeof n != "function" && typeof n != "symbol" ? e.setAttribute(l, n) : e.removeAttribute(l);
        break;
      case "inert":
      case "allowFullScreen":
      case "async":
      case "autoPlay":
      case "controls":
      case "credentialless":
      case "default":
      case "defer":
      case "disabled":
      case "disablePictureInPicture":
      case "disableRemotePlayback":
      case "formNoValidate":
      case "hidden":
      case "loop":
      case "noModule":
      case "noValidate":
      case "open":
      case "playsInline":
      case "readOnly":
      case "required":
      case "reversed":
      case "scoped":
      case "seamless":
      case "itemScope":
        n && typeof n != "function" && typeof n != "symbol" ? e.setAttribute(l, "") : e.removeAttribute(l);
        break;
      case "capture":
      case "download":
        n === !0 ? e.setAttribute(l, "") : n !== !1 && n != null && typeof n != "function" && typeof n != "symbol" ? e.setAttribute(l, n) : e.removeAttribute(l);
        break;
      case "cols":
      case "rows":
      case "size":
      case "span":
        n != null && typeof n != "function" && typeof n != "symbol" && !isNaN(n) && 1 <= n ? e.setAttribute(l, n) : e.removeAttribute(l);
        break;
      case "rowSpan":
      case "start":
        n == null || typeof n == "function" || typeof n == "symbol" || isNaN(n) ? e.removeAttribute(l) : e.setAttribute(l, n);
        break;
      case "popover":
        de("beforetoggle", e), de("toggle", e), mi(e, "popover", n);
        break;
      case "xlinkActuate":
        Cl(
          e,
          "http://www.w3.org/1999/xlink",
          "xlink:actuate",
          n
        );
        break;
      case "xlinkArcrole":
        Cl(
          e,
          "http://www.w3.org/1999/xlink",
          "xlink:arcrole",
          n
        );
        break;
      case "xlinkRole":
        Cl(
          e,
          "http://www.w3.org/1999/xlink",
          "xlink:role",
          n
        );
        break;
      case "xlinkShow":
        Cl(
          e,
          "http://www.w3.org/1999/xlink",
          "xlink:show",
          n
        );
        break;
      case "xlinkTitle":
        Cl(
          e,
          "http://www.w3.org/1999/xlink",
          "xlink:title",
          n
        );
        break;
      case "xlinkType":
        Cl(
          e,
          "http://www.w3.org/1999/xlink",
          "xlink:type",
          n
        );
        break;
      case "xmlBase":
        Cl(
          e,
          "http://www.w3.org/XML/1998/namespace",
          "xml:base",
          n
        );
        break;
      case "xmlLang":
        Cl(
          e,
          "http://www.w3.org/XML/1998/namespace",
          "xml:lang",
          n
        );
        break;
      case "xmlSpace":
        Cl(
          e,
          "http://www.w3.org/XML/1998/namespace",
          "xml:space",
          n
        );
        break;
      case "is":
        mi(e, "is", n);
        break;
      case "innerText":
      case "textContent":
        return;
      default:
        if (!(2 < l.length) || l[0] !== "o" && l[0] !== "O" || l[1] !== "n" && l[1] !== "N")
          l = W0.get(l) || l, mi(e, l, n);
        else return;
    }
    Ee = !0;
  }
  function tr(e, t, l, n, a, u) {
    switch (l) {
      case "style":
        Af(e, n, u);
        return;
      case "dangerouslySetInnerHTML":
        if (n != null) {
          if (typeof n != "object" || !("__html" in n))
            throw Error(c(61));
          if (l = n.__html, l != null) {
            if (a.children != null) throw Error(c(60));
            u?.__html !== l && (e.innerHTML = l);
          }
        }
        break;
      case "children":
        if (typeof n == "string") fa(e, n);
        else if (typeof n == "number" || typeof n == "bigint")
          fa(e, "" + n);
        else return;
        break;
      case "onScroll":
        n != null && de("scroll", e);
        return;
      case "onScrollEnd":
        n != null && de("scrollend", e);
        return;
      case "onClick":
        n != null && (e.onclick = vl);
        return;
      case "suppressContentEditableWarning":
      case "suppressHydrationWarning":
      case "innerHTML":
      case "ref":
        return;
      case "innerText":
      case "textContent":
        return;
      default:
        if (!yf.hasOwnProperty(l))
          e: {
            if (l[0] === "o" && l[1] === "n" && (a = l.endsWith("Capture"), u = l.slice(2, a ? l.length - 7 : void 0), t = e[xt] || null, t = t != null ? t[l] : null, typeof t == "function" && e.removeEventListener(u, t, a), typeof n == "function")) {
              typeof t != "function" && t !== null && (l in e ? e[l] = null : e.hasAttribute(l) && e.removeAttribute(l)), e.addEventListener(u, n, a);
              break e;
            }
            Ee = !0, l in e ? e[l] = n : n === !0 ? e.setAttribute(l, "") : mi(e, l, n);
          }
        return;
    }
    Ee = !0;
  }
  function mt(e, t, l) {
    switch (t) {
      case "div":
      case "span":
      case "svg":
      case "path":
      case "a":
      case "g":
      case "p":
      case "li":
        break;
      case "img":
        de("error", e), de("load", e);
        var n = !1, a = !1, u;
        for (u in l)
          if (l.hasOwnProperty(u)) {
            var o = l[u];
            if (o != null)
              switch (u) {
                case "src":
                  n = !0;
                  break;
                case "srcSet":
                  a = !0;
                  break;
                case "children":
                case "dangerouslySetInnerHTML":
                  throw Error(c(137, t));
                default:
                  Re(e, t, u, o, l, null);
              }
          }
        a && Re(e, t, "srcSet", l.srcSet, l, null), n && Re(e, t, "src", l.src, l, null);
        return;
      case "input":
        de("invalid", e);
        var d = u = o = a = null, p = null, w = null;
        for (n in l)
          if (l.hasOwnProperty(n)) {
            var z = l[n];
            if (z != null)
              switch (n) {
                case "name":
                  a = z;
                  break;
                case "type":
                  o = z;
                  break;
                case "checked":
                  p = z;
                  break;
                case "defaultChecked":
                  w = z;
                  break;
                case "value":
                  u = z;
                  break;
                case "defaultValue":
                  d = z;
                  break;
                case "children":
                case "dangerouslySetInnerHTML":
                  if (z != null)
                    throw Error(c(137, t));
                  break;
                default:
                  Re(e, t, n, z, l, null);
              }
          }
        wf(
          e,
          u,
          d,
          p,
          w,
          o,
          a,
          !1
        );
        return;
      case "select":
        de("invalid", e), n = o = u = null;
        for (a in l)
          if (l.hasOwnProperty(a) && (d = l[a], d != null))
            switch (a) {
              case "value":
                u = d;
                break;
              case "defaultValue":
                o = d;
                break;
              case "multiple":
                n = d;
              default:
                Re(e, t, a, d, l, null);
            }
        t = u, l = o, e.multiple = !!n, t != null ? ra(e, !!n, t, !1) : l != null && ra(e, !!n, l, !0);
        return;
      case "textarea":
        de("invalid", e), u = a = n = null;
        for (o in l)
          if (l.hasOwnProperty(o) && (d = l[o], d != null))
            switch (o) {
              case "value":
                n = d;
                break;
              case "defaultValue":
                a = d;
                break;
              case "children":
                u = d;
                break;
              case "dangerouslySetInnerHTML":
                if (d != null) throw Error(c(91));
                break;
              default:
                Re(e, t, o, d, l, null);
            }
        _f(e, n, a, u);
        return;
      case "option":
        for (p in l)
          l.hasOwnProperty(p) && (n = l[p], n != null) && (p === "selected" ? e.selected = n && typeof n != "function" && typeof n != "symbol" : Re(e, t, p, n, l, null));
        return;
      case "dialog":
        de("beforetoggle", e), de("toggle", e), de("cancel", e), de("close", e);
        break;
      case "iframe":
      case "object":
        de("load", e);
        break;
      case "video":
      case "audio":
        for (n = 0; n < Hu.length; n++)
          de(Hu[n], e);
        break;
      case "image":
        de("error", e), de("load", e);
        break;
      case "details":
        de("toggle", e);
        break;
      case "embed":
      case "source":
      case "link":
        de("error", e), de("load", e);
      case "area":
      case "base":
      case "br":
      case "col":
      case "hr":
      case "keygen":
      case "meta":
      case "param":
      case "track":
      case "wbr":
      case "menuitem":
        for (w in l)
          if (l.hasOwnProperty(w) && (n = l[w], n != null))
            switch (w) {
              case "children":
              case "dangerouslySetInnerHTML":
                throw Error(c(137, t));
              default:
                Re(e, t, w, n, l, null);
            }
        return;
      default:
        if (lo(t)) {
          for (z in l)
            l.hasOwnProperty(z) && (n = l[z], n !== void 0 && tr(
              e,
              t,
              z,
              n,
              l,
              void 0
            ));
          return;
        }
    }
    for (d in l)
      l.hasOwnProperty(d) && (n = l[d], n != null && Re(e, t, d, n, l, null));
  }
  var Cy = {};
  function Dy(e, t, l, n) {
    switch (t) {
      case "div":
      case "span":
      case "svg":
      case "path":
      case "a":
      case "g":
      case "p":
      case "li":
        break;
      case "input":
        var a = null, u = null, o = null, d = null, p = null, w = null, z = null;
        for (x in l) {
          var k = l[x];
          if (l.hasOwnProperty(x) && k != null)
            switch (x) {
              case "checked":
                break;
              case "value":
                break;
              case "defaultValue":
                p = k;
              default:
                n.hasOwnProperty(x) || Re(e, t, x, null, n, k);
            }
        }
        for (var S in n) {
          var x = n[S];
          if (k = l[S], n.hasOwnProperty(S) && (x != null || k != null))
            switch (S) {
              case "type":
                x !== k && (Ee = !0), u = x;
                break;
              case "name":
                x !== k && (Ee = !0), a = x;
                break;
              case "checked":
                x !== k && (Ee = !0), w = x;
                break;
              case "defaultChecked":
                x !== k && (Ee = !0), z = x;
                break;
              case "value":
                x !== k && (Ee = !0), o = x;
                break;
              case "defaultValue":
                x !== k && (Ee = !0), d = x;
                break;
              case "children":
              case "dangerouslySetInnerHTML":
                if (x != null)
                  throw Error(c(137, t));
                break;
              default:
                x !== k && Re(
                  e,
                  t,
                  S,
                  x,
                  n,
                  k
                );
            }
        }
        eo(
          e,
          o,
          d,
          p,
          w,
          z,
          u,
          a
        );
        return;
      case "select":
        x = o = d = S = null;
        for (u in l)
          if (p = l[u], l.hasOwnProperty(u) && p != null)
            switch (u) {
              case "value":
                break;
              case "multiple":
                x = p;
              default:
                n.hasOwnProperty(u) || Re(
                  e,
                  t,
                  u,
                  null,
                  n,
                  p
                );
            }
        for (a in n)
          if (u = n[a], p = l[a], n.hasOwnProperty(a) && (u != null || p != null))
            switch (a) {
              case "value":
                u !== p && (Ee = !0), S = u;
                break;
              case "defaultValue":
                u !== p && (Ee = !0), d = u;
                break;
              case "multiple":
                u !== p && (Ee = !0), o = u;
              default:
                u !== p && Re(
                  e,
                  t,
                  a,
                  u,
                  n,
                  p
                );
            }
        t = d, l = o, n = x, S != null ? ra(e, !!l, S, !1) : !!n != !!l && (t != null ? ra(e, !!l, t, !0) : ra(e, !!l, l ? [] : "", !1));
        return;
      case "textarea":
        x = S = null;
        for (d in l)
          if (a = l[d], l.hasOwnProperty(d) && a != null && !n.hasOwnProperty(d))
            switch (d) {
              case "value":
                break;
              case "children":
                break;
              default:
                Re(e, t, d, null, n, a);
            }
        for (o in n)
          if (a = n[o], u = l[o], n.hasOwnProperty(o) && (a != null || u != null))
            switch (o) {
              case "value":
                a !== u && (Ee = !0), S = a;
                break;
              case "defaultValue":
                a !== u && (Ee = !0), x = a;
                break;
              case "children":
                break;
              case "dangerouslySetInnerHTML":
                if (a != null) throw Error(c(91));
                break;
              default:
                a !== u && Re(e, t, o, a, n, u);
            }
        Of(e, S, x);
        return;
      case "option":
        for (var j in l)
          S = l[j], l.hasOwnProperty(j) && S != null && !n.hasOwnProperty(j) && (j === "selected" ? e.selected = !1 : Re(
            e,
            t,
            j,
            null,
            n,
            S
          ));
        for (p in n)
          S = n[p], x = l[p], n.hasOwnProperty(p) && S !== x && (S != null || x != null) && (p === "selected" ? (S !== x && (Ee = !0), e.selected = S && typeof S != "function" && typeof S != "symbol") : Re(
            e,
            t,
            p,
            S,
            n,
            x
          ));
        return;
      case "img":
      case "link":
      case "area":
      case "base":
      case "br":
      case "col":
      case "embed":
      case "hr":
      case "keygen":
      case "meta":
      case "param":
      case "source":
      case "track":
      case "wbr":
      case "menuitem":
        for (var Q in l)
          S = l[Q], l.hasOwnProperty(Q) && S != null && !n.hasOwnProperty(Q) && Re(e, t, Q, null, n, S);
        for (w in n)
          if (S = n[w], x = l[w], n.hasOwnProperty(w) && S !== x && (S != null || x != null))
            switch (w) {
              case "children":
              case "dangerouslySetInnerHTML":
                if (S != null)
                  throw Error(c(137, t));
                break;
              default:
                Re(
                  e,
                  t,
                  w,
                  S,
                  n,
                  x
                );
            }
        return;
      default:
        if (lo(t)) {
          for (var se in l)
            S = l[se], l.hasOwnProperty(se) && S !== void 0 && !n.hasOwnProperty(se) && tr(
              e,
              t,
              se,
              void 0,
              n,
              S
            );
          for (z in n)
            S = n[z], x = l[z], !n.hasOwnProperty(z) || S === x || S === void 0 && x === void 0 || tr(
              e,
              t,
              z,
              S,
              n,
              x
            );
          return;
        }
    }
    for (var E in l)
      S = l[E], l.hasOwnProperty(E) && S != null && !n.hasOwnProperty(E) && Re(e, t, E, null, n, S);
    for (k in n)
      S = n[k], x = l[k], !n.hasOwnProperty(k) || S === x || S == null && x == null || Re(e, t, k, S, n, x);
  }
  function Cm(e) {
    switch (e) {
      case "css":
      case "script":
      case "font":
      case "img":
      case "image":
      case "input":
      case "link":
        return !0;
      default:
        return !1;
    }
  }
  function Uy() {
    if (typeof performance.getEntriesByType == "function") {
      for (var e = 0, t = 0, l = performance.getEntriesByType("resource"), n = 0; n < l.length; n++) {
        var a = l[n], u = a.transferSize, o = a.initiatorType, d = a.duration;
        if (u && d && Cm(o)) {
          for (o = 0, d = a.responseEnd, n += 1; n < l.length; n++) {
            var p = l[n], w = p.startTime;
            if (w > d) break;
            var z = p.transferSize, k = p.initiatorType;
            z && Cm(k) && (p = p.responseEnd, o += z * (p < d ? 1 : (d - w) / (p - w)));
          }
          if (--n, t += 8 * (u + o) / (a.duration / 1e3), e++, 10 < e) break;
        }
      }
      if (0 < e) return t / e / 1e6;
    }
    return navigator.connection && (e = navigator.connection.downlink, typeof e == "number") ? e : 5;
  }
  var lr = null, nr = null;
  function ju(e) {
    return e.nodeType === 9 ? e : e.ownerDocument;
  }
  function Dm(e) {
    switch (e) {
      case "http://www.w3.org/2000/svg":
        return 1;
      case "http://www.w3.org/1998/Math/MathML":
        return 2;
      default:
        return 0;
    }
  }
  function Um(e, t) {
    if (e === 0)
      switch (t) {
        case "svg":
          return 1;
        case "math":
          return 2;
        default:
          return 0;
      }
    return e === 1 && t === "foreignObject" ? 0 : e;
  }
  function Hm(e, t, l, n) {
    return l = ju(
      l
    ).createElement(e), l[ct] = n, l[xt] = t, mt(l, e, t), at(l), l;
  }
  function ar(e, t) {
    return e === "textarea" || e === "noscript" || typeof t.children == "string" || typeof t.children == "number" || typeof t.children == "bigint" || typeof t.dangerouslySetInnerHTML == "object" && t.dangerouslySetInnerHTML !== null && t.dangerouslySetInnerHTML.__html != null;
  }
  var ur = null;
  function Hy() {
    var e = window.event;
    return e && e.type === "popstate" ? e === ur ? !1 : (ur = e, !0) : (ur = null, !1);
  }
  var ir = typeof setTimeout == "function" ? setTimeout : void 0, qy = typeof clearTimeout == "function" ? clearTimeout : void 0, qm = typeof Promise == "function" ? Promise : void 0, jm = typeof requestAnimationFrame == "function" ? requestAnimationFrame : ir, jy = typeof queueMicrotask == "function" ? queueMicrotask : typeof qm < "u" ? function(e) {
    return qm.resolve(null).then(e).catch(Ly);
  } : ir;
  function Ly(e) {
    setTimeout(function() {
      throw e;
    });
  }
  function vn(e) {
    return e === "head";
  }
  function Lm(e, t) {
    var l = t, n = 0;
    do {
      var a = l.nextSibling;
      if (e.removeChild(l), a && a.nodeType === 8)
        if (l = a.data, l === "/$" || l === "/&") {
          if (n === 0) {
            e.removeChild(a), Ja(t);
            return;
          }
          n--;
        } else if (l === "$" || l === "$?" || l === "$~" || l === "$!" || l === "&")
          n++;
        else if (l === "html")
          mr(
            e.ownerDocument.documentElement
          );
        else if (l === "head") {
          l = e.ownerDocument.head, mr(l);
          for (var u = l.firstChild; u; ) {
            var o = u.nextSibling, d = u.nodeName;
            u[lu] || d === "SCRIPT" || d === "STYLE" || d === "LINK" && u.rel.toLowerCase() === "stylesheet" || l.removeChild(u), u = o;
          }
        } else
          l === "body" && mr(e.ownerDocument.body);
      l = a;
    } while (l);
    Ja(t);
  }
  function Bm(e, t) {
    var l = e;
    e = 0;
    do {
      var n = l.nextSibling;
      if (l.nodeType === 1 ? t ? (l._stashedDisplay = l.style.display, l.style.display = "none") : (l.style.display = l._stashedDisplay || "", l.getAttribute("style") === "" && l.removeAttribute("style")) : l.nodeType === 3 && (t ? (l._stashedText = l.nodeValue, l.nodeValue = "") : l.nodeValue = l._stashedText || ""), n && n.nodeType === 8)
        if (l = n.data, l === "/$") {
          if (e === 0) break;
          e--;
        } else
          l !== "$" && l !== "$?" && l !== "$~" && l !== "$!" || e++;
      l = n;
    } while (l);
  }
  function Ym(e, t, l) {
    if (t = CSS.escape(t) !== t ? "r-" + btoa(t).replace(/=/g, "") : t, e.style.viewTransitionName = t, l != null && (e.style.viewTransitionClass = l), l = getComputedStyle(e), l.display === "inline") {
      if (t = e.getClientRects(), t.length === 1) var n = 1;
      else
        for (var a = n = 0; a < t.length; a++) {
          var u = t[a];
          0 < u.width && 0 < u.height && n++;
        }
      n === 1 && (e = e.style, e.display = t.length === 1 ? "inline-block" : "block", e.marginTop = "-" + l.paddingTop, e.marginBottom = "-" + l.paddingBottom);
    }
  }
  function Gm(e, t) {
    e = e.style, t = t.style;
    var l = t != null ? t.hasOwnProperty("viewTransitionName") ? t.viewTransitionName : t.hasOwnProperty("view-transition-name") ? t["view-transition-name"] : null : null;
    e.viewTransitionName = l == null || typeof l == "boolean" ? "" : ("" + l).trim(), l = t != null ? t.hasOwnProperty("viewTransitionClass") ? t.viewTransitionClass : t.hasOwnProperty("view-transition-class") ? t["view-transition-class"] : null : null, e.viewTransitionClass = l == null || typeof l == "boolean" ? "" : ("" + l).trim(), e.display === "inline-block" && (t == null ? e.display = e.margin = "" : (l = t.display, e.display = l == null || typeof l == "boolean" ? "" : l, l = t.margin, l != null ? e.margin = l : (l = t.hasOwnProperty("marginTop") ? t.marginTop : t["margin-top"], e.marginTop = l == null || typeof l == "boolean" ? "" : l, t = t.hasOwnProperty("marginBottom") ? t.marginBottom : t["margin-bottom"], e.marginBottom = t == null || typeof t == "boolean" ? "" : t)));
  }
  function By(e, t, l) {
    return l = l.ownerDocument.defaultView, {
      rect: e,
      abs: t.position === "absolute" || t.position === "fixed",
      clip: t.clipPath !== "none" || t.overflow !== "visible" || t.filter !== "none" || t.mask !== "none" || t.mask !== "none" || t.borderRadius !== "0px",
      view: 0 <= e.bottom && 0 <= e.right && e.top <= l.innerHeight && e.left <= l.innerWidth
    };
  }
  function sr(e) {
    var t = e.getBoundingClientRect(), l = getComputedStyle(e);
    return By(t, l, e);
  }
  function Yy(e) {
    return e.documentElement.clientHeight;
  }
  function Gy(e) {
    this.addEventListener("load", e), this.addEventListener("error", e);
  }
  function Ky(e, t, l, n, a, u, o, d, p) {
    var w = t.nodeType === 9 ? t : t.ownerDocument;
    try {
      var z = w.startViewTransition({
        update: function() {
          var S = w.defaultView, x = S.navigation && S.navigation.transition, j = w.fonts.status;
          n();
          var Q = [];
          if (j === "loaded" && (Yy(w), w.fonts.status === "loading" && Q.push(w.fonts.ready)), j = Q.length, e !== null)
            for (var se = e.suspenseyImages, E = 0, v = 0; v < se.length; v++) {
              var _ = se[v];
              if (!_.complete) {
                var N = _.getBoundingClientRect();
                if (0 < N.bottom && 0 < N.right && N.top < S.innerHeight && N.left < S.innerWidth) {
                  if (E += cg(_), E > _s) {
                    Q.length = j;
                    break;
                  }
                  _ = new Promise(
                    Gy.bind(_)
                  ), Q.push(_);
                }
              }
            }
          if (0 < Q.length)
            return S = Promise.race([
              Promise.all(Q),
              new Promise(function(G) {
                return setTimeout(G, 500);
              })
            ]).then(a, a), (x ? Promise.allSettled([x.finished, S]) : S).then(u, u);
          if (a(), x)
            return x.finished.then(
              u,
              u
            );
          u();
        },
        types: l
      });
      w.__reactViewTransition = z;
      var k = [];
      return z.ready.then(
        function() {
          for (var S = w.documentElement.getAnimations({
            subtree: !0
          }), x = 0; x < S.length; x++) {
            var j = S[x], Q = j.effect, se = Q.pseudoElement;
            if (se != null && se.startsWith("::view-transition")) {
              k.push(j), j = Q.getKeyframes();
              for (var E = se = void 0, v = !0, _ = 0; _ < j.length; _++) {
                var N = j[_], G = N.width;
                if (se === void 0) se = G;
                else if (se !== G) {
                  v = !1;
                  break;
                }
                if (G = N.height, E === void 0) E = G;
                else if (E !== G) {
                  v = !1;
                  break;
                }
                delete N.width, delete N.height, N.transform === "none" && delete N.transform;
              }
              v && se !== void 0 && E !== void 0 && (Q.setKeyframes(j), v = getComputedStyle(
                Q.target,
                Q.pseudoElement
              ), v.width !== se || v.height !== E) && (v = j[0], v.width = se, v.height = E, v = j[j.length - 1], v.width = se, v.height = E, Q.setKeyframes(j));
            }
          }
          o();
        },
        function(S) {
          w.__reactViewTransition === z && (w.__reactViewTransition = null);
          try {
            typeof S == "object" && S !== null && S.name === "InvalidStateError" && (S.message === "View transition was skipped because document visibility state is hidden." || S.message === "Skipping view transition because document visibility state has become hidden." || S.message === "Skipping view transition because viewport size changed." || S.message === "Transition was aborted because of invalid state") && (S = null), S !== null && p(S);
          } finally {
            n(), a(), o();
          }
        }
      ), z.finished.finally(function() {
        for (var S = 0; S < k.length; S++)
          k[S].cancel();
        w.__reactViewTransition === z && (w.__reactViewTransition = null), d();
      }), z;
    } catch {
      return n(), a(), o(), null;
    }
  }
  function Fn(e, t) {
    this._scope = document.documentElement, this._selector = "::view-transition-" + e + "(" + t + ")";
  }
  Fn.prototype.animate = function(e, t) {
    return t = typeof t == "number" ? { duration: t } : P({}, t), t.pseudoElement = this._selector, this._scope.animate(e, t);
  }, Fn.prototype.getAnimations = function() {
    for (var e = this._scope, t = this._selector, l = e.getAnimations({ subtree: !0 }), n = [], a = 0; a < l.length; a++) {
      var u = l[a].effect;
      u !== null && u.target === e && u.pseudoElement === t && n.push(l[a]);
    }
    return n;
  }, Fn.prototype.getComputedStyle = function() {
    return getComputedStyle(this._scope, this._selector);
  };
  function Km(e) {
    return {
      name: e,
      group: new Fn("group", e),
      imagePair: new Fn("image-pair", e),
      old: new Fn("old", e),
      new: new Fn("new", e)
    };
  }
  function Gt(e) {
    this._fragmentFiber = e, this._observers = this._eventListeners = null;
  }
  Gt.prototype.addEventListener = function(e, t, l) {
    var n = null, a = null;
    if (!(l != null && typeof l != "boolean" && (n = l.signal || null, n !== null && n.aborted))) {
      this._eventListeners === null && (this._eventListeners = []);
      var u = this._eventListeners;
      if (Xm(u, e, t, l) === -1) {
        var o = this, d = t;
        l != null && typeof l != "boolean" && l.once === !0 && (d = function(p) {
          o.removeEventListener(
            e,
            t,
            l
          ), typeof t == "function" ? t.call(this, p) : t.handleEvent(p);
        }), n !== null && (a = o.removeEventListener.bind(
          o,
          e,
          t,
          l
        ), n.addEventListener("abort", a, { once: !0 }), a = n.removeEventListener.bind(n, "abort", a)), n = Ga(l), u.push({
          type: e,
          listener: t,
          optionsOrUseCapture: l,
          attachedListener: d,
          cleanup: a
        }), m(
          this._fragmentFiber.child,
          !1,
          Qy,
          e,
          d,
          n
        );
      }
      this._eventListeners = u;
    }
  };
  function Qy(e, t, l, n) {
    return U(e).addEventListener(
      t,
      l,
      n
    ), !1;
  }
  Gt.prototype.removeEventListener = function(e, t, l) {
    var n = this._eventListeners;
    if (n !== null && (t = Xm(
      n,
      e,
      t,
      l
    ), t !== -1)) {
      var a = n[t];
      l = a.attachedListener;
      var u = a.cleanup;
      a = Ga(a.optionsOrUseCapture), m(
        this._fragmentFiber.child,
        !1,
        Xy,
        e,
        l,
        a
      ), n.splice(t, 1), u !== null && u();
    }
  };
  function Xy(e, t, l, n) {
    return U(e).removeEventListener(
      t,
      l,
      n
    ), !1;
  }
  function Ga(e) {
    return e != null && typeof e != "boolean" && (e.once === !0 || e.signal instanceof AbortSignal) ? { capture: e.capture, passive: e.passive } : e;
  }
  function Qm(e) {
    return e == null ? "c=0" : typeof e == "boolean" ? "c=" + (e ? "1" : "0") : "c=" + (e.capture ? "1" : "0");
  }
  function Xm(e, t, l, n) {
    if (e.length === 0) return -1;
    n = Qm(n);
    for (var a = 0; a < e.length; a++) {
      var u = e[a];
      if (u.type === t && u.listener === l && Qm(u.optionsOrUseCapture) === n)
        return a;
    }
    return -1;
  }
  Gt.prototype.dispatchEvent = function(e) {
    var t = R(
      this._fragmentFiber
    );
    if (t === null) return !0;
    t = U(t);
    var l = this._eventListeners;
    if (l !== null && 0 < l.length || !e.bubbles) {
      var n = t.nodeType === 9 ? t.createComment("") : document.createTextNode("");
      if (l)
        for (var a = 0; a < l.length; a++) {
          var u = l[a];
          n.addEventListener(
            u.type,
            u.attachedListener,
            Ga(u.optionsOrUseCapture)
          );
        }
      if (t.appendChild(n), e = n.dispatchEvent(e), l)
        for (a = 0; a < l.length; a++)
          u = l[a], n.removeEventListener(
            u.type,
            u.attachedListener,
            Ga(u.optionsOrUseCapture)
          );
      return t.removeChild(n), e;
    }
    return t.dispatchEvent(e);
  }, Gt.prototype.focus = function(e) {
    m(
      this._fragmentFiber.child,
      !0,
      Zm,
      e,
      void 0,
      void 0
    );
  };
  function Zm(e, t) {
    return e.tag === 6 ? !1 : (e = U(e), nv(e, t));
  }
  Gt.prototype.focusLast = function(e) {
    var t = [];
    m(
      this._fragmentFiber.child,
      !0,
      or,
      t,
      void 0,
      void 0
    );
    for (var l = t.length - 1; 0 <= l && !Zm(t[l], e); l--) ;
  };
  function or(e, t) {
    return t.push(e), !1;
  }
  Gt.prototype.blur = function() {
    var e = R(
      this._fragmentFiber
    );
    e !== null && (e = U(e), e = ju(e).activeElement, e !== null && m(
      this._fragmentFiber.child,
      !1,
      Zy,
      e,
      void 0,
      void 0
    ));
  };
  function Zy(e, t) {
    return e.tag === 6 ? !1 : (e = U(e), e === t || e.contains(t) ? (t.blur(), !0) : !1);
  }
  Gt.prototype.observeUsing = function(e) {
    this._observers === null && (this._observers = /* @__PURE__ */ new Set()), this._observers.add(e), m(
      this._fragmentFiber.child,
      !1,
      Vy,
      e,
      void 0,
      void 0
    );
  };
  function Vy(e, t) {
    return e.tag === 6 || (e = U(e), t.observe(e)), !1;
  }
  Gt.prototype.unobserveUsing = function(e) {
    var t = this._observers;
    if (t !== null && t.has(e)) {
      t.delete(e), m(
        this._fragmentFiber.child,
        !1,
        Jy,
        e,
        void 0,
        void 0
      );
      for (var l = t = 0; l < fl.length; l++) {
        var n = fl[l];
        n.fragmentInstance === this && n.observer === e ? e.unobserve(n.instance) : fl[t++] = n;
      }
      fl.length = t;
    }
  };
  function Jy(e, t) {
    return e.tag === 6 || (e = U(e), t.unobserve(e)), !1;
  }
  var fl = [], cr = !1;
  function $y(e, t, l) {
    fl.push({
      fragmentInstance: e,
      observer: t,
      instance: l
    }), cr || (cr = !0, av(function() {
      cr = !1;
      var n = fl;
      fl = [];
      for (var a = 0; a < n.length; a++) {
        var u = n[a];
        u.observer.unobserve(u.instance);
      }
    }));
  }
  Gt.prototype.getClientRects = function() {
    var e = [];
    return m(
      this._fragmentFiber.child,
      !1,
      Iy,
      e,
      void 0,
      void 0
    ), e;
  };
  function Iy(e, t) {
    if (e.tag === 6) {
      e = e.stateNode;
      var l = e.ownerDocument.createRange();
      l.selectNodeContents(e), t.push.apply(t, l.getClientRects());
    } else
      e = U(e), t.push.apply(t, e.getClientRects());
    return !1;
  }
  Gt.prototype.getRootNode = function(e) {
    var t = R(
      this._fragmentFiber
    );
    return t === null ? this : U(t).getRootNode(e);
  }, Gt.prototype.compareDocumentPosition = function(e) {
    var t = R(
      this._fragmentFiber
    );
    if (t === null) return Node.DOCUMENT_POSITION_DISCONNECTED;
    var l = [];
    m(
      this._fragmentFiber.child,
      !1,
      or,
      l,
      void 0,
      void 0
    );
    var n = U(t);
    if (l.length === 0) {
      if (l = n, H(this._fragmentFiber)) {
        e: {
          for (t = this._fragmentFiber.return; t !== null; ) {
            if (t.tag === 4) {
              t = t.stateNode.containerInfo;
              break e;
            }
            if (t.tag === 3 || t.tag === 5 || t.tag === 27)
              break;
            t = t.return;
          }
          t = null;
        }
        t != null && (l = t);
      }
      t = this._fragmentFiber;
      var a = n = l.compareDocumentPosition(e);
      return l === e ? a = Node.DOCUMENT_POSITION_CONTAINS : n & Node.DOCUMENT_POSITION_CONTAINED_BY && (l = D(t)[1], l === null ? a = Node.DOCUMENT_POSITION_PRECEDING : (e = U(l).compareDocumentPosition(
        e
      ), a = e === 0 || e & Node.DOCUMENT_POSITION_FOLLOWING ? Node.DOCUMENT_POSITION_FOLLOWING : Node.DOCUMENT_POSITION_PRECEDING)), a |= Node.DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC;
    }
    t = U(l[0]), a = U(l[l.length - 1]);
    var u = H(this._fragmentFiber) ? t.parentElement : n;
    if (u == null)
      return Node.DOCUMENT_POSITION_DISCONNECTED;
    n = u.compareDocumentPosition(t) & Node.DOCUMENT_POSITION_CONTAINED_BY, u = u.compareDocumentPosition(a) & Node.DOCUMENT_POSITION_CONTAINED_BY;
    var o = t.compareDocumentPosition(e), d = a.compareDocumentPosition(e), p = o & Node.DOCUMENT_POSITION_CONTAINED_BY || d & Node.DOCUMENT_POSITION_CONTAINED_BY;
    return d = n && u && o & Node.DOCUMENT_POSITION_FOLLOWING && d & Node.DOCUMENT_POSITION_PRECEDING, t = n && t === e || u && a === e || p || d ? Node.DOCUMENT_POSITION_CONTAINED_BY : !n && t === e || !u && a === e ? Node.DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC : o, t & Node.DOCUMENT_POSITION_DISCONNECTED || t & Node.DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC || Wy(
      t,
      this._fragmentFiber,
      l[0],
      l[l.length - 1],
      e
    ) ? t : Node.DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC;
  };
  function Wy(e, t, l, n, a) {
    var u = kn(a);
    if (e & Node.DOCUMENT_POSITION_CONTAINED_BY) {
      if (l = !!u)
        e: {
          for (; u !== null; ) {
            if (u.tag === 7 && (u === t || u.alternate === t)) {
              l = !0;
              break e;
            }
            u = u.return;
          }
          l = !1;
        }
      return l;
    }
    if (e & Node.DOCUMENT_POSITION_CONTAINS) {
      if (u === null)
        return u = a.ownerDocument, a === u || a === u.documentElement || a === u.body;
      e: {
        for (u = t, t = R(t); u !== null; ) {
          if (!(u.tag !== 5 && u.tag !== 3 && u.tag !== 27 || u !== t && u.alternate !== t)) {
            u = !0;
            break e;
          }
          u = u.return;
        }
        u = !1;
      }
      return u;
    }
    return e & Node.DOCUMENT_POSITION_PRECEDING ? ((t = !!u) && !(t = u === l) && (t = he(
      l,
      u,
      le
    ), t === null ? t = !1 : (m(
      t,
      !0,
      q,
      u,
      l
    ), u = L, L = null, t = u !== null)), t) : e & Node.DOCUMENT_POSITION_FOLLOWING ? ((t = !!u) && !(t = u === n) && (t = he(
      n,
      u,
      le
    ), t === null ? t = !1 : (m(
      t,
      !0,
      ae,
      u,
      n
    ), u = L, $ = L = null, t = u !== null)), t) : !1;
  }
  function Vm(e, t) {
    var l = e.ownerDocument.createRange();
    l.selectNodeContents(e), e = l.getBoundingClientRect(), window.scrollTo(
      window.scrollX + e.left,
      t ? window.scrollY + e.top : window.scrollY + e.bottom - window.innerHeight
    );
  }
  Gt.prototype.scrollIntoView = function(e) {
    if (typeof e == "object") throw Error(c(566));
    var t = [];
    m(
      this._fragmentFiber.child,
      !1,
      or,
      t,
      void 0,
      void 0
    );
    var l = e !== !1;
    if (t.length === 0) {
      var n = D(
        this._fragmentFiber
      );
      if (n = l ? n[1] || n[0] || R(this._fragmentFiber) : n[0] || n[1], n === null) return;
      if (n.tag === 6) {
        e = U(n), Vm(e, l);
        return;
      }
      if (n = U(n), n.nodeType !== 9) {
        if (n.nodeType === 11) {
          l = "host" in n ? n.host : null, l !== null && l.scrollIntoView(e);
          return;
        }
        n.scrollIntoView(e);
      }
    }
    for (n = l ? t.length - 1 : 0; n !== (l ? -1 : t.length); ) {
      var a = t[n];
      a.tag === 6 ? (a = U(a), Vm(a, l)) : U(a).scrollIntoView(e), n += l ? -1 : 1;
    }
  };
  function Fy(e, t) {
    return e = U(e), Jm(e, t), !1;
  }
  function Jm(e, t) {
    e.reactFragments == null && (e.reactFragments = /* @__PURE__ */ new Set()), e.reactFragments.add(t);
  }
  function $m(e, t) {
    var l = t._eventListeners;
    if (l !== null)
      for (var n = 0; n < l.length; n++) {
        var a = l[n];
        e.addEventListener(
          a.type,
          a.attachedListener,
          Ga(a.optionsOrUseCapture)
        );
      }
    e.nodeType !== 3 && (l = t._observers, l !== null && l.forEach(function(u) {
      for (var o = 0, d = 0; d < fl.length; d++) {
        var p = fl[d];
        (p.fragmentInstance !== t || p.observer !== u || p.instance !== e) && (fl[o++] = p);
      }
      fl.length = o, u.observe(e);
    }), Jm(e, t));
  }
  function Py(e, t) {
    var l = t._eventListeners;
    if (l !== null)
      for (var n = 0; n < l.length; n++) {
        var a = l[n];
        e.removeEventListener(
          a.type,
          a.attachedListener,
          Ga(a.optionsOrUseCapture)
        );
      }
    e.nodeType !== 3 && (l = t._observers, l !== null && l.forEach(function(u) {
      typeof u.rootMargin == "string" ? $y(
        t,
        u,
        e
      ) : u.unobserve(e);
    }), e.reactFragments != null && e.reactFragments.delete(t));
  }
  function rr(e) {
    var t = e.firstChild;
    for (t && t.nodeType === 10 && (t = t.nextSibling); t; ) {
      var l = t;
      switch (t = t.nextSibling, l.nodeName) {
        case "HTML":
        case "HEAD":
        case "BODY":
          rr(l), hi(l);
          continue;
        case "SCRIPT":
        case "STYLE":
          continue;
        case "LINK":
          if (l.rel.toLowerCase() === "stylesheet") continue;
      }
      e.removeChild(l);
    }
  }
  function ev(e, t, l, n) {
    for (; e.nodeType === 1; ) {
      var a = l;
      if (e.nodeName.toLowerCase() !== t.toLowerCase()) {
        if (!n && (e.nodeName !== "INPUT" || e.type !== "hidden"))
          break;
      } else if (n) {
        if (!e[lu])
          switch (t) {
            case "meta":
              if (!e.hasAttribute("itemprop")) break;
              return e;
            case "link":
              if (u = e.getAttribute("rel"), u === "stylesheet" && e.hasAttribute("data-precedence"))
                break;
              if (u !== a.rel || e.getAttribute("href") !== (a.href == null || a.href === "" ? null : a.href) || e.getAttribute("crossorigin") !== (a.crossOrigin == null ? null : a.crossOrigin) || e.getAttribute("title") !== (a.title == null ? null : a.title))
                break;
              return e;
            case "style":
              if (e.hasAttribute("data-precedence")) break;
              return e;
            case "script":
              if (u = e.getAttribute("src"), (u !== (a.src == null ? null : a.src) || e.getAttribute("type") !== (a.type == null ? null : a.type) || e.getAttribute("crossorigin") !== (a.crossOrigin == null ? null : a.crossOrigin)) && u && e.hasAttribute("async") && !e.hasAttribute("itemprop"))
                break;
              return e;
            default:
              return e;
          }
      } else if (t === "input" && e.type === "hidden") {
        var u = a.name == null ? null : "" + a.name;
        if (a.type === "hidden" && e.getAttribute("name") === u)
          return e;
      } else return e;
      if (e = el(e.nextSibling), e === null) break;
    }
    return null;
  }
  function tv(e, t, l) {
    if (t === "") return null;
    for (; e.nodeType !== 3; )
      if ((e.nodeType !== 1 || e.nodeName !== "INPUT" || e.type !== "hidden") && !l || (e = el(e.nextSibling), e === null)) return null;
    return e;
  }
  function Im(e, t) {
    for (; e.nodeType !== 8; )
      if ((e.nodeType !== 1 || e.nodeName !== "INPUT" || e.type !== "hidden") && !t || (e = el(e.nextSibling), e === null)) return null;
    return e;
  }
  function fr(e) {
    return e.data === "$?" || e.data === "$~";
  }
  function dr(e) {
    return e.data === "$!" || e.data === "$?" && e.ownerDocument.readyState !== "loading";
  }
  function lv(e, t) {
    var l = e.ownerDocument;
    if (e.data === "$~") e._reactRetry = t;
    else if (e.data !== "$?" || l.readyState !== "loading")
      t();
    else {
      var n = function() {
        t(), l.removeEventListener("DOMContentLoaded", n);
      };
      l.addEventListener("DOMContentLoaded", n), e._reactRetry = n;
    }
  }
  function el(e) {
    for (; e != null; e = e.nextSibling) {
      var t = e.nodeType;
      if (t === 1 || t === 3) break;
      if (t === 8) {
        if (t = e.data, t === "$" || t === "$!" || t === "$?" || t === "$~" || t === "&" || t === "F!" || t === "F")
          break;
        if (t === "/$" || t === "/&") return null;
      }
    }
    return e;
  }
  var hr = null;
  function Wm(e) {
    e = e.nextSibling;
    for (var t = 0; e; ) {
      if (e.nodeType === 8) {
        var l = e.data;
        if (l === "/$" || l === "/&") {
          if (t === 0)
            return el(e.nextSibling);
          t--;
        } else
          l !== "$" && l !== "$!" && l !== "$?" && l !== "$~" && l !== "&" || t++;
      }
      e = e.nextSibling;
    }
    return null;
  }
  function Fm(e) {
    e = e.previousSibling;
    for (var t = 0; e; ) {
      if (e.nodeType === 8) {
        var l = e.data;
        if (l === "$" || l === "$!" || l === "$?" || l === "$~" || l === "&") {
          if (t === 0) return e;
          t--;
        } else l !== "/$" && l !== "/&" || t++;
      }
      e = e.previousSibling;
    }
    return null;
  }
  function nv(e, t) {
    function l() {
      n = !0;
    }
    if (e.ownerDocument.activeElement === e) return !0;
    var n = !1;
    try {
      e.ownerDocument.addEventListener("focus", l, !0), (e.focus || HTMLElement.prototype.focus).call(e, t);
    } finally {
      e.ownerDocument.removeEventListener("focus", l, !0);
    }
    return n;
  }
  function av(e) {
    jm(function() {
      jm(function(t) {
        return e(t);
      });
    });
  }
  function Pm(e, t, l) {
    switch (t = ju(l), e) {
      case "html":
        if (e = t.documentElement, !e) throw Error(c(452));
        return e;
      case "head":
        if (e = t.head, !e) throw Error(c(453));
        return e;
      case "body":
        if (e = t.body, !e) throw Error(c(454));
        return e;
      default:
        throw Error(c(451));
    }
  }
  function eg(e, t, l) {
    for (var n in l) {
      var a = l[n];
      l.hasOwnProperty(n) && a != null && Re(e, t, n, null, Cy, a);
    }
    l.dangerouslySetInnerHTML != null && (e.textContent = ""), e.onclick === vl && (e.onclick = null), hi(e);
  }
  function mr(e) {
    for (var t = e.attributes; t.length; )
      e.removeAttributeNode(t[0]);
    hi(e);
  }
  var tl = /* @__PURE__ */ new Map(), tg = /* @__PURE__ */ new Set();
  function Lu(e) {
    if (typeof e.getRootNode == "function") {
      var t = e.getRootNode();
      if (t.nodeType === 9 || t.nodeType === 11) return t;
    }
    return e.nodeType === 9 ? e : e.ownerDocument;
  }
  var Zl = ee.d;
  ee.d = {
    f: uv,
    r: iv,
    D: sv,
    C: ov,
    L: cv,
    m: rv,
    X: dv,
    S: fv,
    M: hv
  };
  function uv() {
    var e = Zl.f(), t = ps();
    return e || t;
  }
  function iv(e) {
    var t = sa(e);
    t !== null && t.tag === 5 && t.type === "form" ? nh(t) : Zl.r(e);
  }
  var Ka = typeof document > "u" ? null : document;
  function lg(e, t, l) {
    var n = Ka;
    if (n && typeof t == "string" && t) {
      var a = Vt(t);
      a = 'link[rel="' + e + '"][href="' + a + '"]', typeof l == "string" && (a += '[crossorigin="' + l + '"]'), tg.has(a) || (tg.add(a), e = { rel: e, crossOrigin: l, href: t }, n.querySelector(a) === null && (t = n.createElement("link"), mt(t, "link", e), at(t), n.head.appendChild(t)));
    }
  }
  function sv(e) {
    Zl.D(e), lg("dns-prefetch", e, null);
  }
  function ov(e, t) {
    Zl.C(e, t), lg("preconnect", e, t);
  }
  function cv(e, t, l) {
    Zl.L(e, t, l);
    var n = Ka;
    if (n && e && t) {
      var a = 'link[rel="preload"][as="' + Vt(t) + '"]';
      t === "image" && l && l.imageSrcSet ? (a += '[imagesrcset="' + Vt(
        l.imageSrcSet
      ) + '"]', typeof l.imageSizes == "string" && (a += '[imagesizes="' + Vt(
        l.imageSizes
      ) + '"]')) : a += '[href="' + Vt(e) + '"]';
      var u = a;
      switch (t) {
        case "style":
          u = Qa(e);
          break;
        case "script":
          u = Xa(e);
      }
      if (!(tl.has(u) || (e = P(
        {
          rel: "preload",
          href: t === "image" && l && l.imageSrcSet ? void 0 : e,
          as: t
        },
        l
      ), tl.set(u, e), n.querySelector(a) !== null || t === "style" && n.querySelector(Bu(u)) || t === "script" && n.querySelector(Yu(u))))) {
        var o = n.createElement("link");
        mt(o, "link", e), t === "style" && (o[di] = !0, o.onload = o.onerror = function() {
          gf(o);
        }), at(o), n.head.appendChild(o);
      }
    }
  }
  function rv(e, t) {
    Zl.m(e, t);
    var l = Ka;
    if (l && e) {
      var n = t && typeof t.as == "string" ? t.as : "script", a = 'link[rel="modulepreload"][as="' + Vt(n) + '"][href="' + Vt(e) + '"]', u = a;
      switch (n) {
        case "audioworklet":
        case "paintworklet":
        case "serviceworker":
        case "sharedworker":
        case "worker":
        case "script":
          u = Xa(e);
      }
      if (!tl.has(u) && (e = P({ rel: "modulepreload", href: e }, t), tl.set(u, e), l.querySelector(a) === null)) {
        switch (n) {
          case "audioworklet":
          case "paintworklet":
          case "serviceworker":
          case "sharedworker":
          case "worker":
          case "script":
            if (l.querySelector(Yu(u)))
              return;
        }
        n = l.createElement("link"), mt(n, "link", e), at(n), l.head.appendChild(n);
      }
    }
  }
  function fv(e, t, l) {
    Zl.S(e, t, l);
    var n = Ka;
    if (n && e) {
      var a = oa(n).hoistableStyles, u = Qa(e);
      t = t || "default";
      var o = a.get(u);
      if (!o) {
        var d = { loading: 0, preload: null };
        if (o = n.querySelector(
          Bu(u)
        ))
          d.loading = 5;
        else {
          e = P(
            { rel: "stylesheet", href: e, "data-precedence": t },
            l
          ), (l = tl.get(u)) && gr(e, l);
          var p = o = n.createElement("link");
          at(p), mt(p, "link", e), p._p = new Promise(function(w, z) {
            p.onload = w, p.onerror = z;
          }), p.addEventListener("load", function() {
            d.loading |= 1;
          }), p.addEventListener("error", function() {
            d.loading |= 2;
          }), d.loading |= 4, ws(o, t, n);
        }
        o = {
          type: "stylesheet",
          instance: o,
          count: 1,
          state: d
        }, a.set(u, o);
      }
    }
  }
  function dv(e, t) {
    Zl.X(e, t);
    var l = Ka;
    if (l && e) {
      var n = oa(l).hoistableScripts, a = Xa(e), u = n.get(a);
      u || (u = l.querySelector(Yu(a)), u || (e = P({ src: e, async: !0 }, t), (t = tl.get(a)) && pr(e, t), u = l.createElement("script"), at(u), mt(u, "link", e), l.head.appendChild(u)), u = {
        type: "script",
        instance: u,
        count: 1,
        state: null
      }, n.set(a, u));
    }
  }
  function hv(e, t) {
    Zl.M(e, t);
    var l = Ka;
    if (l && e) {
      var n = oa(l).hoistableScripts, a = Xa(e), u = n.get(a);
      u || (u = l.querySelector(Yu(a)), u || (e = P({ src: e, async: !0, type: "module" }, t), (t = tl.get(a)) && pr(e, t), u = l.createElement("script"), at(u), mt(u, "link", e), l.head.appendChild(u)), u = {
        type: "script",
        instance: u,
        count: 1,
        state: null
      }, n.set(a, u));
    }
  }
  function ng(e, t, l, n) {
    var a = (a = Xt.current) ? Lu(a) : null;
    if (!a) throw Error(c(446));
    switch (e) {
      case "meta":
      case "title":
        return null;
      case "style":
        return typeof l.precedence == "string" && typeof l.href == "string" ? (l = Qa(l.href), t = oa(
          a
        ).hoistableStyles, n = t.get(l), n || (n = {
          type: "style",
          instance: null,
          count: 0,
          state: null
        }, t.set(l, n)), n) : { type: "void", instance: null, count: 0, state: null };
      case "link":
        if (l.rel === "stylesheet" && typeof l.href == "string" && typeof l.precedence == "string") {
          e = Qa(l.href);
          var u = oa(
            a
          ).hoistableStyles, o = u.get(e);
          if (o || (a = a.ownerDocument || a, o = {
            type: "stylesheet",
            instance: null,
            count: 0,
            state: { loading: 0, preload: null }
          }, u.set(e, o), (u = a.querySelector(
            Bu(e)
          )) ? u._p || (o.instance = u, o.state.loading = 5) : (u = tl.get(e), u || (u = {
            rel: "preload",
            as: "style",
            href: l.href,
            crossOrigin: l.crossOrigin,
            integrity: l.integrity,
            media: l.media,
            hrefLang: l.hrefLang,
            referrerPolicy: l.referrerPolicy
          }, tl.set(e, u)), mv(
            a,
            e,
            u,
            o.state
          ))), t && n === null)
            throw Error(c(528, ""));
          return o;
        }
        if (t && n !== null)
          throw Error(c(529, ""));
        return null;
      case "script":
        return t = l.async, l = l.src, typeof l == "string" && t && typeof t != "function" && typeof t != "symbol" ? (l = Xa(l), t = oa(
          a
        ).hoistableScripts, n = t.get(l), n || (n = {
          type: "script",
          instance: null,
          count: 0,
          state: null
        }, t.set(l, n)), n) : { type: "void", instance: null, count: 0, state: null };
      default:
        throw Error(c(444, e));
    }
  }
  function Qa(e) {
    return 'href="' + Vt(e) + '"';
  }
  function Bu(e) {
    return 'link[rel="stylesheet"][' + e + "]";
  }
  function ag(e) {
    return P({}, e, {
      "data-precedence": e.precedence,
      precedence: null
    });
  }
  function mv(e, t, l, n) {
    if (t = e.querySelector(
      'link[rel="preload"][as="style"][' + t + "]"
    )) {
      if (t[di] !== !0) {
        n.loading = 1;
        return;
      }
    } else
      t = e.createElement("link"), t[di] = !0, t.onload = t.onerror = gf.bind(null, t), mt(t, "link", l), at(t), e.head.appendChild(t);
    n.preload = t, t.addEventListener("load", function() {
      return n.loading |= 1;
    }), t.addEventListener("error", function() {
      return n.loading |= 2;
    });
  }
  function Xa(e) {
    return '[src="' + Vt(e) + '"]';
  }
  function Yu(e) {
    return "script[async]" + e;
  }
  function ug(e, t, l) {
    if (t.count++, t.instance === null)
      switch (t.type) {
        case "style":
          var n = e.querySelector(
            'style[data-href~="' + Vt(l.href) + '"]'
          );
          if (n)
            return t.instance = n, at(n), n;
          var a = P({}, l, {
            "data-href": l.href,
            "data-precedence": l.precedence,
            href: null,
            precedence: null
          });
          return n = (e.ownerDocument || e).createElement(
            "style"
          ), at(n), mt(n, "style", a), ws(n, l.precedence, e), t.instance = n;
        case "stylesheet":
          a = Qa(l.href);
          var u = e.querySelector(
            Bu(a)
          );
          if (u)
            return t.state.loading |= 4, t.instance = u, at(u), u;
          n = ag(l), (a = tl.get(a)) && gr(n, a), u = (e.ownerDocument || e).createElement("link"), at(u);
          var o = u;
          return o._p = new Promise(function(d, p) {
            o.onload = d, o.onerror = p;
          }), mt(u, "link", n), t.state.loading |= 4, ws(u, l.precedence, e), t.instance = u;
        case "script":
          return u = Xa(l.src), (a = e.querySelector(
            Yu(u)
          )) ? (t.instance = a, at(a), a) : (n = l, (a = tl.get(u)) && (n = P({}, l), pr(n, a)), e = e.ownerDocument || e, a = e.createElement("script"), at(a), mt(a, "link", n), e.head.appendChild(a), t.instance = a);
        case "void":
          return null;
        default:
          throw Error(c(443, t.type));
      }
    else
      t.type === "stylesheet" && (t.state.loading & 4) === 0 && (n = t.instance, t.state.loading |= 4, ws(n, l.precedence, e));
    return t.instance;
  }
  function ws(e, t, l) {
    for (var n = l.querySelectorAll(
      'link[rel="stylesheet"][data-precedence],style[data-precedence]'
    ), a = n.length ? n[n.length - 1] : null, u = a, o = 0; o < n.length; o++) {
      var d = n[o];
      if (d.dataset.precedence === t) u = d;
      else if (u !== a) break;
    }
    u ? u.parentNode.insertBefore(e, u.nextSibling) : (t = l.nodeType === 9 ? l.head : l, t.insertBefore(e, t.firstChild));
  }
  function gr(e, t) {
    e.crossOrigin == null && (e.crossOrigin = t.crossOrigin), e.referrerPolicy == null && (e.referrerPolicy = t.referrerPolicy), e.title == null && (e.title = t.title);
  }
  function pr(e, t) {
    e.crossOrigin == null && (e.crossOrigin = t.crossOrigin), e.referrerPolicy == null && (e.referrerPolicy = t.referrerPolicy), e.integrity == null && (e.integrity = t.integrity);
  }
  var Os = null;
  function ig(e, t, l) {
    if (Os === null) {
      var n = /* @__PURE__ */ new Map(), a = Os = /* @__PURE__ */ new Map();
      a.set(l, n);
    } else
      a = Os, n = a.get(l), n || (n = /* @__PURE__ */ new Map(), a.set(l, n));
    if (n.has(e)) return n;
    for (n.set(e, null), l = l.getElementsByTagName(e), a = 0; a < l.length; a++) {
      var u = l[a];
      if (!(u[lu] || u[ct] || e === "link" && u.getAttribute("rel") === "stylesheet") && u.namespaceURI !== "http://www.w3.org/2000/svg") {
        var o = u.getAttribute(t) || "";
        o = e + o;
        var d = n.get(o);
        d ? d.push(u) : n.set(o, [u]);
      }
    }
    return n;
  }
  function yr(e, t, l) {
    e = e.ownerDocument || e, e.head.insertBefore(
      l,
      t === "title" ? e.querySelector("head > title") : null
    );
  }
  function gv(e, t, l) {
    if (l === 1 || t.itemProp != null) return !1;
    switch (e) {
      case "meta":
      case "title":
        return !0;
      case "style":
        if (typeof t.precedence != "string" || typeof t.href != "string" || t.href === "")
          break;
        return !0;
      case "link":
        if (typeof t.rel != "string" || typeof t.href != "string" || t.href === "" || t.onLoad || t.onError)
          break;
        return t.rel === "stylesheet" ? (e = t.disabled, typeof t.precedence == "string" && e == null) : !0;
      case "script":
        if (t.async && typeof t.async != "function" && typeof t.async != "symbol" && !t.onLoad && !t.onError && t.src && typeof t.src == "string")
          return !0;
    }
    return !1;
  }
  function sg(e, t) {
    return e === "img" && t.src != null && t.src !== "" && t.onLoad == null && t.loading !== "lazy";
  }
  function og(e) {
    return !(e.type === "stylesheet" && (e.state.loading & 3) === 0);
  }
  function cg(e) {
    return (e.width || 100) * (e.height || 100) * (typeof devicePixelRatio == "number" ? devicePixelRatio : 1) * 0.25;
  }
  function rg(e, t) {
    typeof t.decode == "function" && (e.imgCount++, t.complete || (e.imgBytes += cg(t), e.suspenseyImages.push(t)), e = vv.bind(e), t.decode().then(e, e));
  }
  function pv(e, t, l, n) {
    if (l.type === "stylesheet" && (typeof n.media != "string" || matchMedia(n.media).matches !== !1) && (l.state.loading & 4) === 0) {
      if (l.instance === null) {
        var a = Qa(n.href), u = t.querySelector(
          Bu(a)
        );
        if (u) {
          t = u._p, t !== null && typeof t == "object" && typeof t.then == "function" && (e.count++, e = Gu.bind(e), t.then(e, e)), l.state.loading |= 4, l.instance = u, at(u);
          return;
        }
        u = t.ownerDocument || t, n = ag(n), (a = tl.get(a)) && gr(n, a), u = u.createElement("link"), at(u);
        var o = u;
        o._p = new Promise(function(d, p) {
          o.onload = d, o.onerror = p;
        }), mt(u, "link", n), l.instance = u;
      }
      e.stylesheets === null && (e.stylesheets = /* @__PURE__ */ new Map()), e.stylesheets.set(l, t), (t = l.state.preload) && (l.state.loading & 3) === 0 && (e.count++, l = Gu.bind(e), t.addEventListener("load", l), t.addEventListener("error", l));
    }
  }
  var _s = 0;
  function yv(e, t) {
    return e.stylesheets && e.count === 0 && As(e, e.stylesheets), 0 < e.count || 0 < e.imgCount ? function(l) {
      var n = setTimeout(function() {
        if (e.stylesheets && As(e, e.stylesheets), e.unsuspend) {
          var u = e.unsuspend;
          e.unsuspend = null, u();
        }
      }, 6e4 + t);
      0 < e.imgBytes && _s === 0 && (_s = 62500 * Uy());
      var a = setTimeout(
        function() {
          if (e.waitingForImages = !1, e.count === 0 && (e.stylesheets && As(e, e.stylesheets), e.unsuspend)) {
            var u = e.unsuspend;
            e.unsuspend = null, u();
          }
        },
        (e.imgBytes > _s ? 50 : 800) + t
      );
      return e.unsuspend = l, function() {
        e.unsuspend = null, clearTimeout(n), clearTimeout(a);
      };
    } : null;
  }
  function fg(e) {
    if (e.count === 0 && (e.imgCount === 0 || !e.waitingForImages)) {
      if (e.stylesheets) As(e, e.stylesheets);
      else if (e.unsuspend) {
        var t = e.unsuspend;
        e.unsuspend = null, t();
      }
    }
  }
  function Gu() {
    this.count--, fg(this);
  }
  function vv() {
    this.imgCount--, fg(this);
  }
  var xs = null;
  function As(e, t) {
    e.stylesheets = null, e.unsuspend !== null && (e.count++, xs = /* @__PURE__ */ new Map(), t.forEach(bv, e), xs = null, Gu.call(e));
  }
  function bv(e, t) {
    if (!(t.state.loading & 4)) {
      var l = xs.get(e);
      if (l) var n = l.get(null);
      else {
        l = /* @__PURE__ */ new Map(), xs.set(e, l);
        for (var a = e.querySelectorAll(
          "link[data-precedence],style[data-precedence]"
        ), u = 0; u < a.length; u++) {
          var o = a[u];
          (o.nodeName === "LINK" || o.getAttribute("media") !== "not all") && (l.set(o.dataset.precedence, o), n = o);
        }
        n && l.set(null, n);
      }
      a = t.instance, o = a.getAttribute("data-precedence"), u = l.get(o) || n, u === n && l.set(null, a), l.set(o, a), this.count++, n = Gu.bind(this), a.addEventListener("load", n), a.addEventListener("error", n), u ? u.parentNode.insertBefore(a, u.nextSibling) : (e = e.nodeType === 9 ? e.head : e, e.insertBefore(a, e.firstChild)), t.state.loading |= 4;
    }
  }
  var Za = {
    $$typeof: je,
    Provider: null,
    Consumer: null,
    _currentValue: yt,
    _currentValue2: yt,
    _threadCount: 0
  };
  function Sv(e, t, l, n, a, u, o, d, p) {
    this.tag = 1, this.containerInfo = e, this.pingCache = this.current = this.pendingChildren = null, this.timeoutHandle = -1, this.callbackNode = this.next = this.pendingContext = this.context = this.cancelPendingCommit = null, this.callbackPriority = 0, this.expirationTimes = Is(-1), this.entangledLanes = this.shellSuspendCounter = this.errorRecoveryDisabledLanes = this.expiredLanes = this.warmLanes = this.pingedLanes = this.suspendedLanes = this.pendingLanes = 0, this.entanglements = Is(0), this.hiddenUpdates = Is(null), this.identifierPrefix = n, this.onUncaughtError = a, this.onCaughtError = u, this.onRecoverableError = o, this.pooledCache = null, this.pooledCacheLanes = 0, this.formState = p, this.transitionTypes = null, this.incompleteTransitions = /* @__PURE__ */ new Map();
  }
  function dg(e, t, l, n, a, u, o, d, p, w, z, k) {
    return e = new Sv(
      e,
      t,
      l,
      o,
      p,
      w,
      z,
      k,
      d
    ), t = 1, u === !0 && (t |= 24), u = At(3, null, null, t), e.current = u, u.stateNode = e, t = Mo(), t.refCount++, e.pooledCache = t, t.refCount++, u.memoizedState = {
      element: n,
      isDehydrated: l,
      cache: t
    }, Ho(u), e;
  }
  function hg(e) {
    return e ? (e = va, e) : va;
  }
  function mg(e, t, l, n, a, u) {
    a = hg(a), n.context === null ? n.context = a : n.pendingContext = a, n = un(t), n.payload = { element: l }, u = u === void 0 ? null : u, u !== null && (n.callback = u), l = sn(e, n, t), l !== null && (kt(l, e, t), bu(l, e, t));
  }
  function gg(e, t) {
    if (e = e.memoizedState, e !== null && e.dehydrated !== null) {
      var l = e.retryLane;
      e.retryLane = l !== 0 && l < t ? l : t;
    }
  }
  function vr(e, t) {
    gg(e, t), (e = e.alternate) && gg(e, t);
  }
  function pg(e) {
    if (e.tag === 13 || e.tag === 31) {
      var t = Un(e, 67108864);
      t !== null && kt(t, e, 67108864), vr(e, 67108864);
    }
  }
  function yg(e) {
    if (e.tag === 13 || e.tag === 31) {
      var t = Yt();
      t = Ws(t);
      var l = Un(e, t);
      l !== null && kt(l, e, t), vr(e, t);
    }
  }
  var Va = !0;
  function Tv(e, t, l, n) {
    var a = X.T;
    X.T = null;
    var u = ee.p;
    try {
      ee.p = 2, br(e, t, l, n);
    } finally {
      ee.p = u, X.T = a;
    }
  }
  function Ev(e, t, l, n) {
    var a = X.T;
    X.T = null;
    var u = ee.p;
    try {
      ee.p = 8, br(e, t, l, n);
    } finally {
      ee.p = u, X.T = a;
    }
  }
  function br(e, t, l, n) {
    if (Va) {
      var a = Sr(n);
      if (a === null)
        er(
          e,
          t,
          n,
          zs,
          l
        ), bg(e, n);
      else if (Ov(
        a,
        e,
        t,
        l,
        n
      ))
        n.stopPropagation();
      else if (bg(e, n), t & 4 && -1 < wv.indexOf(e)) {
        for (; a !== null; ) {
          var u = sa(a);
          if (u !== null)
            switch (u.tag) {
              case 3:
                if (u = u.stateNode, u.current.memoizedState.isDehydrated) {
                  var o = Nn(u.pendingLanes);
                  if (o !== 0) {
                    var d = u;
                    for (d.pendingLanes |= 2, d.entangledLanes |= 2; o; ) {
                      var p = 1 << 31 - Dt(o);
                      d.entanglements[1] |= p, o &= ~p;
                    }
                    zl(u), (Oe & 6) === 0 && (hs = Le() + 500, Uu(0));
                  }
                }
                break;
              case 31:
              case 13:
                d = Un(u, 2), d !== null && kt(d, u, 2), ps(), vr(u, 2);
            }
          if (u = Sr(n), u === null && er(
            e,
            t,
            n,
            zs,
            l
          ), u === a) break;
          a = u;
        }
        a !== null && n.stopPropagation();
      } else
        er(
          e,
          t,
          n,
          null,
          l
        );
    }
  }
  function Sr(e) {
    return e = ao(e), Tr(e);
  }
  var zs = null;
  function Tr(e) {
    if (zs = null, e = kn(e), e !== null) {
      var t = h(e);
      if (t === null) e = null;
      else {
        var l = t.tag;
        if (l === 13) {
          if (e = y(t), e !== null) return e;
          e = null;
        } else if (l === 31) {
          if (e = g(t), e !== null) return e;
          e = null;
        } else if (l === 3) {
          if (t.stateNode.current.memoizedState.isDehydrated)
            return t.tag === 3 ? t.stateNode.containerInfo : null;
          e = null;
        } else t !== e && (e = null);
      }
    }
    return zs = e, null;
  }
  function vg(e) {
    switch (e) {
      case "beforetoggle":
      case "cancel":
      case "click":
      case "close":
      case "contextmenu":
      case "copy":
      case "cut":
      case "auxclick":
      case "dblclick":
      case "dragend":
      case "dragstart":
      case "drop":
      case "focusin":
      case "focusout":
      case "input":
      case "invalid":
      case "keydown":
      case "keypress":
      case "keyup":
      case "mousedown":
      case "mouseup":
      case "paste":
      case "pause":
      case "play":
      case "pointercancel":
      case "pointerdown":
      case "pointerup":
      case "ratechange":
      case "reset":
      case "seeked":
      case "submit":
      case "toggle":
      case "touchcancel":
      case "touchend":
      case "touchstart":
      case "volumechange":
      case "change":
      case "selectionchange":
      case "textInput":
      case "compositionstart":
      case "compositionend":
      case "compositionupdate":
      case "beforeblur":
      case "afterblur":
      case "beforeinput":
      case "blur":
      case "fullscreenchange":
      case "fullscreenerror":
      case "focus":
      case "hashchange":
      case "popstate":
      case "select":
      case "selectstart":
        return 2;
      case "drag":
      case "dragenter":
      case "dragexit":
      case "dragleave":
      case "dragover":
      case "mousemove":
      case "mouseout":
      case "mouseover":
      case "pointermove":
      case "pointerout":
      case "pointerover":
      case "resize":
      case "scroll":
      case "touchmove":
      case "wheel":
      case "mouseenter":
      case "mouseleave":
      case "pointerenter":
      case "pointerleave":
        return 8;
      case "message":
        switch (yl()) {
          case ot:
            return 2;
          case $l:
            return 8;
          case Rn:
          case $s:
            return 32;
          case af:
            return 268435456;
          default:
            return 32;
        }
      default:
        return 32;
    }
  }
  var Er = !1, bn = null, Sn = null, Tn = null, Ku = /* @__PURE__ */ new Map(), Qu = /* @__PURE__ */ new Map(), En = [], wv = "mousedown mouseup touchcancel touchend touchstart auxclick dblclick pointercancel pointerdown pointerup dragend dragstart drop compositionend compositionstart keydown keypress keyup input textInput copy cut paste click change contextmenu reset".split(
    " "
  );
  function bg(e, t) {
    switch (e) {
      case "focusin":
      case "focusout":
        bn = null;
        break;
      case "dragenter":
      case "dragleave":
        Sn = null;
        break;
      case "mouseover":
      case "mouseout":
        Tn = null;
        break;
      case "pointerover":
      case "pointerout":
        Ku.delete(t.pointerId);
        break;
      case "gotpointercapture":
      case "lostpointercapture":
        Qu.delete(t.pointerId);
    }
  }
  function Xu(e, t, l, n, a, u) {
    return e === null || e.nativeEvent !== u ? (e = {
      blockedOn: t,
      domEventName: l,
      eventSystemFlags: n,
      nativeEvent: u,
      targetContainers: [a]
    }, t !== null && (t = sa(t), t !== null && pg(t)), e) : (e.eventSystemFlags |= n, t = e.targetContainers, a !== null && t.indexOf(a) === -1 && t.push(a), e);
  }
  function Ov(e, t, l, n, a) {
    switch (t) {
      case "focusin":
        return bn = Xu(
          bn,
          e,
          t,
          l,
          n,
          a
        ), !0;
      case "dragenter":
        return Sn = Xu(
          Sn,
          e,
          t,
          l,
          n,
          a
        ), !0;
      case "mouseover":
        return Tn = Xu(
          Tn,
          e,
          t,
          l,
          n,
          a
        ), !0;
      case "pointerover":
        var u = a.pointerId;
        return Ku.set(
          u,
          Xu(
            Ku.get(u) || null,
            e,
            t,
            l,
            n,
            a
          )
        ), !0;
      case "gotpointercapture":
        return u = a.pointerId, Qu.set(
          u,
          Xu(
            Qu.get(u) || null,
            e,
            t,
            l,
            n,
            a
          )
        ), !0;
    }
    return !1;
  }
  function Sg(e) {
    var t = kn(e.target);
    if (t !== null) {
      var l = h(t);
      if (l !== null) {
        if (t = l.tag, t === 13) {
          if (t = y(l), t !== null) {
            e.blockedOn = t, df(e.priority, function() {
              yg(l);
            });
            return;
          }
        } else if (t === 31) {
          if (t = g(l), t !== null) {
            e.blockedOn = t, df(e.priority, function() {
              yg(l);
            });
            return;
          }
        } else if (t === 3 && l.stateNode.current.memoizedState.isDehydrated) {
          e.blockedOn = l.tag === 3 ? l.stateNode.containerInfo : null;
          return;
        }
      }
    }
    e.blockedOn = null;
  }
  function Rs(e) {
    if (e.blockedOn !== null) return !1;
    for (var t = e.targetContainers; 0 < t.length; ) {
      var l = Sr(e.nativeEvent);
      if (l === null) {
        l = e.nativeEvent;
        var n = new l.constructor(
          l.type,
          l
        );
        no = n, l.target.dispatchEvent(n), no = null;
      } else
        return t = sa(l), t !== null && pg(t), e.blockedOn = l, !1;
      t.shift();
    }
    return !0;
  }
  function Tg(e, t, l) {
    Rs(e) && l.delete(t);
  }
  function _v() {
    Er = !1, bn !== null && Rs(bn) && (bn = null), Sn !== null && Rs(Sn) && (Sn = null), Tn !== null && Rs(Tn) && (Tn = null), Ku.forEach(Tg), Qu.forEach(Tg);
  }
  function Ns(e, t) {
    e.blockedOn === t && (e.blockedOn = null, Er || (Er = !0, i.unstable_scheduleCallback(
      i.unstable_NormalPriority,
      _v
    )));
  }
  var ks = null;
  function Eg(e) {
    ks !== e && (ks = e, i.unstable_scheduleCallback(
      i.unstable_NormalPriority,
      function() {
        ks === e && (ks = null);
        for (var t = 0; t < e.length; t += 3) {
          var l = e[t], n = e[t + 1], a = e[t + 2];
          if (typeof n != "function") {
            if (Tr(n || l) === null)
              continue;
            break;
          }
          var u = sa(l);
          u !== null && (e.splice(t, 3), t -= 3, nc(
            u,
            {
              pending: !0,
              data: a,
              method: l.method,
              action: n
            },
            n,
            a
          ));
        }
      }
    ));
  }
  function Ja(e) {
    function t(p) {
      return Ns(p, e);
    }
    bn !== null && Ns(bn, e), Sn !== null && Ns(Sn, e), Tn !== null && Ns(Tn, e), Ku.forEach(t), Qu.forEach(t);
    for (var l = 0; l < En.length; l++) {
      var n = En[l];
      n.blockedOn === e && (n.blockedOn = null);
    }
    for (; 0 < En.length && (l = En[0], l.blockedOn === null); )
      Sg(l), l.blockedOn === null && En.shift();
    if (l = (e.ownerDocument || e).$$reactFormReplay, l != null)
      for (n = 0; n < l.length; n += 3) {
        var a = l[n], u = l[n + 1], o = a[xt] || null;
        if (typeof u == "function")
          o || Eg(l);
        else if (o) {
          var d = null;
          if (u && u.hasAttribute("formAction")) {
            if (a = u, o = u[xt] || null)
              d = o.formAction;
            else if (Tr(a) !== null) continue;
          } else d = o.action;
          typeof d == "function" ? l[n + 1] = d : (l.splice(n, 3), n -= 3), Eg(l);
        }
      }
  }
  function wg() {
    function e(u) {
      u.canIntercept && u.info === "react-transition" && u.intercept({
        handler: function() {
          return new Promise(function(o) {
            return a = o;
          });
        },
        focusReset: "manual",
        scroll: "manual"
      });
    }
    function t() {
      a !== null && (a(), a = null), n || setTimeout(l, 20);
    }
    function l() {
      if (!n && !navigation.transition) {
        var u = navigation.currentEntry;
        u && u.url != null && navigation.navigate(u.url, {
          state: u.getState(),
          info: "react-transition",
          history: "replace"
        });
      }
    }
    if (typeof navigation == "object") {
      var n = !1, a = null;
      return navigation.addEventListener("navigate", e), navigation.addEventListener("navigatesuccess", t), navigation.addEventListener("navigateerror", t), setTimeout(l, 100), function() {
        n = !0, navigation.removeEventListener("navigate", e), navigation.removeEventListener("navigatesuccess", t), navigation.removeEventListener("navigateerror", t), a !== null && (a(), a = null);
      };
    }
  }
  function wr(e) {
    this._internalRoot = e;
  }
  Ms.prototype.render = wr.prototype.render = function(e) {
    var t = this._internalRoot;
    if (t === null) throw Error(c(409));
    var l = t.current, n = Yt();
    mg(l, n, e, t, null, null);
  }, Ms.prototype.unmount = wr.prototype.unmount = function() {
    var e = this._internalRoot;
    if (e !== null) {
      this._internalRoot = null;
      var t = e.containerInfo;
      mg(e.current, 2, null, e, null, null), ps(), t[ia] = null;
    }
  };
  function Ms(e) {
    this._internalRoot = e;
  }
  Ms.prototype.unstable_scheduleHydration = function(e) {
    if (e) {
      var t = ff();
      e = { blockedOn: null, target: e, priority: t };
      for (var l = 0; l < En.length && t !== 0 && t < En[l].priority; l++) ;
      En.splice(l, 0, e), l === 0 && Sg(e);
    }
  };
  var Og = s.version;
  if (Og !== "19.3.0")
    throw Error(
      c(
        527,
        Og,
        "19.3.0"
      )
    );
  ee.findDOMNode = function(e) {
    var t = e._reactInternals;
    if (t === void 0)
      throw typeof e.render == "function" ? Error(c(188)) : (e = Object.keys(e).join(","), Error(c(268, e)));
    return e = T(t), e = e !== null ? O(e) : null, e = e === null ? null : e.stateNode, e;
  };
  var xv = {
    bundleType: 0,
    version: "19.3.0",
    rendererPackageName: "react-dom",
    currentDispatcherRef: X,
    reconcilerVersion: "19.3.0"
  };
  if (typeof __REACT_DEVTOOLS_GLOBAL_HOOK__ < "u") {
    var Cs = __REACT_DEVTOOLS_GLOBAL_HOOK__;
    if (!Cs.isDisabled && Cs.supportsFiber)
      try {
        Pa = Cs.inject(
          xv
        ), Ct = Cs;
      } catch {
      }
  }
  return Vu.createRoot = function(e, t) {
    if (!f(e)) throw Error(c(299));
    var l = !1, n = "", a = hh, u = mh, o = gh;
    return t != null && (t.unstable_strictMode === !0 && (l = !0), t.identifierPrefix !== void 0 && (n = t.identifierPrefix), t.onUncaughtError !== void 0 && (a = t.onUncaughtError), t.onCaughtError !== void 0 && (u = t.onCaughtError), t.onRecoverableError !== void 0 && (o = t.onRecoverableError)), t = dg(
      e,
      1,
      !1,
      null,
      null,
      l,
      n,
      null,
      a,
      u,
      o,
      wg
    ), e[ia] = t.current, Pc(e), new wr(t);
  }, Vu.hydrateRoot = function(e, t, l) {
    if (!f(e)) throw Error(c(299));
    var n = !1, a = "", u = hh, o = mh, d = gh, p = null;
    return l != null && (l.unstable_strictMode === !0 && (n = !0), l.identifierPrefix !== void 0 && (a = l.identifierPrefix), l.onUncaughtError !== void 0 && (u = l.onUncaughtError), l.onCaughtError !== void 0 && (o = l.onCaughtError), l.onRecoverableError !== void 0 && (d = l.onRecoverableError), l.formState !== void 0 && (p = l.formState)), t = dg(
      e,
      1,
      !0,
      t,
      l ?? null,
      n,
      a,
      p,
      u,
      o,
      d,
      wg
    ), t.context = hg(null), l = t.current, n = Yt(), n = Ws(n), a = un(n), a.callback = null, sn(l, a, n), l = n, t.current.lanes = l, tu(t, l), zl(t), e[ia] = t.current, Pc(e), new Ms(t);
  }, Vu.version = "19.3.0", Vu;
}
var Dg;
function Hv() {
  if (Dg) return _r.exports;
  Dg = 1;
  function i() {
    if (!(typeof __REACT_DEVTOOLS_GLOBAL_HOOK__ > "u" || typeof __REACT_DEVTOOLS_GLOBAL_HOOK__.checkDCE != "function"))
      try {
        __REACT_DEVTOOLS_GLOBAL_HOOK__.checkDCE(i);
      } catch (s) {
        console.error(s);
      }
  }
  return i(), _r.exports = Uv(), _r.exports;
}
var qv = Hv(), ke = Xr();
const Mr = !1, Zr = 1;
function jv() {
  const i = globalThis.__koltoEngine ??= {};
  return i[Zr] ??= {};
}
function Zs(i, s) {
  const r = jv();
  return i in r || (r[i] = s()), r[i];
}
function Cr(i) {
  const s = globalThis.__koltoEngine?.[Zr];
  s && delete s[i];
}
function wS(i) {
  const s = globalThis.__koltoEngine?.[Zr]?.[i];
  s && s.then((r) => r.dispose()).catch(() => {
  });
}
const ai = () => typeof window < "u" && typeof document < "u", Dr = () => Zs("facade-subs", () => /* @__PURE__ */ new Set());
function e0() {
  let i, s;
  const r = new Promise((c, f) => {
    i = c, s = f;
  });
  return r.catch(() => {
  }), { ready: r, done: i, fail: s };
}
const Vs = () => Zs("facade", () => ({
  e: null,
  p: null,
  idle: !1,
  ...e0(),
  route: () => "Home",
  m: null,
  a: null,
  ai: null,
  disposing: null,
  disposed: !1
}));
function Vr() {
  const i = Vs();
  return i.disposing ? i.disposing.then(() => Vr()) : i.e ? Promise.resolve(i.e) : (i.p ??= (async () => {
    const [{ getBus: s }, { getLatent: r }] = await Promise.all([Promise.resolve().then(() => vS), import("./latent-DgdUo_U0.js")]), c = s();
    c.start({ route: i.route() });
    const { getDirector: f, visitSeed: h } = await import("./director-ZBxCdMjH.js"), y = h(), g = f(y), A = r(y);
    g.start(), c.notifyRoute(i.route(), !1);
    const T = { bus: c, latent: A, director: g, clock: c.clock };
    let O = !1;
    const m = {
      version: 1,
      clock: c.clock,
      bus: c,
      latent: A,
      director: g,
      motion: () => O || i.disposed || i.disposing ? Promise.reject(new Error("Engine is disposing")) : i.m ??= import("./index-Cn-hO3ln.js").then((R) => R.p).then((R) => R.getMotion({ ...T, beat: () => i.ai?.beat() ?? null })).catch((R) => {
        throw i.m = null, R;
      }),
      audio: () => O || i.disposed || i.disposing ? Promise.reject(new Error("Engine is disposing")) : i.a ??= import("./binding-dSBoArXh.js").then((R) => R.b).then((R) => i.ai = R.getAudioEngine(T)).catch((R) => {
        throw i.a = null, R;
      }),
      audioIfLoaded: () => i.ai,
      dispose: () => (i.disposing || (O = !0, i.disposed = !0, i.disposing = (async () => {
        const [R, H] = await Promise.all([
          i.a?.catch(() => null) ?? Promise.resolve(null),
          i.m?.catch(() => null) ?? Promise.resolve(null)
        ]);
        await R?.dispose(), H?.dispose(), g.dispose(), c.dispose(), c.clock.dispose(), i.e = null, i.p = null, i.a = null, i.ai = null, i.m = null, i.idle = !1;
        for (const D of Dr()) D();
        Cr("visitSeed"), Cr("facade");
      })()), i.disposing)
    };
    i.e = m, i.done(m);
    for (const R of Dr()) R();
    return m;
  })().catch((s) => {
    i.p = null, i.fail(s);
    const r = e0();
    throw i.ready = r.ready, i.done = r.done, i.fail = r.fail, s;
  }), i.p);
}
function la() {
  if (!ai()) return null;
  const i = Vs();
  return i.disposing ? null : i.e;
}
function Js(i) {
  if (!ai()) return;
  const s = Vs();
  if (i && (s.route = i), s.disposing) {
    s.disposing.then(() => Js(i));
    return;
  }
  if (s.e || s.p || s.idle) return;
  s.idle = !0;
  const r = () => {
    s.idle = !1, Vr().catch(() => {
    });
  };
  typeof requestIdleCallback == "function" ? requestIdleCallback(r, { timeout: 1500 }) : setTimeout(r, 300);
}
function Lv() {
  return ai() ? Vr() : new Promise(() => {
  });
}
function t0() {
  if (!ai()) return new Promise(() => {
  });
  const i = Vs();
  if (i.disposing) return i.disposing.then(() => t0());
  const s = i.ready;
  return Js(), s;
}
function l0(i) {
  if (!ai()) return () => {
  };
  const s = Dr();
  return s.add(i), () => s.delete(i);
}
function Bv() {
  return la()?.audioIfLoaded()?.pulse() ?? 0;
}
function Yv() {
  return la()?.audioIfLoaded()?.beat() ?? null;
}
const n0 = /* @__PURE__ */ Object.freeze(/* @__PURE__ */ Object.defineProperty({
  __proto__: null,
  beat: Yv,
  bootEngine: Js,
  getEngine: la,
  onEngine: l0,
  pulse: Bv,
  startEngine: Lv,
  whenEngine: t0
}, Symbol.toStringTag, { value: "Module" })), a0 = "kolto:crt", u0 = "kolto:sound", i0 = "kolto_sound";
function Gv() {
  try {
    const i = document.cookie.split(";").map((s) => s.trim()).find((s) => s.startsWith(`${i0}=`))?.split("=")[1];
    if (i === "on" || i === "off") return i === "on";
  } catch {
  }
  return Ls(u0) !== "off";
}
function Kv(i) {
  Wa(u0, i ? "on" : "off");
  try {
    document.cookie = `${i0}=${i ? "on" : "off"}; Path=/; Max-Age=31536000; SameSite=Lax${location.protocol === "https:" ? "; Secure" : ""}`;
  } catch {
  }
}
const Pu = Object.freeze({ music: "classic", tempo: "range", visits: "off" }), s0 = "kolto:music", o0 = "kolto:tempo", c0 = "kolto:visits-mode", Ug = "kolto:visits";
function Ls(i) {
  try {
    return typeof localStorage < "u" ? localStorage.getItem(i) : null;
  } catch {
    return null;
  }
}
function Wa(i, s) {
  try {
    s === null ? localStorage.removeItem(i) : localStorage.setItem(i, s);
  } catch {
  }
}
const r0 = (i) => i === "classic" || i === "generated" || Mr;
function Qv() {
  const i = Ls(s0), s = Ls(o0), r = Ls(c0);
  return {
    music: r0(i) ? i : Pu.music,
    tempo: s === "range" || s === "follow" ? s : Pu.tempo,
    visits: r === "off" || r === "local" ? r : Pu.visits
  };
}
let f0 = null;
const Ur = /* @__PURE__ */ new Set();
function Nr(i) {
  const s = ta.get(), r = { ...s, ...i };
  if (!(r.music === s.music && r.tempo === s.tempo && r.visits === s.visits)) {
    f0 = r;
    for (const c of Ur) c();
  }
}
const ta = {
  get() {
    return f0 ??= typeof window > "u" ? Pu : Qv();
  },
  subscribe(i) {
    return Ur.add(i), () => {
      Ur.delete(i);
    };
  },
  setMusic(i) {
    r0(i) && (Wa(s0, i), Nr({ music: i }));
  },
  setTempo(i) {
    Wa(o0, i), Nr({ tempo: i });
  },
  setVisits(i) {
    Wa(c0, i), i === "off" && Wa(Ug, null), Nr({ visits: i });
  },
  /** Deletes the stored visit count. The mode stays as it is. */
  forgetVisits() {
    Wa(Ug, null);
  }
};
function Xv() {
  return ke.useSyncExternalStore(ta.subscribe, ta.get, () => Pu);
}
function Zv() {
  try {
    return typeof localStorage < "u" && localStorage.getItem(a0) === "1";
  } catch {
    return !1;
  }
}
function Vv(i) {
  try {
    localStorage.setItem(a0, i ? "1" : "0");
  } catch {
  }
}
const d0 = ke.createContext(null);
let Hg = null, Hr = null, Jv = 0, Ju = 0;
function $v() {
  return Hr ? import(
    /* @vite-ignore */
    `${Hr}?retry=${++Jv}`
  ) : import("./audio-dLjQCUZL.js").then((i) => i.e);
}
const h0 = () => Hg ??= $v().catch((i) => {
  throw Hg = null, Hr ??= /https?:\/\/[^\s?'"]+\.js/.exec(String(i?.message))?.[0] ?? null, i;
});
async function Ds(i) {
  const s = ++Ju;
  try {
    const r = la()?.audioIfLoaded();
    if (r) {
      await r.setEnabled(i);
      return;
    }
    const { startEngine: c } = await Promise.resolve().then(() => n0), f = await c();
    if (s !== Ju) return;
    const h = await f.audio();
    if (s !== Ju) return;
    await h.setEnabled(i);
  } catch {
    if (s !== Ju) return;
    const r = await h0();
    if (s !== Ju) return;
    i ? r.startMusic() : r.stopMusic();
  }
}
async function Iv(i) {
  try {
    const { startEngine: s } = await Promise.resolve().then(() => n0);
    (await (await s()).audio()).blip(i);
  } catch {
    (await h0()).blip(i);
  }
}
function Wv({ children: i }) {
  const [s, r] = ke.useState(!1), [c, f] = ke.useState(!0), h = ke.useRef(!0), [y, g] = ke.useState(!1);
  ke.useEffect(() => {
    let U = !0;
    const L = Gv();
    h.current = L, f(L);
    const $ = () => {
      U && h.current && (h.current = !1, f(!1));
    };
    L && Ds(!0).catch($);
    const q = (le) => {
      if (!le.isTrusted || !h.current || le.target instanceof Element && le.target.closest("[data-sound-toggle]") || le instanceof KeyboardEvent && (le.ctrlKey || le.metaKey || le.altKey || le.repeat || le.key.toLowerCase() === "m")) return;
      const he = la()?.audioIfLoaded();
      he && he.state !== "running" && he.setEnabled(!0).catch($);
    }, ae = ["pointerdown", "pointerup", "click", "touchend", "keydown"];
    for (const le of ae) window.addEventListener(le, q);
    return () => {
      U = !1;
      for (const le of ae) window.removeEventListener(le, q);
      Ds(!1).catch(() => {
      });
    };
  }, []), ke.useEffect(() => {
    r(Zv());
    const U = window.matchMedia("(prefers-reduced-motion: reduce)"), L = () => g(U.matches);
    return L(), U.addEventListener("change", L), () => U.removeEventListener("change", L);
  }, []), ke.useEffect(() => {
    document.documentElement.classList.toggle("crt", s);
  }, [s]);
  const A = ke.useCallback(() => {
    r((U) => (Vv(!U), !U));
  }, []), T = ke.useCallback(() => {
    const U = !h.current;
    h.current = U, f(U), Kv(U), Ds(U).catch(() => {
      U && h.current && (h.current = !1, f(!1));
    });
  }, []), O = ke.useCallback(() => {
    if (h.current && la()?.audioIfLoaded()?.state !== "running") {
      Ds(!0).catch(() => {
        h.current && (h.current = !1, f(!1));
      });
      return;
    }
    T();
  }, [T]), m = ke.useCallback(
    (U = "ok") => {
      c && Iv(U).catch(() => {
      });
    },
    [c]
  ), { music: R, tempo: H, visits: D } = Xv(), Z = ke.useMemo(
    () => ({
      crt: s,
      toggleCrt: A,
      sound: c,
      toggleSound: T,
      activateSound: O,
      blip: m,
      reducedMotion: y,
      music: R,
      setMusic: ta.setMusic,
      tempo: H,
      setTempo: ta.setTempo,
      visits: D,
      setVisits: ta.setVisits,
      forgetVisits: ta.forgetVisits
    }),
    [s, A, c, T, O, m, y, R, H, D]
  );
  return /* @__PURE__ */ M.jsx(d0.Provider, { value: Z, children: i });
}
function m0() {
  const i = ke.useContext(d0);
  if (!i) throw new Error("usePrefs outside PrefsProvider");
  return i;
}
const Fv = "https://kolto-labs.org/site", Pv = (i) => /^https?:/.test(i) ? i : Fv + (i.startsWith("/") ? i : `/${i}`), qr = /* @__PURE__ */ new Set();
let g0 = 0;
const jr = () => qr.forEach((i) => i());
typeof window < "u" && (window.addEventListener("hashchange", jr), window.addEventListener("popstate", jr));
const eb = (i) => (qr.add(i), () => {
  qr.delete(i);
}), tb = () => `${location.hash}|${g0}`;
function p0() {
  const i = ke.useSyncExternalStore(eb, tb, () => "|0");
  return ke.useMemo(() => {
    const [s, r] = i.split("|");
    return { pathname: location.pathname, search: location.search, hash: s, key: r };
  }, [i]);
}
function Jr() {
  return (i) => {
    if (typeof i == "string")
      return;
    const s = (i.pathname ?? location.pathname) + (i.search ?? location.search) + (i.hash ?? "");
    history.replaceState(history.state, "", s), g0++, jr();
  };
}
function y0({ to: i, className: s, children: r, ...c }) {
  const f = typeof s == "function" ? s({ isActive: !1 }) : s;
  return /* @__PURE__ */ M.jsx("a", { href: Pv(i), className: f, ...c, children: r });
}
const lb = y0;
function li(i) {
  if (!(i instanceof HTMLElement)) return !1;
  if (i.isContentEditable) return !0;
  const s = i.tagName;
  if (s === "TEXTAREA" || s === "SELECT") return !0;
  if (s === "INPUT") {
    const r = i.type;
    return !["button", "submit", "reset", "checkbox"].includes(r);
  }
  return !1;
}
const ei = [];
let qg = !1;
function nb(i) {
  if (i.defaultPrevented || i.ctrlKey || i.metaKey || i.altKey || i.repeat || li(i.target) || document.querySelector("dialog[open]")) return;
  const s = i.key.length === 1 ? i.key.toLowerCase() : i.key;
  for (let r = ei.length - 1; r >= 0; r--) {
    const c = ei[r][s];
    if (c) {
      i.preventDefault(), c(i);
      return;
    }
  }
}
function ab(i, s = []) {
  ke.useEffect(() => {
    qg || (window.addEventListener("keydown", nb), qg = !0);
    const r = i;
    return ei.push(r), () => {
      const c = ei.indexOf(r);
      c >= 0 && ei.splice(c, 1);
    };
  }, s);
}
const ub = "https://kolto-labs.org", ib = { "/": { title: "Kolto Labs · Project Telos, KotOR in your browser", description: "Project Telos is KotOR I & II in your browser, with mods, a debugger and TAS tools. In development. Bring your own game." }, "/about": { title: "About Kolto Labs · Project Telos and KotOR tools", description: "Kolto Labs is an independent, non-commercial fan project. Our main project is Project Telos, KotOR in the browser. We also release kq and Rust format crates." }, "/projects": { title: "Projects · Project Telos, kq, kotor-formats", description: "Every Kolto Labs project and its status. Project Telos is in development. kq and the Rust format crates are released." }, "/roadmap": { title: "Roadmap · What Kolto Labs ships next", description: "What has shipped and what comes next: Project Telos, Hyperstim, Adrenal and Hrakert." }, "/play": { title: "Play KOTOR · Project Telos", description: "Project Telos is in development and not open yet. Here is what it will do and how your own copy of the game gets in." }, "/faq": { title: "FAQ · Project Telos and Kolto Labs", description: "Is it legal? Can I play KOTOR in the browser yet? Where does the game come from? How do I install kq? Answers about Project Telos and Kolto Labs." }, "/join": { title: "Contribute · Join Kolto Labs", description: "Help build KotOR tooling. We need reverse engineers, Rust developers, NWScript modders, test authors, writers and artists." }, "/credits": { title: "Credits and prior art · Kolto Labs", description: "The tools, people and communities Kolto Labs builds on: TSLPatcher, KotOR Tool, DeNCS, Deadly Stream and more." } }, sb = { kicker: "PROJECT TELOS · KOTOR I & II IN YOUR BROWSER", headline: "Life support for the Odyssey engine.", sub: "We're building Project Telos: KotOR I and II in your browser, with mods, a debugger and TAS tools. It's in development. Bring your own game, we bring the kolto.", ctas: [{ label: "Play now", href: "/play" }, { label: "About Project Telos", href: "/projects/#project-telos" }, { label: "Join Discord", href: "https://discord.gg/YT5V94PMzk" }, { label: "GitHub", href: "https://github.com/kolto-labs" }] }, ob = `  ▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄

  ██  ██   ████   ██      ██████   ████       ██       ████   █████    █████
  ██ ██   ██  ██  ██        ██    ██  ██      ██      ██  ██  ██  ██  ██
  ████    ██  ██  ██        ██    ██  ██      ██      ██████  █████    ████
  ▓▓ ▓▓   ▓▓  ▓▓  ▓▓        ▓▓    ▓▓  ▓▓      ▓▓      ▓▓  ▓▓  ▓▓  ▓▓      ▓▓
  ▒▒  ▒▒   ▒▒▒▒   ▒▒▒▒▒▒    ▒▒     ▒▒▒▒       ▒▒▒▒▒▒  ▒▒  ▒▒  ▒▒▒▒▒   ▒▒▒▒▒

                                                                   ░▒▓ kL! ▓▒░
                               p r e s e n t s

             ░▒▓█  L I F E   S U P P O R T   F O R   T H E  █▓▒░
                         O D Y S S E Y   E N G I N E

═══════════════════════════════[ RELEASE INFO ]═══════════════════════════════

   GROUP ..........: Kolto Labs
   FOUNDED ........: 2026
   GAMES ..........: KotOR I & KotOR II: The Sith Lords
   PROTECTION .....: None.
   SUPPLIED BY ....: the community
   HOME ...........: https://kolto-labs.org
   SOURCE .........: https://github.com/kolto-labs

──────────────────────────────────[ NOTES ]───────────────────────────────────

   We build tools for Knights of the Old Republic and The Sith Lords.
   The main one is Project Telos: KotOR in your browser, with mods, a
   debugger and TAS tools. It's in development. You bring your own
   copy of the game. Two smaller tools are out already: readers and
   writers for the formats the games keep their data in, and a query
   tool for your install.

─────────────────────────────────[ RELEASES ]─────────────────────────────────

   project-telos ... KotOR in your browser                 [ IN DEVELOPMENT  ]
   kq .............. query an install like plain text      [ RELEASED v0.3.0 ]
   kotor-formats ... shared K1/K2 format crates            [ RELEASED        ]
   hyperstim ....... script extender                       [ IN DEVELOPMENT  ]
   adrenal ......... scripting for mods                    [ IN DEVELOPMENT  ]
   hrakert ......... long-term, nothing public             [ PLANNED         ]
   ahto ............ docs hub                              [ PLANNED         ]

───────────────────────────────[ HOW TO PLAY ]────────────────────────────────

   Project Telos isn't open yet. This is how it will go.

   1. Open kolto-labs.org and press Play in your browser.

   2. Bring your own game. Link a copy you own from Steam, GOG or
      Amazon, or upload your own game files. We don't host the game.

   3. Pick KotOR or The Sith Lords and start playing.

   4. Add mods and extensions from inside the app. Open the debugger
      when something misbehaves.

   Looking for the command-line tool? That's kq: github.com/kolto-labs/kq

────────────────────────────[ WE ARE LOOKING FOR ]────────────────────────────

   · reverse engineers who read 32-bit x86 comfortably (Ghidra, IDA)
   · Rust developers who enjoy binary formats and exact round-trips
   · modders who want to shape the scripting API
   · modders and testers for Project Telos
   · technical writers for Ahto
   · ASCII/ANSI artists and chiptune musicians
   · players on every build: disc, Steam, GOG and the rest

   Open an issue or a pull request.

─────────────────────────────────[ CREDITS ]──────────────────────────────────

   Respect to the ones who mapped this engine first:

   stoffe for TSLPatcher · Fred Tetra for KotOR Tool · the authors of
   DeNCS, nwnnsscomp and MDLOps · the kotorblender lineage

   Thanks to Deadly Stream · the LucasForums archivists · the KOTOR
   Community Portal · r/kotor · Nexus Mods · NWNX · the decomp community

──────────────────────────────────[ LEGAL ]───────────────────────────────────

   Independent, non-commercial. Not affiliated with, endorsed by or
   sponsored by Lucasfilm, Disney, BioWare, Electronic Arts, Obsidian,
   Aspyr or Saber Interactive. No game assets and no game code in our
   repositories. Bring your own legal copy. We do not condone piracy.

  ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀
   bring your own game · we bring the kolto  kolto-labs.org
`, cb = "Kolto Labs is an independent, **non-commercial** fan project. It is **not affiliated with, endorsed by, or sponsored by** Lucasfilm, Disney, BioWare, Electronic Arts, Obsidian, Aspyr or Saber Interactive. Star Wars, Knights of the Old Republic and related marks belong to their owners. Our repositories contain **no game assets or copyrighted game code**. You need a **legally obtained copy** of the games. We do not condone piracy.", rb = { sections: [{ id: "about", heading: "What Kolto Labs is", body: `Kolto Labs is an independent, non-commercial fan project. We build tools for *Star Wars: Knights of the Old Republic* and *Knights of the Old Republic II: The Sith Lords*.

Our main project is **Project Telos**: KotOR in your browser, with a library of mods and extensions, a full debugger and TAS tools. It's in development and not open to the public yet. You bring your own copy of the game.

We also release smaller tools. **kq** lets you query a game install from the command line, and \`kotor-formats\` is a set of shared Rust libraries for the games' file formats. Both are released.

The name comes from kolto, the healing medium harvested in the oceans of Manaan. The games are more than twenty years old, and people still mod them.` }, { id: "mission", heading: "Mission", body: `Keep the games moddable for the next twenty years.

Project Telos is meant to give modders one place to publish and players one place to run mods. The plan is for mods to run in the browser, so a modder's files stay under their control and players get updates without reinstalling.` }, { id: "how-we-work", heading: "How we work", body: `- Each released project has one repository, under [github.com/kolto-labs](https://github.com/kolto-labs).
- Bugs and feature requests go in public issues.` }, { id: "why-reverse-engineering", heading: "Standing on prior work", body: `The games never shipped with public documentation or an official modding toolset. Modders mapped the engine themselves, and that work produced TSLPatcher, KotOR Tool, DeNCS and two decades of mods. We build on it and credit it.

We work with games we own. We never commit game assets or original executables. Project Telos doesn't include the game either: you link your own copy from Steam, GOG or Amazon, or upload your own files.` }, { id: "not-affiliated", heading: "Not affiliated", body: "We're not affiliated with Lucasfilm, BioWare, Obsidian or the games' publishers. Is it legal? Yes. We build interoperable tools for games people already own, and we ship none of the games' content." }] }, fb = [{ slug: "project-telos", name: "Project Telos", repo: null, tagline: "KotOR in your browser, with mods, a debugger and TAS tools.", description: `We're building Project Telos to run KotOR I and II in a web browser, with a library of mods and extensions, a full debugger and TAS tools. It's in development and not open to the public yet.

You bring your own game. You'll link a copy from Steam, GOG or Amazon, or upload your own files. Project Telos doesn't include the game.`, status: "in-development", lang: "TBD", license: "TBD", version: null, features: ["Add mods and extensions from inside the app; updates arrive without a reinstall", "A full debugger", "TAS tools", "Link your game from Steam, GOG or Amazon, or upload your own files", "Phones, tablets and TVs are planned. None of them work yet"], install: { cargo: null, shell: null, powershell: null } }, { slug: "kq", name: "kq", repo: "https://github.com/kolto-labs/kq", tagline: "Query a KotOR installation like it was plain text.", description: "kq is a command-line tool, separate from Project Telos. kq treats a KotOR or TSL game folder as structured, searchable data. It reads the archives in place, so nothing gets extracted first. Questions work the way rg works on a source tree and jq works on JSON. Start with kq which: every copy of a resource in engine resolve order, with a star on the copy the game actually loads.", status: "released", lang: "Rust", license: "MIT", version: "0.3.0", features: ["which: every copy of a resource in engine resolve order (Override, modules, BIFs), with the loaded copy starred", "cat: GFF, 2DA, TLK, SSF, NCS (decompiled to NSS), MDL, walkmeshes and more as an outline, gron lines, JSON or raw bytes", "grep: regex search over decoded contents; hits are field paths, not byte offsets", "delta, patch and merge: structural diffs and three-way merges of decoded resources", "graph: an inventory of used, unused and overshadowed resources in an install", "JSON and JSONL output plus stable exit codes, so scripts can branch on results", "Works on a full install, a single module, or a folder of loose files"], install: { cargo: "cargo install --git https://github.com/kolto-labs/kq --locked", shell: "curl -LsSf https://github.com/kolto-labs/kq/releases/download/v0.3.0/install.sh | KQ_REPO=kolto-labs/kq sh", powershell: 'powershell -ExecutionPolicy ByPass -c "Set-Item Env:KQ_REPO kolto-labs/kq; irm https://github.com/kolto-labs/kq/releases/download/v0.3.0/install.ps1 | iex"' } }, { slug: "kotor-formats", name: "kotor-formats", repo: "https://github.com/kolto-labs/kotor-formats", tagline: "One copy of the byte layouts, so a patcher, a compiler and a query tool cannot drift apart.", description: "Three tools were each carrying their own copy of the KotOR I and II byte layouts, free to drift apart. These Rust crates are the one copy they all read from. Small on purpose, so each tool takes only what it needs: kotor-ncs-isa (the NCS instruction set as data), kotor-ncs (NCS read/write plus a decompiler built on the DeNCS algorithm), kotor-formats (GFF, 2DA, TLK, SSF, ERF/RIM) and kotor-diff (structural comparison).", status: "released", lang: "Rust", license: "MIT", version: null, features: ["Byte-exact round trips: type tags, field widths, raw labels and padding are preserved, not normalised", "Lossless text: a total Latin-1 mapping, so encode(decode(x)) == x for all 256 byte values", "Strict by default, accepting what TSLPatcher accepted; opt-in leniency for read-only tools", "Errors in the (GFF-1) / (2DA-8) form mod authors already know from install logs", "Early: the API is not stable yet, so depend on a git tag"], install: { cargo: "cargo add kotor-formats --git https://github.com/kolto-labs/kotor-formats", shell: null, powershell: null } }, { slug: "hyperstim", name: "Hyperstim", repo: null, tagline: "A script extender for KotOR and TSL.", description: "", status: "in-development", lang: "TBD", license: "TBD", version: null, features: [], install: { cargo: null, shell: null, powershell: null } }, { slug: "adrenal", name: "Adrenal", repo: null, tagline: "Scripting for KotOR and TSL mods.", description: "", status: "in-development", lang: "TBD", license: "TBD", version: null, features: [], install: { cargo: null, shell: null, powershell: null } }, { slug: "hrakert", name: "Hrakert", repo: null, tagline: "A long-term project.", description: "", status: "planned", lang: "TBD", license: "TBD", version: null, features: [], install: { cargo: null, shell: null, powershell: null } }, { slug: "ahto", name: "Ahto", repo: null, tagline: "The Kolto Labs docs hub.", description: "This website is its first room.", status: "planned", lang: "TBD", license: "TBD", version: null, features: [], install: { cargo: null, shell: null, powershell: null } }], db = [{ phase: "00", title: "TRIAGE // foundations", status: "done", progress: 100, items: [{ text: "kq and the format crates released", done: !0 }, { text: "Org, repositories and this site", done: !0 }] }, { phase: "01", title: "TELOS // Project Telos", status: "active", progress: null, items: [{ text: "KotOR I and II in the browser, with your own copy of the game", done: !1 }, { text: "Link a copy from Steam, GOG or Amazon, or upload your own files", done: !1 }, { text: "Mod and extension library with easy updates", done: !1 }, { text: "Debugger and TAS tools", done: !1 }, { text: "Phones, tablets and TVs", done: !1 }] }, { phase: "02", title: "STIM // Hyperstim and Adrenal", status: "active", progress: null, items: [{ text: "Hyperstim: work under way for both games", done: !1 }, { text: "Hyperstim: script bindings for modders", done: !1 }, { text: "Adrenal: scripting for mods", done: !1 }] }, { phase: "03", title: "ARCHIVE // Ahto", status: "next", progress: null, items: [{ text: "Format specs and reference docs", done: !1 }, { text: "Guides for modders", done: !1 }] }, { phase: "04", title: "RIFT // Hrakert", status: "later", progress: null, items: [{ text: "Long-term work, nothing public yet", done: !1 }] }], hb = [{ q: "What is Kolto Labs?", a: "An independent group building tools for KotOR I and II. Our main project is Project Telos: KotOR in your browser, with mods, a debugger and TAS tools. It's in development. Released so far are the kq query tool and the kotor-formats libraries, on GitHub under github.com/kolto-labs." }, { q: "What is Project Telos?", a: "Our main project. It's KotOR I and II in your browser, with a library of mods and extensions, a full debugger and TAS tools. It's in development and not open to the public yet. The goal is one place for modders to publish and for players to run mods, with updates that don't need a reinstall." }, { q: "Is this legal?", a: "Yes. We build interoperable tools for games people already own. Our repositories contain no game assets and no copyrighted game code, and our tools need your own legally obtained copy of the games to do anything." }, { q: "Are you affiliated with Lucasfilm, Disney, BioWare, Obsidian, Aspyr or Saber?", a: "No. Kolto Labs is an independent, non-commercial community project, and none of those companies endorse or sponsor it. We have no information about any official Star Wars game, including the announced remake. Our work targets the original games." }, { q: "Where do I get the games?", a: "Buy them. Both games are sold on current PC storefronts, and your old discs work too. We don't help with, link to or answer questions about pirated copies." }, { q: "Can I play KOTOR in the browser today?", a: 'Not yet. Project Telos is in development. The "Play in your browser" button goes to a page that explains what to expect, and it will open the game once there is something to open.' }, { q: "Where does the game come from?", a: "From you. Project Telos doesn't include the game. You'll link a copy you own from Steam, GOG or Amazon, which is the way we recommend, or upload your own game files. Both are planned and neither is open yet." }, { q: "Will it run on my phone, tablet or TV?", a: "That's planned. Project Telos is built for the browser, and we want it on phones, tablets and TVs. None of those work yet." }, { q: "Which versions of the games do your tools support?", a: "Depends on the tool. kq and the format libraries read the games' data files, so they work with any install that has the standard layout. Project Telos and Hyperstim aren't out yet." }, { q: "When is Hyperstim coming out?", a: "When it's done. It's in development and built by volunteers. Watch the roadmap." }, { q: "Is Hyperstim a new engine, a remake or an emulator?", a: "No. It's built for the original games." }, { q: "How do I install kq?", a: 'kq is a command-line tool, separate from Project Telos. Run the installer for your system.\n\n```sh\n# macOS / Linux\ncurl -LsSf https://github.com/kolto-labs/kq/releases/download/v0.3.0/install.sh | KQ_REPO=kolto-labs/kq sh\n```\n\n```powershell\n# Windows\npowershell -ExecutionPolicy ByPass -c "Set-Item Env:KQ_REPO kolto-labs/kq; irm https://github.com/kolto-labs/kq/releases/download/v0.3.0/install.ps1 | iex"\n```\n\nOr build it with Cargo:\n\n```sh\ncargo install --git https://github.com/kolto-labs/kq --locked\n```\n\nPlain `cargo install kq` won\'t work, because the kq name on crates.io belongs to an unrelated tool.' }, { q: "Does kq replace KotOR Tool, TSLPatcher or the other editors and patchers?", a: "No. kq is a command-line query tool: it lists, resolves, prints, searches and diffs. It doesn't edit archives, compile scripts or install mods. Use it for investigating and analyzing the game's files and content." }, { q: "Do you use decompiled game code?", a: "Not in the libraries or tools. Details are in our reverse-engineering policy." }, { q: "Why Rust?", a: "Parsing files from strangers' mods is exactly where memory safety pays off, and Rust gives us single static binaries, good cross-platform tooling and fast tests." }, { q: "Will Hyperstim or Adrenal trip my antivirus?", a: "Possibly. Antivirus scanners are wary of game add-ons." }, { q: "Is there a Discord or forum?", a: "Yes — join our [Discord server](https://discord.gg/YT5V94PMzk)." }, { id: "donations", q: "Do you take donations?", a: "We aren't set up to. The most useful thing you can give us is a bug report with steps to reproduce it." }, { q: "How can I help?", a: "Spread the word and link us. Our home is [github.com/kolto-labs](https://github.com/kolto-labs)." }, { q: "Why is it called Kolto Labs?", a: "Kolto is the healing medium in KotOR, the stuff harvested on Manaan. That's basically what these projects do to an old engine: patch it, heal it, extend it. So I named it after kolto, and the rest followed the theme: Hyperstim, Adrenal, and release channels named after medpacs. Project Telos takes its name from the restoration effort in KotOR II." }], mb = { lede: "Project Telos is in development and isn't open yet, so there is nothing to launch from this page.", sections: [{ id: "what", heading: "What it will be", body: "KotOR I and II in your browser, with a library of mods and extensions you add from inside the app, a full debugger and TAS tools. Updates to mods arrive without a reinstall." }, { id: "your-game", heading: "Your game", body: "Project Telos doesn't include the game, and we don't host game files. You'll link a copy you own from Steam, GOG or Amazon, which is the way we recommend, or upload your own game files." }, { id: "devices", heading: "Where it will run", body: "It is built for the browser. Phones, tablets and TVs are planned, and none of them work yet." }, { id: "today", heading: "What you can use today", body: "The kq query tool and the kotor-formats libraries are released. See [Projects](/projects/#kq). Progress on Project Telos is on the [roadmap](/roadmap/)." }] }, gb = { intro: "Kolto Labs is built by volunteers. Open an issue, send a pull request, or pick up something labelled good first issue.", lookingFor: [{ role: "Reverse engineers", detail: "Comfortable in 32-bit x86 and MSVC-era C++, with Ghidra, IDA or a debugger." }, { role: "Rust developers", detail: "You like binary formats, property tests and byte-exact round trips. kq and kotor-formats both have open issues." }, { role: "NWScript modders", detail: "You know what the vanilla command set can't do. Help shape Hyperstim so it makes sense to the people who'll use it." }, { role: "Scripting developers", detail: "Help shape Adrenal's API and its error messages." }, { role: "Test authors", detail: "Write tests that pin down engine behaviour and catch regressions in tools and mods." }, { role: "Technical writers", detail: "Write specifications and guides for Ahto." }, { role: "Artists and musicians", detail: "ASCII/ANSI art, pixel fonts, chiptune. Original work only, under an open license." }, { role: "Players on every build", detail: "Tell us what differs between the disc, Steam, GOG and other builds." }], steps: ["Read [CONTRIBUTING.md](https://github.com/kolto-labs/.github/blob/main/CONTRIBUTING.md) and the [reverse-engineering policy](/join/#re-policy). They're short.", "Find something to do: a good first issue, a bug you've hit, or a gap in the docs.", "Comment on the issue so nobody duplicates your work.", "Fork, branch, keep the change focused. Add or update tests.", "Open a pull request. CI runs, and review happens in public."], rePolicy: `**Short version.** We reverse-engineer games we own, for interoperability, preservation and modding, and we keep our repositories clean.

- **Never commit** game assets, original executables, extracted game files, or anything from leaked or confidential material. Test fixtures are synthetic or generated.
- **Write your own code.** Don't paste disassembler or decompiler output into our repositories.
- **Conflicts of interest.** If you've had access to confidential source or documentation for these games, or work under an NDA that covers them, tell us before contributing to affected areas.`, conduct: `We follow the [Contributor Covenant 2.1](https://www.contributor-covenant.org/version/2/1/code_of_conduct/).

- Be kind. Critique code and ideas, not people.
- Assume good faith, and ask before you assume.
- Newcomers are welcome. There are no stupid questions about a twenty-year-old undocumented engine.
- No harassment, personal attacks or discrimination, in our spaces or aimed at people in them.
- Don't publish anyone's private information.

Reports go to the maintainers privately and are handled in confidence. Enforcement follows the Covenant's guidelines, from a private warning up to a permanent ban.` }, pb = { communities: [{ name: "Deadly Stream", url: "https://deadlystream.com", why: "Where KotOR modding lives: files, forums, works in progress, and a culture that takes credit and permissions seriously." }, { name: "LucasForums Archive Project", url: "https://lucasforumsarchive.com/forum/324", why: "For keeping the modding boards where most of the original KotOR tools and knowledge were built." }, { name: "KOTOR Community Portal", url: "https://kotor.neocities.org/modding/", why: "Curated mod builds. A lot of players learned how to mod these games properly from them." }, { name: "r/kotor", url: "https://www.reddit.com/r/kotor/", why: "Twenty years on and still arguing about Revan. Long may it continue." }, { name: "Nexus Mods", url: "https://www.nexusmods.com/games/kotor", why: "A second home for KotOR and TSL mods, and for the people who make them." }, { name: "NWNX", url: "https://github.com/nwnxee/unified", why: "The Neverwinter Nights extender community showed how far a script extender on a BioWare engine can go." }, { name: "The decompilation community", url: "https://decomp.dev", why: "decomp.dev, decomp.me, Decompedia and the teams behind them showed that matching decompilation of a whole game is achievable, and that progress can be public." }], priorArt: [{ name: "TSLPatcher", by: "stoffe", url: "https://deadlystream.com/files/file/1039-tsl-patcher-tlked-and-accessories/", why: "The installer most KotOR mods ship with. kotor-formats is strict by default and accepts what TSLPatcher accepts." }, { name: "nwnnsscomp", by: "Torlack (Edward T. Smith)", url: "https://deadlystream.com/files/category/17-modding-tools/", why: "Torlack's NWScript compiler from Neverwinter Nights. Modified builds of it still compile KotOR scripts, and TSLPatcher ships with one." }, { name: "KotOR Tool", by: "Fred Tetra", url: "https://deadlystream.com/files/file/280-kotor-tool/", why: "An editor for 2DA tables, scripts, templates and modules. Fred Tetra started it to experiment with 2DA files and scripts." }, { name: "DeNCS", by: "JdNoa and Dashus", url: "https://deadlystream.com/topic/12046-dencs-convert-ncs-back-to-source/", why: "Turns compiled NCS scripts back into NSS source. JdNoa wrote the decompiler and Dashus the interface. The decompiler in kotor-ncs builds on its algorithm." }, { name: "MDLOps and kotorblender", by: "Chuck Chargin Jr., ndix UR and seedhartha", url: "https://github.com/seedhartha/kotorblender", why: "[MDLOps](https://deadlystream.com/files/file/779-mdlops/) converts KotOR's binary models to text and back. Chuck Chargin Jr. wrote it and ndix UR took it to 1.0. kotorblender imports and exports the same models in Blender. It is a fork of Purifier and ndix UR's KotORBlender, which grew out of Symmetric's NeverBlender." }, { name: "K1SE and K2SE", by: "TheMMN (K1SE) and Renan Macena (K2SE)", url: "https://github.com/renanaugustomacena-ux/K2SE", why: "Script extenders that add new NWScript functions to the Steam builds of KotOR and TSL. [K1SE](https://deadlystream.com/topic/12324-resourcekotor-script-extender-k1sekse-100zip/) is on Deadly Stream and K2SE is on GitHub." }], scroller: "KOLTO LABS PRESENTS ... LIFE SUPPORT FOR THE ODYSSEY ENGINE ... RESPECT TO STOFFE FOR TSLPATCHER, FRED TETRA FOR KOTOR TOOL AND EVERYONE WHO MAPPED THIS ENGINE BEFORE US ... THANKS TO DEADLY STREAM ... THE LUCASFORUMS ARCHIVISTS ... THE KOTOR COMMUNITY PORTAL ... THE KOTORBLENDER LINEAGE ... NWNX ... THE DECOMP COMMUNITY ... R/KOTOR ... AND EVERY MODDER STILL SHIPPING FIXES FOR A TWENTY-YEAR-OLD GAME ... PROTECTION: NONE ... BRING YOUR OWN GAME, WE BRING THE KOLTO ... WRAPPING AROUND ..." }, yb = { boilerplateShort: "Kolto Labs is an independent group that builds tools for Star Wars: Knights of the Old Republic I and II. Its main project, Project Telos, is KotOR in the browser with mods, a debugger and TAS tools, and is in development. kq queries a game install from the command line, and kotor-formats is a set of shared Rust libraries for the games' file formats. Both are released.", boilerplateLong: "Kolto Labs is an independent, non-commercial group that builds tools for Star Wars: Knights of the Old Republic and Knights of the Old Republic II: The Sith Lords. Its main project, Project Telos, is in development: the games in a web browser, with a library of mods and extensions, a full debugger and TAS tools. Players bring their own copy of the game. Released: kq, a command-line tool that lets modders query a game installation, and kotor-formats, shared Rust readers and writers for the games' file formats. Released code is published at github.com/kolto-labs. Kolto Labs is not affiliated with Lucasfilm, Disney, BioWare, Electronic Arts, Obsidian Entertainment, Aspyr Media or Saber Interactive, and its repositories contain no game assets." }, vb = [{ name: "Medpac", channel: "stable", desc: "Tagged releases on GitHub." }], bb = { faq: "Yes, quietly. Kolto Labs stays non-commercial, so there are no tiers, rewards or early access. Money pays for hosting and CI. If you want to chip in: {links}. A bug report with steps to reproduce still helps more.", links: [{ name: "GitHub Sponsors", url: null }, { name: "Open Collective", url: null }, { name: "Ko-fi", url: null }, { name: "Buy Me a Coffee", url: null }, { name: "Patreon", url: "https://www.patreon.com/koltolabs" }] }, Sb = {
  siteUrl: ub,
  meta: ib,
  hero: sb,
  homeNfo: ob,
  disclaimer: cb,
  about: rb,
  projects: fb,
  roadmap: db,
  faq: hb,
  play: mb,
  join: gb,
  greets: pb,
  press: yb,
  releaseChannels: vb,
  support: bb
}, v0 = Sb;
function Tb(i) {
  const s = (f) => f.replace(/\(\/join\/?#/g, "(/#").replace("See the Join page.", "Start at [github.com/kolto-labs](https://github.com/kolto-labs)."), { "/join": r, ...c } = i.meta;
  return {
    ...i,
    meta: c,
    about: { ...i.about, sections: i.about.sections.map((f) => ({ ...f, body: s(f.body) })) },
    faq: i.faq.map((f) => ({ ...f, a: s(f.a) }))
  };
}
const jg = (v0.support?.links ?? []).filter(
  (i) => typeof i.url == "string" && i.url.length > 0
);
function Eb(i) {
  if (!i.support || jg.length === 0) return i;
  const s = jg.map((c) => `[${c.name}](${c.url})`).join(" · "), r = i.support.faq.replace("{links}", s);
  return { ...i, faq: i.faq.map((c) => c.id === "donations" ? { ...c, a: r } : c) };
}
const $r = Eb(Tb(v0));
($r.siteUrl || "https://kolto-labs.org").replace(/\/+$/, "");
const wb = {
  discord: "https://discord.gg/YT5V94PMzk"
}, Ob = "2026-10-20T01:26:36.402Z", _b = [{ name: "kotor-formats", description: "Readers and writers for the Odyssey engine file formats used by Knights of the Old Republic I and II.", language: "Rust", license: "MIT", stars: 0, pushedAt: "2026-10-14T12:35:36Z", url: "https://github.com/kolto-labs/kotor-formats", fork: !1, defaultBranch: "main", release: { tag: "v0.1.0", prerelease: !1, url: "https://github.com/kolto-labs/kotor-formats/releases/tag/v0.1.0", publishedAt: "2026-09-08T04:49:39Z", assets: [] }, stats: { stars: 0, downloads: 0, contributors: 3, weeklyCommits: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19, 2, 0, 1, 0, 3, 0, 0] }, dependsOn: [], crates: [{ name: "kotor-ncs-isa", bin: !1 }, { name: "kotor-ncs", bin: !1 }, { name: "kotor-formats", bin: !1 }, { name: "kotor-diff", bin: !1 }], pkgName: null, features: [], files: ["Cargo.toml", "README.md", "crates/kotor-diff/Cargo.toml", "crates/kotor-formats/Cargo.toml", "crates/kotor-ncs-isa/Cargo.toml", "crates/kotor-ncs/Cargo.toml"] }, { name: "kq", description: "Query a Knights of the Old Republic installation like it was plain text.", language: "Rust", license: "MIT", stars: 2, pushedAt: "2026-10-14T12:35:39Z", url: "https://github.com/kolto-labs/kq", fork: !1, defaultBranch: "main", release: { tag: "v0.3.0", prerelease: !1, url: "https://github.com/kolto-labs/kq/releases/tag/v0.3.0", publishedAt: "2026-09-28T14:17:48Z", assets: [{ name: "install.ps1", url: "https://github.com/kolto-labs/kq/releases/download/v0.3.0/install.ps1", downloads: 6 }, { name: "install.sh", url: "https://github.com/kolto-labs/kq/releases/download/v0.3.0/install.sh", downloads: 3 }] }, stats: { stars: 2, downloads: 14, contributors: 4, weeklyCommits: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 21, 5, 0, 43, 3, 2, 0, 0] }, dependsOn: ["kotor-formats"], crates: [{ name: "kq-format", bin: !1 }, { name: "kq-index", bin: !1 }, { name: "kq-cli", bin: !0 }, { name: "kq-ncs", bin: !1 }], pkgName: null, features: [], files: ["Cargo.toml", "README.md", "crates/kq-cli/Cargo.toml", "crates/kq-format/Cargo.toml", "crates/kq-index/Cargo.toml", "crates/kq-ncs/Cargo.toml"] }, { name: "OdyPatcher", description: "TSLPatcher rewrite. Installs KotOR and TSL mods.", language: "Rust", license: "AGPL-3.0", stars: 0, pushedAt: "2026-10-19T05:38:22Z", url: "https://github.com/kolto-labs/OdyPatcher", fork: !1, defaultBranch: "main", release: { tag: "v0.2.1", prerelease: !1, url: "https://github.com/kolto-labs/OdyPatcher/releases/tag/v0.2.1", publishedAt: "2026-10-19T05:38:22Z", assets: [{ name: "odypatcher-linux-arm64.tar.gz", url: "https://github.com/kolto-labs/OdyPatcher/releases/download/v0.2.1/odypatcher-linux-arm64.tar.gz", downloads: 0 }, { name: "odypatcher-linux-x86_64.tar.gz", url: "https://github.com/kolto-labs/OdyPatcher/releases/download/v0.2.1/odypatcher-linux-x86_64.tar.gz", downloads: 1 }, { name: "odypatcher-macos-arm64.tar.gz", url: "https://github.com/kolto-labs/OdyPatcher/releases/download/v0.2.1/odypatcher-macos-arm64.tar.gz", downloads: 0 }, { name: "odypatcher-macos-x86_64.tar.gz", url: "https://github.com/kolto-labs/OdyPatcher/releases/download/v0.2.1/odypatcher-macos-x86_64.tar.gz", downloads: 0 }, { name: "odypatcher-windows-arm64.tar.gz", url: "https://github.com/kolto-labs/OdyPatcher/releases/download/v0.2.1/odypatcher-windows-arm64.tar.gz", downloads: 0 }, { name: "odypatcher-windows-x86_64.tar.gz", url: "https://github.com/kolto-labs/OdyPatcher/releases/download/v0.2.1/odypatcher-windows-x86_64.tar.gz", downloads: 0 }, { name: "odypatcher-windows7-x86.tar.gz", url: "https://github.com/kolto-labs/OdyPatcher/releases/download/v0.2.1/odypatcher-windows7-x86.tar.gz", downloads: 1 }, { name: "SHA256SUMS.txt", url: "https://github.com/kolto-labs/OdyPatcher/releases/download/v0.2.1/SHA256SUMS.txt", downloads: 1 }] }, stats: { stars: 0, downloads: 5, contributors: 4, weeklyCommits: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 23, 0, 13, 0, 0, 5, 8] }, dependsOn: ["kotor-formats"], crates: [{ name: "odypatcher", bin: !0 }], pkgName: null, features: [], files: ["Cargo.toml", "README.md"] }], xb = {
  fetchedAt: Ob,
  repos: _b
}, Ab = /* @__PURE__ */ new Set([
  "https://github.com/kolto-labs/kq/releases/download/v0.3.0/install.sh",
  "https://github.com/kolto-labs/kq/releases/download/v0.3.0/install.ps1"
]), b0 = xb, zb = b0.repos, Lg = "Not stated";
function Rb(i) {
  const s = (T) => i.release?.assets.find((O) => O.name === T && Ab.has(O.url)), r = s("install.sh"), c = s("install.ps1"), f = `${i.name.toUpperCase().replace(/[^A-Z0-9]/g, "_")}_REPO`, h = i.url.replace(/^https:\/\/github\.com\//, ""), y = i.crates.filter((T) => T.bin), g = y.find((T) => T.name.toLowerCase() === i.name.toLowerCase()) ?? y[0], A = i.crates.find((T) => T.name === i.name && !T.bin) ?? i.crates.find((T) => !T.bin);
  return {
    cargo: g ? `cargo install --git ${i.url} ${g.name} --locked` : A ? `cargo add ${A.name} --git ${i.url}` : null,
    shell: r ? `curl -LsSf ${r.url} | ${f}=${h} sh` : null,
    powershell: c ? `powershell -ExecutionPolicy ByPass -c "Set-Item Env:${f} ${h}; irm ${c.url} | iex"` : null
  };
}
const Pn = (i, s) => i == null || i === "" ? s : i;
function Nb(i, s) {
  const r = new Map(i.map((m) => [m.name.toLowerCase(), m])), c = /* @__PURE__ */ new Map(), f = [], h = [], y = /* @__PURE__ */ new Set(), g = (m, R) => {
    const H = Rb(m);
    c.set(R?.slug ?? m.name, m.dependsOn);
    const D = R?.install, U = !!(m.release && !m.release.prerelease) ? "released" : R?.status && R.status !== "released" ? R.status : "public";
    return {
      slug: R?.slug ?? m.name,
      name: R?.name ?? m.name,
      repo: m.url,
      tagline: Pn(m.description, R?.tagline ?? ""),
      description: Pn(R?.description, m.description ?? ""),
      status: U,
      lang: Pn(m.language, R?.lang ?? Lg),
      license: Pn(m.license, R?.license ?? Lg),
      version: m.release ? m.release.tag.replace(/^v(?=\d)/i, "") : R?.version ?? null,
      dependsOn: [...R?.dependsOn ?? []],
      features: m.features.length ? m.features : R?.features ?? [],
      install: {
        cargo: Pn(D?.cargo, H.cargo),
        shell: Pn(D?.shell, H.shell),
        powershell: Pn(D?.powershell, H.powershell)
      },
      curated: !!R,
      github: m,
      release: m.release,
      stats: m.stats
    };
  };
  for (const m of $r.projects) {
    const R = r.get(m.slug.toLowerCase());
    R ? (y.add(R.name), f.push(g(R, m))) : m.status !== "released" && h.push({
      ...m,
      repo: null,
      curated: !0,
      github: null,
      dependsOn: [...m.dependsOn ?? []],
      release: null,
      stats: null
    });
  }
  const A = i.filter((m) => !y.has(m.name)).sort((m, R) => (R.pushedAt ?? "").localeCompare(m.pushedAt ?? ""));
  for (const m of A) f.push(g(m, null));
  const T = /* @__PURE__ */ new Map();
  for (const m of [...f, ...h]) T.set(m.slug.toLowerCase(), m.slug);
  const O = new Map(f.map((m) => [m.github?.name.toLowerCase() ?? m.slug.toLowerCase(), m.slug]));
  for (const m of f) {
    const H = [...(c.get(m.slug) ?? []).map((D) => O.get(D.toLowerCase())), ...m.dependsOn.map((D) => T.get(D.toLowerCase()))];
    m.dependsOn = [...new Set(H.filter((D) => !!D && D !== m.slug))];
  }
  for (const m of h)
    m.dependsOn = [...new Set(m.dependsOn.map((R) => T.get(R.toLowerCase())).filter((R) => !!R && R !== m.slug))];
  return { listed: f, lab: h, fetchedAt: s.fetchedAt, live: s.live };
}
Nb(zb, { fetchedAt: b0.fetchedAt, live: !1 });
const Bg = (i) => i === "/" ? "/" : `${i.replace(/\/+$/, "")}/`, kb = {
  K: [
    "###...###",
    "###..###.",
    "###.###..",
    "######...",
    "#####....",
    "######...",
    "###.###..",
    "###..###.",
    "###...###",
    "###...###"
  ],
  O: [
    ".#######.",
    "###...###",
    "###...###",
    "###...###",
    "###...###",
    "###...###",
    "###...###",
    "###...###",
    "###...###",
    ".#######."
  ],
  L: [
    "###......",
    "###......",
    "###......",
    "###......",
    "###......",
    "###......",
    "###......",
    "###......",
    "#########",
    "#########"
  ],
  T: [
    "#########",
    "#########",
    "...###...",
    "...###...",
    "...###...",
    "...###...",
    "...###...",
    "...###...",
    "...###...",
    "...###..."
  ]
};
function Mb(i) {
  const s = [];
  return kb[i].forEach((r, c) => [...r].forEach((f, h) => f === "#" && s.push([h, c]))), s;
}
function Ir() {
  return { async: !1, breaks: !1, extensions: null, gfm: !0, hooks: null, pedantic: !1, renderer: null, silent: !1, tokenizer: null, walkTokens: null };
}
var aa = Ir();
function S0(i) {
  aa = i;
}
var ea = { exec: () => null };
function $a(i) {
  let s = [];
  return (r) => {
    let c = Math.max(0, Math.min(3, r - 1)), f = s[c];
    return f || (f = i(c), s[c] = f), f;
  };
}
function oe(i, s = "") {
  let r = typeof i == "string" ? i : i.source, c = { replace: (f, h) => {
    let y = typeof h == "string" ? h : h.source;
    return y = y.replace(pt.caret, "$1"), r = r.replace(f, y), c;
  }, getRegex: () => new RegExp(r, s) };
  return c;
}
var Cb = ((i = "") => {
  try {
    return !!new RegExp("(?<=1)(?<!1)" + i);
  } catch {
    return !1;
  }
})(), pt = { codeRemoveIndent: /^(?: {0,3}\t| {1,4})/gm, outputLinkReplace: /\\([\[\]])/g, indentCodeCompensation: /^(\s+)(?:```)/, beginningSpace: /^\s+/, endingHash: /#$/, startingSpaceChar: /^ /, endingSpaceChar: / $/, endingSpaceTabChar: /[ \t]$/, nonSpaceChar: /[^ ]/, newLineCharGlobal: /\n/g, tabCharGlobal: /\t/g, leadingSpaceTab: /^[ \t]+/, multipleSpaceGlobal: /\s+/g, blankLine: /^[ \t]*$/, doubleBlankLine: /\n[ \t]*\n[ \t]*$/, blockquoteStart: /^ {0,3}>/, blockquoteSetextReplace: /\n {0,3}((?:=+|-+) *)(?=\n|$)/g, blockquoteSetextReplace2: /^ {0,3}>[ \t]?/gm, listReplaceNesting: /^ {1,4}(?=( {4})*[^ ])/g, listIsTask: /^\[[ xX]\] +\S/, listReplaceTask: /^\[[ xX]\] +/, listTaskCheckbox: /\[[ xX]\]/, anyLine: /\n.*\n/, hrefBrackets: /^<(.*)>$/, tableDelimiter: /[:|]/, tableAlignChars: /^\||\| *$/g, tableRowBlankLine: /\n[ \t]*$/, tableAlignRight: /^ *-+: *$/, tableAlignCenter: /^ *:-+: *$/, tableAlignLeft: /^ *:-+ *$/, startATag: /^<a /i, endATag: /^<\/a>/i, startPreScriptTag: /^<(pre|code|kbd|script)(\s|>)/i, endPreScriptTag: /^<\/(pre|code|kbd|script)(\s|>)/i, startAngleBracket: /^</, endAngleBracket: />$/, pedanticHrefTitle: /^([^'"]*[^\s])\s+(['"])(.*)\2/, unicodeAlphaNumeric: /[\p{L}\p{N}]/u, numericCharacterReference: /&#(?:(\d{1,7})|[Xx]([A-Fa-f0-9]{1,6}));/g, escapeTest: /[&<>"']/, escapeReplace: /[&<>"']/g, escapeTestNoEncode: /[<>"']|&(?!(#\d{1,7}|#[Xx][a-fA-F0-9]{1,6}|\w+);)/, escapeReplaceNoEncode: /[<>"']|&(?!(#\d{1,7}|#[Xx][a-fA-F0-9]{1,6}|\w+);)/g, caret: /(^|[^\[])\^/g, percentDecode: /%25/g, findPipe: /\|/g, splitPipe: / \|/, slashPipe: /\\\|/g, carriageReturn: /\r\n|\r/g, spaceLine: /^ +$/gm, notSpaceStart: /^\S*/, endingNewline: /\n$/, listItemRegex: (i) => new RegExp(`^( {0,3}${i})((?:[	 ][^\\n]*)?(?:\\n|$))`), nextBulletRegex: $a((i) => new RegExp(`^ {0,${i}}(?:[*+-]|\\d{1,9}[.)])((?:[ 	][^\\n]*)?(?:\\n|$))`)), hrRegex: $a((i) => new RegExp(`^ {0,${i}}((?:-[ 	]*){3,}|(?:_[ 	]*){3,}|(?:\\*[ 	]*){3,})(?:\\n+|$)`)), fencesBeginRegex: $a((i) => new RegExp(`^ {0,${i}}(?:\`\`\`|~~~)`)), headingBeginRegex: $a((i) => new RegExp(`^ {0,${i}}#`)), htmlBeginRegex: $a((i) => new RegExp(`^ {0,${i}}(?:</?(?:${ii})(?: +|$|/?>)|<(?:script|pre|style|textarea|!--))`, "i")), blockquoteBeginRegex: $a((i) => new RegExp(`^ {0,${i}}>`)) }, Db = /^(?:[ \t]*(?:\n|$))+/, Ub = /^((?: {4}| {0,3}\t)[^\n]+(?:\n(?:[ \t]*(?:\n|$))*)?)+/, Hb = /^ {0,3}(`{3,}(?=[^`\n]*(?:\n|$))|~{3,})([^\n]*)(?:\n|$)(?:|([\s\S]*?)(?:\n|$))(?: {0,3}\1[~`]* *(?=\n|$)|$)/, ui = /^ {0,3}((?:-[\t ]*){3,}|(?:_[ \t]*){3,}|(?:\*[ \t]*){3,})(?:\n+|$)/, qb = /^ {0,3}(#{1,6})(?=\s|$)(.*)(?:\n+|$)/, Wr = / {0,3}(?:[*+-]|\d{1,9}[.)])/, T0 = /^(?!bull |blockCode|fences|blockquote|heading|html|table)((?:.|\n(?!\s*?\n|bull |fences|blockquote|heading|hr|html|table))+?)\n {0,3}(=+|-+) *(?:\n+|$)/, E0 = oe(T0).replace(/bull/g, Wr).replace(/blockCode/g, /(?: {4}| {0,3}\t)/).replace(/fences/g, / {0,3}(?:`{3,}|~{3,})/).replace(/blockquote/g, / {0,3}>/).replace(/heading/g, / {0,3}#{1,6}(?:\s|$)/).replace(/hr/g, / {0,3}(?:(?:-[\t ]*){3,}|(?:_[ \t]*){3,}|(?:\*[ \t]*){3,})(?:\n+|$)/).replace(/html/g, / {0,3}<[^\n>]+>\n/).replace(/\|table/g, "").getRegex(), jb = oe(T0).replace(/bull/g, Wr).replace(/blockCode/g, /(?: {4}| {0,3}\t)/).replace(/fences/g, / {0,3}(?:`{3,}|~{3,})/).replace(/blockquote/g, / {0,3}>/).replace(/heading/g, / {0,3}#{1,6}(?:\s|$)/).replace(/hr/g, / {0,3}(?:(?:-[\t ]*){3,}|(?:_[ \t]*){3,}|(?:\*[ \t]*){3,})(?:\n+|$)/).replace(/html/g, / {0,3}<[^\n>]+>\n/).replace(/table/g, / {0,3}\|?(?:[:\- ]*\|)+[\:\- ]*\n/).getRegex(), Fr = /^([^\n]+(?:\n(?!hr|heading|lheading|blockquote|fences|list|html|table|[ \t]+\n)[^\n]+)*)/, Lb = /^[^\n]+/, Pr = /(?!\s*\])(?:\\[\s\S]|[^\[\]\\])+/, Bb = oe(/^ {0,3}\[(label)\]: *(?:\n[ \t]*)?([^<\s][^\s]*|<.*?>)(?:(?: +(?:\n[ \t]*)?| *\n[ \t]*)(title))? *(?:\n+|$)/).replace("label", Pr).replace("title", /(?:"(?:\\"?|[^"\\])*"|'[^'\n]*(?:\n[^'\n]+)*\n?'|\([^()]*\))/).getRegex(), Yb = oe(/^(bull)([ \t][^\n]*?)?(?:\n|$)/).replace(/bull/g, Wr).getRegex(), ii = "address|article|aside|base|basefont|blockquote|body|caption|center|col|colgroup|dd|details|dialog|dir|div|dl|dt|fieldset|figcaption|figure|footer|form|frame|frameset|h[1-6]|head|header|hr|html|iframe|legend|li|link|main|menu|menuitem|meta|nav|noframes|ol|optgroup|option|p|param|search|section|summary|table|tbody|td|tfoot|th|thead|title|tr|track|ul", ef = /<!--(?:-?>|[\s\S]*?(?:-->|$))/, Gb = oe("^ {0,3}(?:<(script|pre|style|textarea)[\\s>][\\s\\S]*?(?:</\\1>[^\\n]*\\n*|$)|comment[^\\n]*(\\n+|$)|<\\?[\\s\\S]*?(?:\\?>[^\\n]*\\n*|$)|<![A-Z][\\s\\S]*?(?:>[^\\n]*\\n*|$)|<!\\[CDATA\\[[\\s\\S]*?(?:\\]\\]>[^\\n]*\\n*|$)|</?(tag)(?: +|\\n|/?>)[\\s\\S]*?(?:(?:\\n[ 	]*)+\\n|$)|<(?!script|pre|style|textarea)([a-z][a-z0-9-]*)(?:attribute)*? */?>(?=[ \\t]*(?:\\n|$))[\\s\\S]*?(?:(?:\\n[ 	]*)+\\n|$)|</(?!script|pre|style|textarea)[a-z][a-z0-9-]*\\s*>(?=[ \\t]*(?:\\n|$))[\\s\\S]*?(?:(?:\\n[ 	]*)+\\n|$))", "i").replace("comment", ef).replace("tag", ii).replace("attribute", / +[a-zA-Z:_][\w.:-]*(?: *= *"[^"\n]*"| *= *'[^'\n]*'| *= *[^\s"'=<>`]+)?/).getRegex(), w0 = (i) => oe(Fr).replace("hr", ui).replace("heading", " {0,3}#{1,6}(?:\\s|$)").replace("|lheading", "").replace("|table", "").replace("blockquote", " {0,3}>").replace("fences", " {0,3}(?:`{3,}(?=[^`\\n]*(?:\\n|$))|~~~)[^\\n]*(?:\\n|$)").replace("list", i).replace("html", "</?(?:tag)(?: +|\\n|/?>)|<(?:script|pre|style|textarea|!--)").replace("tag", ii).getRegex(), Kb = w0(/ {0,3}(?:[*+-]|1[.)])[ \t]+[^ \t\n]/), Qb = w0(/ {0,3}(?:[*+-]|\d{1,9}[.)])(?:[ \t]|\n|$)/), Xb = oe(/^( {0,3}> ?(paragraph|[^\n]*)(?:\n|$))+/).replace("paragraph", Qb).getRegex(), tf = { blockquote: Xb, code: Ub, def: Bb, fences: Hb, heading: qb, hr: ui, html: Gb, lheading: E0, list: Yb, newline: Db, paragraph: Kb, table: ea, text: Lb }, Yg = oe("^ *([^\\n ].*)\\n {0,3}((?:\\| *)?:?-+:? *(?:\\| *:?-+:? *)*(?:\\| *)?)(?:\\n((?:(?! *\\n|hr|heading|blockquote|code|fences|list|html).*(?:\\n|$))*)\\n*|$)").replace("hr", ui).replace("heading", " {0,3}#{1,6}(?:\\s|$)").replace("blockquote", " {0,3}>").replace("code", "(?: {4}| {0,3}	)[^\\n]").replace("fences", " {0,3}(?:`{3,}(?=[^`\\n]*(?:\\n|$))|~~~)[^\\n]*(?:\\n|$)").replace("list", " {0,3}(?:[*+-]|1[.)])[ \\t]").replace("html", "</?(?:tag)(?: +|\\n|/?>)|<(?:script|pre|style|textarea|!--)").replace("tag", ii).getRegex(), Zb = { ...tf, lheading: jb, table: Yg, paragraph: oe(Fr).replace("hr", ui).replace("heading", " {0,3}#{1,6}(?:\\s|$)").replace("|lheading", "").replace("table", Yg).replace("blockquote", " {0,3}>").replace("fences", " {0,3}(?:`{3,}(?=[^`\\n]*(?:\\n|$))|~~~)[^\\n]*(?:\\n|$)").replace("list", " {0,3}(?:[*+-]|1[.)])[ \\t]+[^ \\t\\n]").replace("html", "</?(?:tag)(?: +|\\n|/?>)|<(?:script|pre|style|textarea|!--)").replace("tag", ii).getRegex() }, Vb = { ...tf, html: oe(`^ *(?:comment *(?:\\n|\\s*$)|<(tag)[\\s\\S]+?</\\1> *(?:\\n{2,}|\\s*$)|<tag(?:"[^"]*"|'[^']*'|\\s[^'"/>\\s]*)*?/?> *(?:\\n{2,}|\\s*$))`).replace("comment", ef).replace(/tag/g, "(?!(?:a|em|strong|small|s|cite|q|dfn|abbr|data|time|code|var|samp|kbd|sub|sup|i|b|u|mark|ruby|rt|rp|bdi|bdo|span|br|wbr|ins|del|img)\\b)\\w+(?!:|[^\\w\\s@]*@)\\b").getRegex(), def: /^ *\[([^\]]+)\]: *<?([^\s>]+)>?(?: +(["(][^\n]+[")]))? *(?:\n+|$)/, heading: /^(#{1,6})(.*)(?:\n+|$)/, fences: ea, lheading: /^(.+?)\n {0,3}(=+|-+) *(?:\n+|$)/, paragraph: oe(Fr).replace("hr", ui).replace("heading", ` *#{1,6} *[^
]`).replace("lheading", E0).replace("|table", "").replace("blockquote", " {0,3}>").replace("|fences", "").replace("|list", "").replace("|html", "").replace("|tag", "").getRegex() }, Jb = /^\\([!"#$%&'()*+,\-./:;<=>?@\[\]\\^_`{|}~])/, $b = /^(`+)([^`]|[^`][\s\S]*?[^`])\1(?!`)/, O0 = /^( {2,}|\\)\n(?!\s*$)[ \t]*/, Ib = /^(`+|[^`])(?:(?= {2,}\n)|[\s\S]*?(?:(?=[\\<!\[`*_]|\b_|$)|[^ ](?= {2,}\n)))/, Jl = /[\p{P}\p{S}]/u, Fa = /[\s\p{P}\p{S}]/u, si = /[^\s\p{P}\p{S}]/u, Wb = oe(/^((?![*_])punctSpace)/, "u").replace(/punctSpace/g, Fa).getRegex(), Fb = /[\p{Pi}\p{Ps}"']/u, _0 = /(?!~)[\p{P}\p{S}]/u, Pb = /(?!~)[\s\p{P}\p{S}]/u, e1 = /(?:[^\s\p{P}\p{S}]|~)/u, t1 = oe(/link|precode-code|html/, "g").replace("link", /\[(?:[^\[\]`]|(?<a>`+)[^`]+\k<a>(?!`))*?\]\((?:\\[\s\S]|[^\\\(\)]|\((?:\\[\s\S]|[^\\\(\)])*\))*\)/).replace("precode-", Cb ? "(?<!`)()" : "(^^|[^`])").replace("code", /(?<b>`+)[^`]+\k<b>(?!`)/).replace("html", /<(?! )[^<>]*?>/).getRegex(), x0 = /^(?:\*+(?:((?!\*)punct)|([^\s*]))?)|^_+(?:((?!_)punct)|([^\s_]))?/, l1 = oe(x0, "u").replace(/punct/g, Jl).getRegex(), n1 = oe(x0, "u").replace(/punct/g, _0).getRegex(), a1 = /^(?:\*+(?:((?!\*)(?!openQuote)punct)|([^\s*]))?)|^_+(?:((?!_)(?!openQuote)punct)|([^\s_]))?/, u1 = oe(a1, "u").replace(/openQuote/g, Fb).replace(/punct/g, Jl).getRegex(), A0 = "^[^_*]*?__[^_*]*?\\*[^_*]*?(?=__)|[^*]+(?=[^*])|(?!\\*)punct(\\*+)(?=[\\s]|$)|notPunctSpace(\\*+)(?!\\*)(?=punctSpace|$)|(?!\\*)punctSpace(\\*+)(?=notPunctSpace)|[\\s](\\*+)(?!\\*)(?=punct)|(?!\\*)punct(\\*+)(?!\\*)(?=punct)|notPunctSpace(\\*+)(?=notPunctSpace)", i1 = oe(A0, "gu").replace(/notPunctSpace/g, si).replace(/punctSpace/g, Fa).replace(/punct/g, Jl).getRegex(), s1 = oe(A0, "gu").replace(/notPunctSpace/g, e1).replace(/punctSpace/g, Pb).replace(/punct/g, _0).getRegex(), o1 = "^[^_*]*?__[^_*]*?\\*[^_*]*?(?=__)|[^*]+(?=[^*])|(?!\\*)punct(\\*+)(?=[\\s]|$)|notPunctSpace(\\*+)(?!\\*)(?=punctSpace|$)|(?!\\*)[\\s](\\*+)(?=notPunctSpace)|[\\s](\\*+)(?!\\*)(?=punct)|(?!\\*)punct(\\*+)(?!\\*)(?=punct)|(?:(?!\\*)punct|notPunctSpace)(\\*+)(?!\\*)(?=notPunctSpace)", c1 = oe(o1, "gu").replace(/notPunctSpace/g, si).replace(/punctSpace/g, Fa).replace(/punct/g, Jl).getRegex(), r1 = oe("^[^_*]*?\\*\\*[^_*]*?_[^_*]*?(?=\\*\\*)|[^_]+(?=[^_])|(?!_)punct(_+)(?=[\\s]|$)|notPunctSpace(_+)(?!_)(?=punctSpace|$)|(?!_)punctSpace(_+)(?=notPunctSpace)|[\\s](_+)(?!_)(?=punct)|(?!_)punct(_+)(?!_)(?=punct)", "gu").replace(/notPunctSpace/g, si).replace(/punctSpace/g, Fa).replace(/punct/g, Jl).getRegex(), f1 = "^[^_*]*?\\*\\*[^_*]*?_[^_*]*?(?=\\*\\*)|[^_]+(?=[^_])|(?!_)punct(_+)(?=[\\s]|$)|notPunctSpace(_+)(?!_)(?=punctSpace|$)|(?!_)[\\s](_+)(?=notPunctSpace)|[\\s](_+)(?!_)(?=punct)|(?!_)punct(_+)(?!_)(?=punct)|(?:(?!_)punct|notPunctSpace)(_+)(?!_)(?=notPunctSpace)", d1 = oe(f1, "gu").replace(/notPunctSpace/g, si).replace(/punctSpace/g, Fa).replace(/punct/g, Jl).getRegex(), h1 = oe(/^~~?(?:((?!~)punct)|[^\s~])/, "u").replace(/punct/g, Jl).getRegex(), m1 = "^[^~]+(?=[^~])|(?!~)punct(~~?)(?=[\\s]|$)|notPunctSpace(~~?)(?!~)(?=punctSpace|$)|(?!~)punctSpace(~~?)(?=notPunctSpace)|[\\s](~~?)(?!~)(?=punct)|(?!~)punct(~~?)(?!~)(?=punct)|notPunctSpace(~~?)(?=notPunctSpace)", g1 = oe(m1, "gu").replace(/notPunctSpace/g, si).replace(/punctSpace/g, Fa).replace(/punct/g, Jl).getRegex(), p1 = oe(/\\(punct)/, "gu").replace(/punct/g, Jl).getRegex(), y1 = oe(/^<(scheme:[^\s\x00-\x1f<>]*|email)>/).replace("scheme", /[a-zA-Z][a-zA-Z0-9+.-]{1,31}/).replace("email", /[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+(@)[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+(?![-_])/).getRegex(), v1 = oe(ef).replace("(?:-->|$)", "-->").getRegex(), b1 = oe("^comment|^</[a-zA-Z][a-zA-Z0-9-]*\\s*>|^<[a-zA-Z][a-zA-Z0-9-]*(?:attribute)*?\\s*/?>|^<\\?[\\s\\S]*?\\?>|^<![a-zA-Z]+\\s[\\s\\S]*?>|^<!\\[CDATA\\[[\\s\\S]*?\\]\\]>").replace("comment", v1).replace("attribute", /\s+[a-zA-Z:_][\w.:-]*(?:\s*=\s*"[^"]*"|\s*=\s*'[^']*'|\s*=\s*[^\s"'=<>`]+)?/).getRegex(), z0 = /\[(?:\\[\s\S]|[^\[\]\\])*\]/, Gs = oe(/(?:\[(?:brackets|\\[\s\S]|[^\[\]\\])*\]|\\[\s\S]|`+(?!`)[^`]*?`+(?!`)|``+(?=\])|[^\[\]\\`])*?/).replace("brackets", z0).getRegex(), S1 = oe(/^!?\[(label)\]\(\s*(href)(?:(?:[ \t]+(?:\n[ \t]*)?|\n[ \t]*)(title))?\s*\)/).replace("label", Gs).replace("href", /<(?:\\.|[^\n<>\\])+>|[^ \t\n\x00-\x1f]+|(?=\))/).replace("title", /"(?:\\"?|[^"\\])*"|'(?:\\'?|[^'\\])*'|\((?:\\\)?|[^)\\])*\)/).getRegex(), T1 = oe(/^!?\[(label)\]\[(ref)\]/).replace("label", Gs).replace("ref", Pr).getRegex(), E1 = oe(/^!?\[(ref)\](?:\[\])?/).replace("ref", Pr).getRegex(), Gg = /(?!\s*\])(?:\\[\s\S]|[^\[\]\\]){1,999}/, w1 = oe(/(?:[^\[\]\\`]*(?:\[(?:brackets|\\[\s\S]|[^\[\]\\])*\]|\\[\s\S]|`+(?!`)[^`]*?`+(?!`)|``+(?=\]))){0,999}?[^\[\]\\`]*?/).replace("brackets", z0).getRegex(), O1 = oe("reflink|nolink(?!\\()", "g").replace("reflink", oe(/^!?\[(label)\]\[(ref)\]/).replace("label", w1).replace("ref", Gg).getRegex()).replace("nolink", oe(/^!?\[(ref)\](?:\[\])?/).replace("ref", Gg).getRegex()).getRegex(), Kg = /[hH][tT][tT][pP][sS]?|[fF][tT][pP]/, _1 = /[A-Za-z0-9._+-]+@[a-zA-Z0-9-_]+(?:\.[a-zA-Z0-9-_]*[a-zA-Z0-9])+(?![\w-])/, x1 = oe(/(?:mailto:email|xmpp:email(?:\/[A-Za-z0-9@.]+)?)/).replace(/email/g, _1).getRegex(), lf = { _backpedal: ea, anyPunctuation: p1, autolink: y1, blockSkip: t1, br: O0, code: $b, del: ea, delLDelim: ea, delRDelim: ea, emStrongLDelim: l1, emStrongRDelimAst: i1, emStrongRDelimUnd: r1, escape: Jb, link: S1, nolink: E1, punctuation: Wb, reflink: T1, reflinkSearch: O1, tag: b1, text: Ib, url: ea }, A1 = { ...lf, emStrongLDelim: u1, emStrongRDelimAst: c1, emStrongRDelimUnd: d1, link: oe(/^!?\[(label)\]\((.*?)\)/).replace("label", Gs).getRegex(), reflink: oe(/^!?\[(label)\]\s*\[([^\]]*)\]/).replace("label", Gs).getRegex() }, Lr = { ...lf, emStrongRDelimAst: s1, emStrongLDelim: n1, delLDelim: h1, delRDelim: g1, url: oe(/^emailProtocol|^((?:protocol):\/\/|www\.)(?:[a-zA-Z0-9\-]+\.?)+[^\s<]*|^email/).replace("emailProtocol", x1).replace("protocol", Kg).replace("email", /[A-Za-z0-9._+-]+(@)[a-zA-Z0-9-_]+(?:\.[a-zA-Z0-9-_]*[a-zA-Z0-9])+(?![\w-])/).getRegex(), _backpedal: /(?:[^?!.,:;*_'"~()&]+|\([^)]*\)|&(?![a-zA-Z0-9]+;$)|[?!.,:;*_'"~)]+(?!$))+/, del: /^(~~?)(?=[^\s~])((?:\\[\s\S]|[^\\])*?(?:\\[\s\S]|[^\s~\\]))\1(?=[^~]|$)/, text: oe(/^(?:[^a-zA-Z0-9](?=emailProtocol)|(`+|~+|[^`~])(?:(?=[`~])|(?= {2,}\n)|(?=[a-zA-Z0-9.!#$%&'*+\/=?_`{\|}~-]+@)|[\s\S]*?(?:(?=[\\<!\[`*~_]|\b_|protocol:\/\/|www\.|$)|[^ ](?= {2,}\n)|[^a-zA-Z0-9](?=emailProtocol)|[^a-zA-Z0-9.!#$%&'*+\/=?_`{\|}~-](?=[a-zA-Z0-9.!#$%&'*+\/=?_`{\|}~-]+@))))/).replace("protocol", Kg).replace(/emailProtocol/g, /(?:mailto|xmpp):/).getRegex() }, z1 = { ...Lr, br: oe(O0).replace("{2,}", "*").getRegex(), text: oe(Lr.text).replace("\\b_", "\\b_| {2,}\\n").replace(/\{2,\}/g, "*").getRegex() }, Us = { normal: tf, gfm: Zb, pedantic: Vb }, $u = { normal: lf, gfm: Lr, breaks: z1, pedantic: A1 }, R1 = { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }, Qg = (i) => R1[i];
function Kt(i, s) {
  if (s) {
    if (pt.escapeTest.test(i)) return i.replace(pt.escapeReplace, Qg);
  } else if (pt.escapeTestNoEncode.test(i)) return i.replace(pt.escapeReplaceNoEncode, Qg);
  return i;
}
function N1(i) {
  return i.replace(pt.numericCharacterReference, (s, r, c) => {
    let f = r === void 0 ? Number.parseInt(c, 16) : Number.parseInt(r, 10);
    return f === 0 || f > 1114111 || f >= 55296 && f <= 57343 ? "�" : String.fromCodePoint(f);
  });
}
function Xg(i) {
  try {
    i = encodeURI(i).replace(pt.percentDecode, "%");
  } catch {
    return null;
  }
  return i;
}
function Zg(i, s) {
  let r = i.replace(pt.findPipe, (h, y, g) => {
    let A = !1, T = y;
    for (; --T >= 0 && g[T] === "\\"; ) A = !A;
    return A ? "|" : " |";
  }), c = r.split(pt.splitPipe), f = 0;
  if (c[0].trim() || c.shift(), c.length > 0 && !c.at(-1)?.trim() && c.pop(), s) if (c.length > s) c.splice(s);
  else for (; c.length < s; ) c.push("");
  for (; f < c.length; f++) c[f] = c[f].trim().replace(pt.slashPipe, "|");
  return c;
}
function On(i, s, r) {
  let c = i.length;
  if (c === 0) return "";
  let f = 0;
  for (; f < c && i.charAt(c - f - 1) === s; )
    f++;
  return i.slice(0, c - f);
}
function Vg(i) {
  let s = i.split(`
`), r = s.length - 1;
  for (; r >= 0 && pt.blankLine.test(s[r]); ) r--;
  return s.length - r <= 2 ? i : s.slice(0, r + 1).join(`
`);
}
function Ks(i) {
  return i.trim().toLowerCase().toUpperCase().toLowerCase();
}
function k1(i, s) {
  if (i.indexOf(s[1]) === -1) return -1;
  let r = 0;
  for (let c = 0; c < i.length; c++) if (i[c] === "\\") c++;
  else if (i[c] === s[0]) r++;
  else if (i[c] === s[1] && (r--, r < 0)) return c;
  return r > 0 ? -2 : -1;
}
function Jg(i, s = 0) {
  let r = s, c = "";
  for (let f of i) if (f === "	") {
    let h = 4 - r % 4;
    c += " ".repeat(h), r += h;
  } else c += f, r++;
  return c;
}
function $g(i, s, r, c, f) {
  let h = s.href, y = s.title || null, g = i[1].replace(f.other.outputLinkReplace, "$1"), A = i[0].charAt(0) === "!";
  c.state.inLink = !0;
  let T = c.state.linkEmitted, O = c.state.inRawBlock;
  c.state.linkEmitted = !1;
  let m = c.inlineTokens(g), R = c.state.linkEmitted;
  if (c.state.linkEmitted = T, c.state.inLink = !1, !A) {
    if (R) {
      c.state.inRawBlock = O;
      return;
    }
    c.state.linkEmitted = !0;
  }
  return { type: A ? "image" : "link", raw: r, href: h, title: y, text: g, tokens: m };
}
function M1(i, s, r) {
  let c = i.match(r.other.indentCodeCompensation);
  if (c === null) return s;
  let f = c[1];
  return s.split(`
`).map((h) => {
    let y = h.match(r.other.beginningSpace);
    if (y === null) return h;
    let [g] = y;
    return h.slice(Math.min(g.length, f.length));
  }).join(`
`);
}
function Ig(i, s, r, c) {
  if (!s.includes("<")) return !1;
  for (let f = 0; f < s.length; f++) {
    if (s[f] === "\\") {
      f++;
      continue;
    }
    if (s[f] === "`") {
      let g = c.inline.code.exec(s.slice(f));
      if (g) {
        f += g[0].length - 1;
        continue;
      }
    }
    if (s[f] !== "<") continue;
    let h = i.slice(r + f), y = c.inline.tag.exec(h) || c.inline.autolink.exec(h);
    if (y) {
      if (y[0].length > s.length - f) return !0;
      f += y[0].length - 1;
    }
  }
  return !1;
}
var Qs = class {
  options;
  rules;
  lexer;
  constructor(i) {
    this.options = i || aa;
  }
  space(i) {
    let s = this.rules.block.newline.exec(i);
    if (s && s[0].length > 0) return { type: "space", raw: s[0] };
  }
  code(i) {
    let s = this.rules.block.code.exec(i);
    if (s) {
      let r = this.options.pedantic ? s[0] : Vg(s[0]), c = r.replace(this.rules.other.codeRemoveIndent, "");
      return { type: "code", raw: r, codeBlockStyle: "indented", text: c };
    }
  }
  fences(i) {
    let s = this.rules.block.fences.exec(i);
    if (s) {
      let r = s[0], c = M1(r, s[3] || "", this.rules);
      return { type: "code", raw: r, lang: s[2] ? s[2].trim().replace(this.rules.inline.anyPunctuation, "$1") : s[2], text: c };
    }
  }
  heading(i) {
    let s = this.rules.block.heading.exec(i);
    if (s) {
      let r = s[2].trim();
      if (this.rules.other.endingHash.test(r)) {
        let c = On(r, "#");
        (this.options.pedantic || !c || this.rules.other.endingSpaceTabChar.test(c)) && (r = c.trim());
      }
      return { type: "heading", raw: On(s[0], `
`), depth: s[1].length, text: r, tokens: this.lexer.inline(r) };
    }
  }
  hr(i) {
    let s = this.rules.block.hr.exec(i);
    if (s) return { type: "hr", raw: On(s[0], `
`) };
  }
  blockquote(i) {
    let s = this.rules.block.blockquote.exec(i);
    if (s) {
      let r = On(s[0], `
`).split(`
`), c = "", f = "", h = [];
      for (; r.length > 0; ) {
        let y = !1, g = [], A;
        for (A = 0; A < r.length; A++) if (this.rules.other.blockquoteStart.test(r[A])) g.push(r[A]), y = !0;
        else if (!y) g.push(r[A]);
        else break;
        r = r.slice(A);
        let T = g.join(`
`), O = T.replace(this.rules.other.blockquoteSetextReplace, `
    $1`).replace(this.rules.other.blockquoteSetextReplace2, "");
        c = c ? `${c}
${T}` : T, f = f ? `${f}
${O}` : O;
        let m = this.lexer.state.top;
        if (this.lexer.state.top = !0, this.lexer.blockTokens(O, h, !0), this.lexer.state.top = m, r.length === 0) break;
        let R = h.at(-1);
        if (R?.type === "code") break;
        if (R?.type === "blockquote") {
          let H = R, D = r.join(`
`), Z = H.raw + `
` + D.replace(this.rules.other.blockquoteSetextReplace2, ""), U = this.blockquote(Z);
          h[h.length - 1] = U;
          let L = Z.substring(U.raw.length).replace(/^\n/, ""), $ = L ? L.split(`
`).length : 0, q = $ ? r.slice(0, -$) : r;
          q.length > 0 && (c = `${c}
${q.join(`
`)}`), f = f.substring(0, f.length - H.text.length) + U.text;
          break;
        } else if (R?.type === "list") {
          let H = R, D = H.raw + `
` + r.join(`
`), Z = this.list(D);
          h[h.length - 1] = Z, c = c.substring(0, c.length - R.raw.length) + Z.raw, f = f.substring(0, f.length - H.raw.length) + Z.raw, r = D.substring(h.at(-1).raw.length).split(`
`);
          continue;
        }
      }
      return { type: "blockquote", raw: c, tokens: h, text: f };
    }
  }
  list(i) {
    let s = this.rules.block.list.exec(i);
    if (s) {
      let r = s[1].trim(), c = r.length > 1, f = { type: "list", raw: "", ordered: c, start: c ? +r.slice(0, -1) : "", loose: !1, items: [] };
      r = c ? `\\d{1,9}\\${r.slice(-1)}` : `\\${r}`, this.options.pedantic && (r = c ? r : "[*+-]");
      let h = this.rules.other.listItemRegex(r), y = !1;
      for (; i; ) {
        let A = !1, T = "", O = "";
        if (!(s = h.exec(i)) || this.rules.block.hr.test(i)) break;
        T = s[0], i = i.substring(T.length);
        let m = s[2].split(`
`, 1)[0], R = s[1].length, H = this.options.pedantic ? Jg(m, R) : m.replace(this.rules.other.leadingSpaceTab, (L) => Jg(L, R)), D = i.split(`
`, 1)[0], Z = !H.trim(), U = 0;
        if (this.options.pedantic ? (U = 2, O = H.trimStart()) : Z ? U = R + 1 : (U = H.search(this.rules.other.nonSpaceChar), U = U > 4 ? 1 : U, O = H.slice(U), U += R), Z && this.rules.other.blankLine.test(D) && (T += D + `
`, i = i.substring(D.length + 1), A = !0), !A) {
          let L = this.rules.other.nextBulletRegex(U), $ = this.rules.other.hrRegex(U), q = this.rules.other.fencesBeginRegex(U), ae = this.rules.other.headingBeginRegex(U), le = this.rules.other.htmlBeginRegex(U), he = this.rules.other.blockquoteBeginRegex(U);
          for (; i; ) {
            let P = i.split(`
`, 1)[0], ue;
            if (D = P, this.options.pedantic ? (D = D.replace(this.rules.other.listReplaceNesting, "  "), ue = D) : ue = D.replace(this.rules.other.leadingSpaceTab, (Ye) => Ye.replace(this.rules.other.tabCharGlobal, "    ")), q.test(D) || ae.test(D) || le.test(D) || he.test(D) || L.test(D) || $.test(D)) break;
            if (ue.search(this.rules.other.nonSpaceChar) >= U || !D.trim()) O += `
` + ue.slice(U);
            else {
              if (Z || H.replace(this.rules.other.tabCharGlobal, "    ").search(this.rules.other.nonSpaceChar) >= 4 || q.test(H) || ae.test(H) || $.test(H)) break;
              O += `
` + D;
            }
            Z = !D.trim(), T += P + `
`, i = i.substring(P.length + 1), H = ue.slice(U);
          }
        }
        f.loose || (y ? f.loose = !0 : this.rules.other.doubleBlankLine.test(T) && (y = !0)), f.items.push({ type: "list_item", raw: T, task: !!this.options.gfm && this.rules.other.listIsTask.test(O), loose: !1, text: O, tokens: [] }), f.raw += T;
      }
      let g = f.items.at(-1);
      if (g) g.raw = g.raw.trimEnd(), g.text = g.text.trimEnd();
      else return;
      f.raw = f.raw.trimEnd();
      for (let A of f.items) if (this.lexer.state.top = !1, A.tokens = this.lexer.blockTokens(A.text, []), !f.loose) {
        let T = A.tokens.filter((m) => m.type === "space"), O = T.length > 0 && T.some((m) => this.rules.other.anyLine.test(m.raw));
        f.loose = O;
      }
      for (let A of f.items) {
        let T = A.tokens[0];
        if (A.task && (T?.type === "text" || T?.type === "paragraph")) {
          A.text = A.text.replace(this.rules.other.listReplaceTask, ""), T.raw = T.raw.replace(this.rules.other.listReplaceTask, ""), T.text = T.text.replace(this.rules.other.listReplaceTask, "");
          for (let m = this.lexer.inlineQueue.length - 1; m >= 0; m--) if (this.rules.other.listIsTask.test(this.lexer.inlineQueue[m].src)) {
            this.lexer.inlineQueue[m].src = this.lexer.inlineQueue[m].src.replace(this.rules.other.listReplaceTask, "");
            break;
          }
          let O = this.rules.other.listTaskCheckbox.exec(A.raw);
          if (O) {
            let m = { type: "checkbox", raw: O[0] + " ", checked: O[0] !== "[ ]" };
            A.checked = m.checked, f.loose ? A.tokens[0] && ["paragraph", "text"].includes(A.tokens[0].type) && "tokens" in A.tokens[0] && A.tokens[0].tokens ? (A.tokens[0].raw = m.raw + A.tokens[0].raw, A.tokens[0].text = m.raw + A.tokens[0].text, A.tokens[0].tokens.unshift(m)) : A.tokens.unshift({ type: "paragraph", raw: m.raw, text: m.raw, tokens: [m] }) : A.tokens.unshift(m);
          }
        } else A.task && (A.task = !1);
      }
      if (f.loose) for (let A of f.items) {
        A.loose = !0;
        for (let T of A.tokens) T.type === "text" && (T.type = "paragraph");
      }
      return f;
    }
  }
  html(i) {
    let s = this.rules.block.html.exec(i);
    if (s) {
      let r = Vg(s[0]);
      return { type: "html", block: !0, raw: r, pre: s[1] === "pre" || s[1] === "script" || s[1] === "style", text: r };
    }
  }
  def(i) {
    let s = this.rules.block.def.exec(i);
    if (s) {
      let r = Ks(s[1]).replace(this.rules.other.multipleSpaceGlobal, " "), c = s[2] ? s[2].replace(this.rules.other.hrefBrackets, "$1").replace(this.rules.inline.anyPunctuation, "$1") : "", f = s[3] ? s[3].substring(1, s[3].length - 1).replace(this.rules.inline.anyPunctuation, "$1") : s[3];
      return { type: "def", tag: r, raw: On(s[0], `
`), href: c, title: f };
    }
  }
  table(i) {
    let s = this.rules.block.table.exec(i);
    if (!s || !this.rules.other.tableDelimiter.test(s[2])) return;
    let r = Zg(s[1]), c = s[2].replace(this.rules.other.tableAlignChars, "").split("|"), f = s[3]?.trim() ? s[3].replace(this.rules.other.tableRowBlankLine, "").split(`
`) : [], h = { type: "table", raw: On(s[0], `
`), header: [], align: [], rows: [] };
    if (r.length === c.length) {
      for (let y of c) this.rules.other.tableAlignRight.test(y) ? h.align.push("right") : this.rules.other.tableAlignCenter.test(y) ? h.align.push("center") : this.rules.other.tableAlignLeft.test(y) ? h.align.push("left") : h.align.push(null);
      for (let y = 0; y < r.length; y++) h.header.push({ text: r[y], tokens: this.lexer.inline(r[y]), header: !0, align: h.align[y] });
      for (let y of f) h.rows.push(Zg(y, h.header.length).map((g, A) => ({ text: g, tokens: this.lexer.inline(g), header: !1, align: h.align[A] })));
      return h;
    }
  }
  lheading(i) {
    let s = this.rules.block.lheading.exec(i);
    if (s) {
      let r = s[1].trim();
      return { type: "heading", raw: On(s[0], `
`), depth: s[2].charAt(0) === "=" ? 1 : 2, text: r, tokens: this.lexer.inline(r) };
    }
  }
  paragraph(i) {
    let s = this.rules.block.paragraph.exec(i);
    if (s) {
      let r = s[1].charAt(s[1].length - 1) === `
` ? s[1].slice(0, -1) : s[1];
      return { type: "paragraph", raw: s[0], text: r, tokens: this.lexer.inline(r) };
    }
  }
  text(i) {
    let s = this.rules.block.text.exec(i);
    if (s) return { type: "text", raw: s[0], text: s[0], tokens: this.lexer.inline(s[0]) };
  }
  escape(i) {
    let s = this.rules.inline.escape.exec(i);
    if (s) return { type: "escape", raw: s[0], text: s[1] };
  }
  tag(i) {
    let s = this.rules.inline.tag.exec(i);
    if (s) return !this.lexer.state.inLink && this.rules.other.startATag.test(s[0]) ? this.lexer.state.inLink = !0 : this.lexer.state.inLink && this.rules.other.endATag.test(s[0]) && (this.lexer.state.inLink = !1), !this.lexer.state.inRawBlock && this.rules.other.startPreScriptTag.test(s[0]) ? this.lexer.state.inRawBlock = !0 : this.lexer.state.inRawBlock && this.rules.other.endPreScriptTag.test(s[0]) && (this.lexer.state.inRawBlock = !1), { type: "html", raw: s[0], inLink: this.lexer.state.inLink, inRawBlock: this.lexer.state.inRawBlock, block: !1, text: s[0] };
  }
  link(i) {
    let s = this.rules.inline.link.exec(i);
    if (s) {
      let r = s[0].charAt(0) === "!" ? 2 : 1;
      if (!this.options.pedantic && Ig(i, s[1], r, this.rules)) return;
      let c = s[2].trim();
      if (!this.options.pedantic && this.rules.other.startAngleBracket.test(c)) {
        if (!this.rules.other.endAngleBracket.test(c)) return;
        let y = On(c.slice(0, -1), "\\");
        if ((c.length - y.length) % 2 === 0) return;
      } else {
        let y = k1(s[2], "()");
        if (y === -2) return;
        if (y > -1) {
          let g = (s[0].indexOf("!") === 0 ? 5 : 4) + s[1].length + y;
          s[2] = s[2].substring(0, y), s[0] = s[0].substring(0, g).trim(), s[3] = "";
        }
      }
      let f = s[2], h = "";
      if (this.options.pedantic) {
        let y = this.rules.other.pedanticHrefTitle.exec(f);
        y && (f = y[1], h = y[3]);
      } else h = s[3] ? s[3].slice(1, -1) : "";
      return f = f.trim(), this.rules.other.startAngleBracket.test(f) && (this.options.pedantic && !this.rules.other.endAngleBracket.test(c) ? f = f.slice(1) : f = f.slice(1, -1)), $g(s, { href: f && f.replace(this.rules.inline.anyPunctuation, "$1"), title: h && h.replace(this.rules.inline.anyPunctuation, "$1") }, s[0], this.lexer, this.rules);
    }
  }
  reflink(i, s) {
    let r;
    if ((r = this.rules.inline.reflink.exec(i)) || (r = this.rules.inline.nolink.exec(i))) {
      let c = r[0].charAt(0) === "!" ? 2 : 1;
      if (!this.options.pedantic && Ig(i, r[1], c, this.rules)) return;
      let f = (r[2] || r[1]).replace(this.rules.other.multipleSpaceGlobal, " "), h = s[Ks(f)];
      if (!h) {
        let y = r[0].charAt(0);
        return { type: "text", raw: y, text: y };
      }
      return $g(r, h, r[0], this.lexer, this.rules);
    }
  }
  emStrong(i, s, r = "") {
    let c = this.rules.inline.emStrongLDelim.exec(i);
    if (!(!c || !c[1] && !c[2] && !c[3] && !c[4] || c[4] && r.match(this.rules.other.unicodeAlphaNumeric)) && (!(c[1] || c[3]) || !r || this.rules.inline.punctuation.exec(r))) {
      let f = [...c[0]].length - 1, h, y, g = f, A = 0, T = c[0][0], O = r === T, m = T === "*" ? this.rules.inline.emStrongRDelimAst : this.rules.inline.emStrongRDelimUnd;
      for (m.lastIndex = 0, s = s.slice(-1 * i.length + f); (c = m.exec(s)) !== null; ) {
        if (h = c[1] || c[2] || c[3] || c[4] || c[5] || c[6], !h) continue;
        if (y = [...h].length, c[3] || c[4]) {
          g += y;
          continue;
        } else if (c[5] || c[6]) {
          if (f % 3 && !((f + y) % 3)) {
            A += y;
            continue;
          }
          if (O) break;
        }
        if (g -= y, g > 0) continue;
        y = Math.min(y, y + g + A);
        let R = [...c[0]][0].length, H = i.slice(0, f + c.index + R + y);
        if (Math.min(f, y) % 2) {
          let Z = H.slice(1, -1);
          return { type: "em", raw: H, text: Z, tokens: this.lexer.inlineTokens(Z) };
        }
        let D = H.slice(2, -2);
        return { type: "strong", raw: H, text: D, tokens: this.lexer.inlineTokens(D) };
      }
    }
  }
  codespan(i) {
    let s = this.rules.inline.code.exec(i);
    if (s) {
      let r = s[2].replace(this.rules.other.newLineCharGlobal, " "), c = this.rules.other.nonSpaceChar.test(r), f = this.rules.other.startingSpaceChar.test(r) && this.rules.other.endingSpaceChar.test(r);
      return c && f && (r = r.substring(1, r.length - 1)), { type: "codespan", raw: s[0], text: r };
    }
  }
  br(i) {
    let s = this.rules.inline.br.exec(i);
    if (s) return { type: "br", raw: s[0] };
  }
  del(i, s, r = "") {
    let c = this.rules.inline.delLDelim.exec(i);
    if (c && (!c[1] || !r || this.rules.inline.punctuation.exec(r))) {
      let f = [...c[0]].length - 1, h, y, g = f, A = this.rules.inline.delRDelim;
      for (A.lastIndex = 0, s = s.slice(-1 * i.length + f); (c = A.exec(s)) !== null; ) {
        if (h = c[1] || c[2] || c[3] || c[4] || c[5] || c[6], !h || (y = [...h].length, y !== f)) continue;
        if (c[3] || c[4]) {
          g += y;
          continue;
        }
        if (g -= y, g > 0) continue;
        y = Math.min(y, y + g);
        let T = [...c[0]][0].length, O = i.slice(0, f + c.index + T + y), m = O.slice(f, -f);
        return { type: "del", raw: O, text: m, tokens: this.lexer.inlineTokens(m) };
      }
    }
  }
  autolink(i) {
    let s = this.rules.inline.autolink.exec(i);
    if (s) {
      let r, c;
      return s[2] === "@" ? (r = s[1], c = "mailto:" + r) : (r = s[1], c = r), { type: "link", raw: s[0], text: r, href: c, autolink: !0, tokens: [{ type: "text", raw: r, text: r }] };
    }
  }
  url(i) {
    let s;
    if (s = this.rules.inline.url.exec(i)) {
      let r, c;
      if (s[2] === "@") r = s[0], c = "mailto:" + r;
      else {
        let f;
        do
          f = s[0], s[0] = this.rules.inline._backpedal.exec(s[0])?.[0] ?? "";
        while (f !== s[0]);
        r = s[0], s[1] === "www." ? c = "http://" + s[0] : c = s[0];
      }
      return { type: "link", raw: s[0], text: r, href: c, autolink: !0, tokens: [{ type: "text", raw: r, text: r }] };
    }
  }
  inlineText(i) {
    let s = this.rules.inline.text.exec(i);
    if (s) {
      let r = this.lexer.state.inRawBlock;
      return { type: "text", raw: s[0], text: r ? s[0] : N1(s[0]), escaped: r };
    }
  }
}, dl = class Br {
  tokens;
  options;
  state;
  inlineQueue;
  tokenizer;
  constructor(s) {
    this.tokens = [], this.tokens.links = /* @__PURE__ */ Object.create(null), this.options = s || aa, this.options.tokenizer = this.options.tokenizer || new Qs(), this.tokenizer = this.options.tokenizer, this.tokenizer.options = this.options, this.tokenizer.lexer = this, this.inlineQueue = [], this.state = { inLink: !1, inRawBlock: !1, linkEmitted: !1, top: !0 };
    let r = { other: pt, block: Us.normal, inline: $u.normal };
    this.options.pedantic ? (r.block = Us.pedantic, r.inline = $u.pedantic) : this.options.gfm && (r.block = Us.gfm, this.options.breaks ? r.inline = $u.breaks : r.inline = $u.gfm), this.tokenizer.rules = r;
  }
  static get rules() {
    return { block: Us, inline: $u };
  }
  static lex(s, r) {
    return new Br(r).lex(s);
  }
  static lexInline(s, r) {
    return new Br(r).inlineTokens(s);
  }
  lex(s) {
    s = s.replace(pt.carriageReturn, `
`), this.blockTokens(s, this.tokens);
    for (let r = 0; r < this.inlineQueue.length; r++) {
      let c = this.inlineQueue[r];
      this.inlineTokens(c.src, c.tokens);
    }
    return this.inlineQueue = [], this.tokens;
  }
  blockTokens(s, r = [], c = !1) {
    this.tokenizer.lexer = this, this.options.pedantic && (s = s.replace(pt.tabCharGlobal, "    ").replace(pt.spaceLine, ""));
    let f = 1 / 0;
    for (; s; ) {
      if (s.length < f) f = s.length;
      else {
        this.infiniteLoopError(s.charCodeAt(0));
        break;
      }
      let h;
      if (this.options.extensions?.block?.some((g) => (h = g.call({ lexer: this }, s, r)) ? (s = s.substring(h.raw.length), r.push(h), !0) : !1)) continue;
      if (h = this.tokenizer.space(s)) {
        s = s.substring(h.raw.length);
        let g = r.at(-1);
        h.raw.length === 1 && g !== void 0 ? g.raw += `
` : r.push(h);
        continue;
      }
      if (h = this.tokenizer.code(s)) {
        s = s.substring(h.raw.length);
        let g = r.at(-1);
        g?.type === "paragraph" || g?.type === "text" ? (g.raw += (g.raw.endsWith(`
`) ? "" : `
`) + h.raw, g.text += `
` + h.text, this.inlineQueue.at(-1).src = g.text) : r.push(h);
        continue;
      }
      if (h = this.tokenizer.fences(s)) {
        s = s.substring(h.raw.length), r.push(h);
        continue;
      }
      if (h = this.tokenizer.heading(s)) {
        s = s.substring(h.raw.length), r.push(h);
        continue;
      }
      if (h = this.tokenizer.hr(s)) {
        s = s.substring(h.raw.length), r.push(h);
        continue;
      }
      if (h = this.tokenizer.blockquote(s)) {
        s = s.substring(h.raw.length), r.push(h);
        continue;
      }
      if (h = this.tokenizer.list(s)) {
        s = s.substring(h.raw.length), r.push(h);
        continue;
      }
      if (h = this.tokenizer.html(s)) {
        s = s.substring(h.raw.length), r.push(h);
        continue;
      }
      if (h = this.tokenizer.def(s)) {
        s = s.substring(h.raw.length);
        let g = r.at(-1);
        g?.type === "paragraph" || g?.type === "text" ? (g.raw += (g.raw.endsWith(`
`) ? "" : `
`) + h.raw, g.text += `
` + h.raw, this.inlineQueue.at(-1).src = g.text) : this.tokens.links[h.tag] || (this.tokens.links[h.tag] = { href: h.href, title: h.title }, r.push(h));
        continue;
      }
      if (h = this.tokenizer.table(s)) {
        s = s.substring(h.raw.length), r.push(h);
        continue;
      }
      if (h = this.tokenizer.lheading(s)) {
        s = s.substring(h.raw.length), r.push(h);
        continue;
      }
      let y = s;
      if (this.options.extensions?.startBlock) {
        let g = 1 / 0, A = s.slice(1), T;
        this.options.extensions.startBlock.forEach((O) => {
          T = O.call({ lexer: this }, A), typeof T == "number" && T >= 0 && (g = Math.min(g, T));
        }), g < 1 / 0 && g >= 0 && (y = s.substring(0, g + 1));
      }
      if (this.state.top && (h = this.tokenizer.paragraph(y))) {
        let g = r.at(-1);
        c && g?.type === "paragraph" ? (g.raw += (g.raw.endsWith(`
`) ? "" : `
`) + h.raw, g.text += `
` + h.text, this.inlineQueue.pop(), this.inlineQueue.at(-1).src = g.text) : r.push(h), c = y.length !== s.length, s = s.substring(h.raw.length);
        continue;
      }
      if (h = this.tokenizer.text(s)) {
        s = s.substring(h.raw.length);
        let g = r.at(-1);
        g?.type === "text" ? (g.raw += (g.raw.endsWith(`
`) ? "" : `
`) + h.raw, g.text += `
` + h.text, this.inlineQueue.pop(), this.inlineQueue.at(-1).src = g.text) : r.push(h);
        continue;
      }
      if (s) {
        this.infiniteLoopError(s.charCodeAt(0));
        break;
      }
    }
    return this.state.top = !0, r;
  }
  inline(s, r = []) {
    return this.inlineQueue.push({ src: s, tokens: r }), r;
  }
  linkInText(s) {
    if (!s.includes("[")) return !1;
    let r = this.tokenizer.rules.inline.link;
    for (let c of s.matchAll(this.tokenizer.rules.inline.blockSkip)) if (r.test(c[0]) && s.charAt(c.index - 1) !== "!") return !0;
    for (let c of s.matchAll(this.tokenizer.rules.inline.reflinkSearch)) {
      let f = c[0], h = f.lastIndexOf("[");
      if (!(f.charAt(0) === "!" || !Object.hasOwn(this.tokens.links, Ks(f.slice(h + 1, -1)))) && !(h > 1 && this.linkInText(f.slice(1, h - 1)))) return !0;
    }
    return !1;
  }
  inlineTokens(s, r = []) {
    this.tokenizer.lexer = this;
    let c = s;
    if (this.tokens.links && s.includes("[")) {
      let g = this.tokenizer.rules.inline.reflinkSearch, A = (T) => {
        let O = T.lastIndexOf("[");
        if (!Object.hasOwn(this.tokens.links, Ks(T.slice(O + 1, -1)))) return T;
        if (O > 1 && T.charAt(0) !== "!") {
          let m = T.slice(1, O - 1);
          if (this.linkInText(m)) return "[" + m.replace(g, A) + "][" + "a".repeat(T.length - O - 2) + "]";
        }
        return "[" + "a".repeat(T.length - 2) + "]";
      };
      c = c.replace(g, A);
    }
    c = c.replace(this.tokenizer.rules.inline.anyPunctuation, (g) => "+".repeat(g.length)), c = c.replace(this.tokenizer.rules.inline.blockSkip, (g, A, T) => {
      let O = T ? T.length : 0;
      return g.slice(0, O) + "[" + "a".repeat(g.length - O - 2) + "]";
    }), c = this.options.hooks?.emStrongMask?.call({ lexer: this }, c) ?? c;
    let f = !1, h = "", y = 1 / 0;
    for (; s; ) {
      if (s.length < y) y = s.length;
      else {
        this.infiniteLoopError(s.charCodeAt(0));
        break;
      }
      f || (h = ""), f = !1;
      let g;
      if (this.options.extensions?.inline?.some((T) => (g = T.call({ lexer: this }, s, r)) ? (s = s.substring(g.raw.length), r.push(g), !0) : !1)) continue;
      if (g = this.tokenizer.escape(s)) {
        s = s.substring(g.raw.length), r.push(g);
        continue;
      }
      if (g = this.tokenizer.tag(s)) {
        s = s.substring(g.raw.length), r.push(g);
        continue;
      }
      if (g = this.tokenizer.link(s)) {
        s = s.substring(g.raw.length), r.push(g);
        continue;
      }
      if (g = this.tokenizer.reflink(s, this.tokens.links)) {
        s = s.substring(g.raw.length);
        let T = r.at(-1);
        g.type === "text" && T?.type === "text" ? (T.raw += g.raw, T.text += g.text) : r.push(g);
        continue;
      }
      if (g = this.tokenizer.emStrong(s, c, h)) {
        s = s.substring(g.raw.length), r.push(g);
        continue;
      }
      if (g = this.tokenizer.codespan(s)) {
        s = s.substring(g.raw.length), r.push(g);
        continue;
      }
      if (g = this.tokenizer.br(s)) {
        s = s.substring(g.raw.length), r.push(g);
        continue;
      }
      if (g = this.tokenizer.del(s, c, h)) {
        s = s.substring(g.raw.length), r.push(g);
        continue;
      }
      if (g = this.tokenizer.autolink(s)) {
        s = s.substring(g.raw.length), r.push(g);
        continue;
      }
      if (!this.state.inLink && (g = this.tokenizer.url(s))) {
        s = s.substring(g.raw.length), r.push(g);
        continue;
      }
      let A = s;
      if (this.options.extensions?.startInline) {
        let T = 1 / 0, O = s.slice(1), m;
        this.options.extensions.startInline.forEach((R) => {
          m = R.call({ lexer: this }, O), typeof m == "number" && m >= 0 && (T = Math.min(T, m));
        }), T < 1 / 0 && T >= 0 && (A = s.substring(0, T + 1));
      }
      if (g = this.tokenizer.inlineText(A)) {
        s = s.substring(g.raw.length), g.raw.slice(-1) !== "_" && (h = g.raw.slice(-1)), f = !0;
        let T = r.at(-1);
        T?.type === "text" ? (T.raw += g.raw, T.text += g.text) : r.push(g);
        continue;
      }
      if (s) {
        this.infiniteLoopError(s.charCodeAt(0));
        break;
      }
    }
    return r;
  }
  infiniteLoopError(s) {
    let r = "Infinite loop on byte: " + s;
    if (this.options.silent) console.error(r);
    else throw new Error(r);
  }
}, Xs = class {
  options;
  parser;
  constructor(i) {
    this.options = i || aa;
  }
  space(i) {
    return "";
  }
  code({ text: i, lang: s, escaped: r }) {
    let c = (s || "").match(pt.notSpaceStart)?.[0], f = i ? i.replace(pt.endingNewline, "") + `
` : "";
    return c ? '<pre><code class="language-' + Kt(c) + '">' + (r ? f : Kt(f, !0)) + `</code></pre>
` : "<pre><code>" + (r ? f : Kt(f, !0)) + `</code></pre>
`;
  }
  blockquote({ tokens: i }) {
    return `<blockquote>
${this.parser.parse(i)}</blockquote>
`;
  }
  html({ text: i }) {
    return i;
  }
  def(i) {
    return "";
  }
  heading({ tokens: i, depth: s }) {
    return `<h${s}>${this.parser.parseInline(i)}</h${s}>
`;
  }
  hr(i) {
    return `<hr>
`;
  }
  list(i) {
    let s = i.ordered, r = i.start, c = "";
    for (let y = 0; y < i.items.length; y++) {
      let g = i.items[y];
      c += this.listitem(g);
    }
    let f = s ? "ol" : "ul", h = s && r !== 1 ? ' start="' + r + '"' : "";
    return "<" + f + h + `>
` + c + "</" + f + `>
`;
  }
  listitem(i) {
    return `<li>${this.parser.parse(i.tokens)}</li>
`;
  }
  checkbox({ checked: i }) {
    return "<input " + (i ? 'checked="" ' : "") + 'disabled="" type="checkbox"> ';
  }
  paragraph({ tokens: i }) {
    return `<p>${this.parser.parseInline(i)}</p>
`;
  }
  table(i) {
    let s = "", r = "";
    for (let f = 0; f < i.header.length; f++) r += this.tablecell(i.header[f]);
    s += this.tablerow({ text: r });
    let c = "";
    for (let f = 0; f < i.rows.length; f++) {
      let h = i.rows[f];
      r = "";
      for (let y = 0; y < h.length; y++) r += this.tablecell(h[y]);
      c += this.tablerow({ text: r });
    }
    return c && (c = `<tbody>${c}</tbody>`), `<table>
<thead>
` + s + `</thead>
` + c + `</table>
`;
  }
  tablerow({ text: i }) {
    return `<tr>
${i}</tr>
`;
  }
  tablecell(i) {
    let s = this.parser.parseInline(i.tokens), r = i.header ? "th" : "td";
    return (i.align ? `<${r} align="${i.align}">` : `<${r}>`) + s + `</${r}>
`;
  }
  strong({ tokens: i }) {
    return `<strong>${this.parser.parseInline(i)}</strong>`;
  }
  em({ tokens: i }) {
    return `<em>${this.parser.parseInline(i)}</em>`;
  }
  codespan({ text: i }) {
    return `<code>${Kt(i, !0)}</code>`;
  }
  br(i) {
    return "<br>";
  }
  del({ tokens: i }) {
    return `<del>${this.parser.parseInline(i)}</del>`;
  }
  link({ href: i, title: s, text: r, tokens: c, autolink: f }) {
    let h = f ? Kt(r, !0) : this.parser.parseInline(c), y = Xg(i);
    if (y === null) return h;
    i = Kt(y, f);
    let g = '<a href="' + i + '"';
    return s && (g += ' title="' + Kt(s) + '"'), g += ">" + h + "</a>", g;
  }
  image({ href: i, title: s, text: r, tokens: c }) {
    c && (r = this.parser.parseInline(c, this.parser.textRenderer));
    let f = Xg(i);
    if (f === null) return Kt(r);
    i = f;
    let h = `<img src="${Kt(i)}" alt="${Kt(r)}"`;
    return s && (h += ` title="${Kt(s)}"`), h += ">", h;
  }
  text(i) {
    return "tokens" in i && i.tokens ? this.parser.parseInline(i.tokens) : "escaped" in i && i.escaped ? i.text : Kt(i.text);
  }
}, nf = class {
  strong({ text: i }) {
    return i;
  }
  em({ text: i }) {
    return i;
  }
  codespan({ text: i }) {
    return i;
  }
  del({ text: i }) {
    return i;
  }
  html({ text: i }) {
    return i;
  }
  text({ text: i }) {
    return i;
  }
  link({ text: i }) {
    return "" + i;
  }
  image({ text: i }) {
    return "" + i;
  }
  br() {
    return "";
  }
  checkbox({ raw: i }) {
    return i;
  }
}, hl = class Yr {
  options;
  renderer;
  textRenderer;
  constructor(s) {
    this.options = s || aa, this.options.renderer = this.options.renderer || new Xs(), this.renderer = this.options.renderer, this.renderer.options = this.options, this.renderer.parser = this, this.textRenderer = new nf();
  }
  static parse(s, r) {
    return new Yr(r).parse(s);
  }
  static parseInline(s, r) {
    return new Yr(r).parseInline(s);
  }
  parse(s) {
    this.renderer.parser = this;
    let r = "";
    for (let c = 0; c < s.length; c++) {
      let f = s[c];
      if (this.options.extensions?.renderers?.[f.type]) {
        let y = f, g = this.options.extensions.renderers[y.type].call({ parser: this }, y);
        if (g !== !1 || !["space", "hr", "heading", "code", "table", "blockquote", "list", "checkbox", "html", "def", "paragraph", "text"].includes(y.type)) {
          r += g || "";
          continue;
        }
      }
      let h = f;
      switch (h.type) {
        case "space": {
          r += this.renderer.space(h);
          break;
        }
        case "hr": {
          r += this.renderer.hr(h);
          break;
        }
        case "heading": {
          r += this.renderer.heading(h);
          break;
        }
        case "code": {
          r += this.renderer.code(h);
          break;
        }
        case "table": {
          r += this.renderer.table(h);
          break;
        }
        case "blockquote": {
          r += this.renderer.blockquote(h);
          break;
        }
        case "list": {
          r += this.renderer.list(h);
          break;
        }
        case "checkbox": {
          r += this.renderer.checkbox(h);
          break;
        }
        case "html": {
          r += this.renderer.html(h);
          break;
        }
        case "def": {
          r += this.renderer.def(h);
          break;
        }
        case "paragraph": {
          r += this.renderer.paragraph(h);
          break;
        }
        case "text": {
          r += this.renderer.text(h);
          break;
        }
        default: {
          let y = 'Token with "' + h.type + '" type was not found.';
          if (this.options.silent) return console.error(y), "";
          throw new Error(y);
        }
      }
    }
    return r;
  }
  parseInline(s, r = this.renderer) {
    this.renderer.parser = this;
    let c = "";
    for (let f = 0; f < s.length; f++) {
      let h = s[f];
      if (this.options.extensions?.renderers?.[h.type]) {
        let g = this.options.extensions.renderers[h.type].call({ parser: this }, h);
        if (g !== !1 || !["escape", "html", "link", "image", "checkbox", "strong", "em", "codespan", "br", "del", "text"].includes(h.type)) {
          c += g || "";
          continue;
        }
      }
      let y = h;
      switch (y.type) {
        case "escape": {
          c += r.text(y);
          break;
        }
        case "html": {
          c += r.html(y);
          break;
        }
        case "link": {
          c += r.link(y);
          break;
        }
        case "image": {
          c += r.image(y);
          break;
        }
        case "checkbox": {
          c += r.checkbox(y);
          break;
        }
        case "strong": {
          c += r.strong(y);
          break;
        }
        case "em": {
          c += r.em(y);
          break;
        }
        case "codespan": {
          c += r.codespan(y);
          break;
        }
        case "br": {
          c += r.br(y);
          break;
        }
        case "del": {
          c += r.del(y);
          break;
        }
        case "text": {
          c += r.text(y);
          break;
        }
        default: {
          let g = 'Token with "' + y.type + '" type was not found.';
          if (this.options.silent) return console.error(g), "";
          throw new Error(g);
        }
      }
    }
    return c;
  }
}, Wu = class {
  options;
  block;
  constructor(i) {
    this.options = i || aa;
  }
  static passThroughHooks = /* @__PURE__ */ new Set(["preprocess", "postprocess", "processAllTokens", "emStrongMask"]);
  static passThroughHooksRespectAsync = /* @__PURE__ */ new Set(["preprocess", "postprocess", "processAllTokens"]);
  preprocess(i) {
    return i;
  }
  postprocess(i) {
    return i;
  }
  processAllTokens(i) {
    return i;
  }
  emStrongMask(i) {
    return i;
  }
  provideLexer(i = this.block) {
    return i ? dl.lex : dl.lexInline;
  }
  provideParser(i = this.block) {
    return i ? hl.parse : hl.parseInline;
  }
}, R0 = class {
  defaults = Ir();
  options = this.setOptions;
  parse = this.parseMarkdown(!0);
  parseInline = this.parseMarkdown(!1);
  Parser = hl;
  Renderer = Xs;
  TextRenderer = nf;
  Lexer = dl;
  Tokenizer = Qs;
  Hooks = Wu;
  constructor(...i) {
    this.use(...i);
  }
  walkTokens(i, s) {
    let r = [];
    for (let c of i) switch (r = r.concat(s.call(this, c)), c.type) {
      case "table": {
        let f = c;
        for (let h of f.header) r = r.concat(this.walkTokens(h.tokens, s));
        for (let h of f.rows) for (let y of h) r = r.concat(this.walkTokens(y.tokens, s));
        break;
      }
      case "list": {
        let f = c;
        r = r.concat(this.walkTokens(f.items, s));
        break;
      }
      default: {
        let f = c;
        this.defaults.extensions?.childTokens?.[f.type] ? this.defaults.extensions.childTokens[f.type].forEach((h) => {
          let y = f[h].flat(1 / 0);
          r = r.concat(this.walkTokens(y, s));
        }) : f.tokens && (r = r.concat(this.walkTokens(f.tokens, s)));
      }
    }
    return r;
  }
  use(...i) {
    let s = this.defaults.extensions || { renderers: {}, childTokens: {} };
    return i.forEach((r) => {
      let c = { ...r };
      if (c.async = this.defaults.async || c.async || !1, r.extensions && (r.extensions.forEach((f) => {
        if (!f.name) throw new Error("extension name required");
        if ("renderer" in f) {
          let h = s.renderers[f.name];
          h ? s.renderers[f.name] = function(...y) {
            let g = f.renderer.apply(this, y);
            return g === !1 && (g = h.apply(this, y)), g;
          } : s.renderers[f.name] = f.renderer;
        }
        if ("tokenizer" in f) {
          if (!f.level || f.level !== "block" && f.level !== "inline") throw new Error("extension level must be 'block' or 'inline'");
          let h = s[f.level];
          h ? h.unshift(f.tokenizer) : s[f.level] = [f.tokenizer], f.start && (f.level === "block" ? s.startBlock ? s.startBlock.push(f.start) : s.startBlock = [f.start] : f.level === "inline" && (s.startInline ? s.startInline.push(f.start) : s.startInline = [f.start]));
        }
        "childTokens" in f && f.childTokens && (s.childTokens[f.name] = f.childTokens);
      }), c.extensions = s), r.renderer) {
        let f = this.defaults.renderer || new Xs(this.defaults);
        for (let h in r.renderer) {
          if (!(h in f)) throw new Error(`renderer '${h}' does not exist`);
          if (["options", "parser"].includes(h)) continue;
          let y = h, g = r.renderer[y], A = f[y];
          f[y] = (...T) => {
            let O = g.apply(f, T);
            return O === !1 && (O = A.apply(f, T)), O || "";
          };
        }
        c.renderer = f;
      }
      if (r.tokenizer) {
        let f = this.defaults.tokenizer || new Qs(this.defaults);
        for (let h in r.tokenizer) {
          if (!(h in f)) throw new Error(`tokenizer '${h}' does not exist`);
          if (["options", "rules", "lexer"].includes(h)) continue;
          let y = h, g = r.tokenizer[y], A = f[y];
          f[y] = (...T) => {
            let O = g.apply(f, T);
            return O === !1 && (O = A.apply(f, T)), O;
          };
        }
        c.tokenizer = f;
      }
      if (r.hooks) {
        let f = this.defaults.hooks || new Wu();
        for (let h in r.hooks) {
          if (!(h in f)) throw new Error(`hook '${h}' does not exist`);
          if (["options", "block"].includes(h)) continue;
          let y = h, g = r.hooks[y], A = f[y];
          Wu.passThroughHooks.has(h) ? f[y] = (T) => {
            if (this.defaults.async && Wu.passThroughHooksRespectAsync.has(h)) return (async () => {
              let m = await g.call(f, T);
              return A.call(f, m);
            })();
            let O = g.call(f, T);
            return A.call(f, O);
          } : f[y] = (...T) => {
            if (this.defaults.async) return (async () => {
              let m = await g.apply(f, T);
              return m === !1 && (m = await A.apply(f, T)), m;
            })();
            let O = g.apply(f, T);
            return O === !1 && (O = A.apply(f, T)), O;
          };
        }
        c.hooks = f;
      }
      if (r.walkTokens) {
        let f = this.defaults.walkTokens, h = r.walkTokens;
        c.walkTokens = function(y) {
          let g = [];
          return g.push(h.call(this, y)), f && (g = g.concat(f.call(this, y))), g;
        };
      }
      this.defaults = { ...this.defaults, ...c };
    }), this;
  }
  setOptions(i) {
    return this.defaults = { ...this.defaults, ...i }, this;
  }
  lexer(i, s) {
    return dl.lex(i, s ?? this.defaults);
  }
  parser(i, s) {
    return hl.parse(i, s ?? this.defaults);
  }
  parseMarkdown(i) {
    return (s, r) => {
      let c = { ...r }, f = { ...this.defaults, ...c }, h = this.onError(!!f.silent, !!f.async);
      if (this.defaults.async === !0 && c.async === !1) return h(new Error("marked(): The async option was set to true by an extension. Remove async: false from the parse options object to return a Promise."));
      if (typeof s > "u" || s === null) return h(new Error("marked(): input parameter is undefined or null"));
      if (typeof s != "string") return h(new Error("marked(): input parameter is of type " + Object.prototype.toString.call(s) + ", string expected"));
      if (f.hooks && (f.hooks.options = f, f.hooks.block = i), f.async) return (async () => {
        let y = f.hooks ? await f.hooks.preprocess(s) : s, g = await (f.hooks ? await f.hooks.provideLexer(i) : i ? dl.lex : dl.lexInline)(y, f), A = f.hooks ? await f.hooks.processAllTokens(g) : g;
        f.walkTokens && await Promise.all(this.walkTokens(A, f.walkTokens));
        let T = await (f.hooks ? await f.hooks.provideParser(i) : i ? hl.parse : hl.parseInline)(A, f);
        return f.hooks ? await f.hooks.postprocess(T) : T;
      })().catch(h);
      try {
        f.hooks && (s = f.hooks.preprocess(s));
        let y = (f.hooks ? f.hooks.provideLexer(i) : i ? dl.lex : dl.lexInline)(s, f);
        f.hooks && (y = f.hooks.processAllTokens(y)), f.walkTokens && this.walkTokens(y, f.walkTokens);
        let g = (f.hooks ? f.hooks.provideParser(i) : i ? hl.parse : hl.parseInline)(y, f);
        return f.hooks && (g = f.hooks.postprocess(g)), g;
      } catch (y) {
        return h(y);
      }
    };
  }
  onError(i, s) {
    return (r) => {
      if (r.message += `
Please report this to https://github.com/markedjs/marked.`, i) {
        let c = "<p>An error occurred:</p><pre>" + Kt(r.message + "", !0) + "</pre>";
        return s ? Promise.resolve(c) : c;
      }
      if (s) return Promise.reject(r);
      throw r;
    };
  }
}, na = new R0();
function De(i, s) {
  return na.parse(i, s);
}
De.options = De.setOptions = function(i) {
  return na.setOptions(i), De.defaults = na.defaults, S0(De.defaults), De;
};
De.getDefaults = Ir;
De.defaults = aa;
function C1(...i) {
  return na.use(...i), De.defaults = na.defaults, S0(De.defaults), De;
}
De.use = C1;
De.walkTokens = function(i, s) {
  return na.walkTokens(i, s);
};
De.parseInline = na.parseInline;
De.Parser = hl;
De.parser = hl.parse;
De.Renderer = Xs;
De.TextRenderer = nf;
De.Lexer = dl;
De.lexer = dl.lex;
De.Tokenizer = Qs;
De.Hooks = Wu;
De.parse = De;
De.options;
De.setOptions;
De.walkTokens;
De.parseInline;
hl.parse;
dl.lex;
const Bs = "./";
function D1(i) {
  return Bs + i.slice(1);
}
function U1(i) {
  return i === Bs.slice(0, -1) ? "/" : i.startsWith(Bs) ? i.slice(Bs.length - 1) : void 0;
}
const Hs = (i) => i.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;"), H1 = /^(https?:|mailto:|\/|#)/i, N0 = /^(https?:|\/[\/\\])/i, k0 = (i) => i.startsWith("/") && !N0.test(i), Wg = new R0({
  gfm: !0,
  breaks: !1,
  renderer: {
    html({ text: i }) {
      return Hs(i);
    },
    link({ href: i, title: s, tokens: r }) {
      const c = this.parser.parseInline(r);
      if (!H1.test(i)) return c;
      const f = N0.test(i), h = s ? ` title="${Hs(s)}"` : "", y = f ? ' rel="noopener noreferrer"' : "";
      return `<a href="${Hs(k0(i) ? D1(i) : i)}"${h}${y}>${c}</a>`;
    },
    image({ text: i }) {
      return Hs(i);
    }
  }
});
function q1(i, s = !1) {
  return s ? Wg.parseInline(i ?? "") : Wg.parse(i ?? "");
}
function j1({ source: i, inline: s = !1, className: r, as: c = "div" }) {
  const f = ke.useMemo(() => q1(i, s), [i, s]), h = Jr(), y = (A) => {
    const T = A.target.closest("a");
    if (!T || A.metaKey || A.ctrlKey || A.shiftKey || A.button !== 0) return;
    const O = T.getAttribute("href") ?? "", m = k0(O) ? U1(O) : void 0;
    m && (A.preventDefault(), h(m));
  }, g = c;
  return /* @__PURE__ */ M.jsx(g, { className: ["md", r].filter(Boolean).join(" "), onClick: y, dangerouslySetInnerHTML: { __html: f } });
}
const L1 = () => {
}, M0 = () => null;
function B1() {
  return ke.useSyncExternalStore(l0, la, M0);
}
function Y1() {
  const i = B1(), s = ke.useRef(null), r = ke.useCallback((f) => {
    if (!i) return L1;
    const h = i.director.on(f), y = i.latent.subscribe(f, { hz: 1 });
    return () => {
      h(), y();
    };
  }, [i]), c = () => {
    if (!i) return null;
    const f = i.director.world(), h = s.current;
    return h && h.cur === f.current && h.rm === f.reducedMotion ? h.w : (s.current = { cur: f.current, rm: f.reducedMotion, w: Object.freeze({ ...f }) }, s.current.w);
  };
  return ke.useSyncExternalStore(r, c, M0);
}
function G1() {
  const i = Y1(), s = [...Qr.map((r) => ({ key: r.key, label: r.label })), ...I1];
  return /* @__PURE__ */ M.jsxs("div", { className: "md policy-dialog__body", "data-world-state": i?.state ?? "R0", children: [
    /* @__PURE__ */ M.jsx("p", { children: "Press ? to open this list. Press a bracketed menu letter to jump there." }),
    /* @__PURE__ */ M.jsx("dl", { className: "policy-keys", children: s.map((r) => /* @__PURE__ */ M.jsxs("div", { children: [
      /* @__PURE__ */ M.jsx("dt", { children: /* @__PURE__ */ M.jsx("kbd", { children: r.key.toUpperCase() }) }),
      /* @__PURE__ */ M.jsx("dd", { children: r.label })
    ] }, r.key)) }),
    /* @__PURE__ */ M.jsx("p", { children: "Hotkeys pause while you type in a field or while a popup is open." }),
    /* @__PURE__ */ M.jsx("p", { children: "Every link and button works with Tab and Enter. Esc closes a popup." })
  ] });
}
const Gr = [
  { id: "code-of-conduct", title: "Code of conduct", body: /* @__PURE__ */ M.jsx(j1, { source: $r.join.conduct, className: "policy-dialog__body" }) },
  { id: "accessible-navigation", title: "Accessible navigation", body: /* @__PURE__ */ M.jsx(G1, {}) }
], K1 = (i) => Gr.some((s) => s.id === i);
let Fu = null;
function Q1({ id: i, className: s, children: r }) {
  const c = Jr(), { pathname: f, search: h } = p0(), y = (g) => {
    g.metaKey || g.ctrlKey || g.shiftKey || g.altKey || g.button !== 0 || (g.preventDefault(), Fu = g.currentTarget, c({ pathname: f, search: h, hash: `#${i}` }, { replace: !0, preventScrollReset: !0 }));
  };
  return /* @__PURE__ */ M.jsx("a", { href: `#${i}`, className: s, "aria-haspopup": "dialog", onClick: y, children: r });
}
function X1() {
  const { hash: i, key: s } = p0(), r = ke.useRef({});
  ke.useEffect(() => {
    const f = decodeURIComponent(i.slice(1));
    for (const h of Gr) {
      const y = r.current[h.id];
      if (y)
        if (h.id === f && !y.open) {
          if (!Fu) {
            const g = document.activeElement;
            Fu = g instanceof HTMLElement && g !== document.body ? g : null;
          }
          y.showModal();
        } else h.id !== f && y.open && y.close();
    }
  }, [i, s]);
  const c = () => {
    const { pathname: f, search: h, hash: y } = window.location;
    K1(decodeURIComponent(y.slice(1))) && window.history.replaceState(window.history.state, "", f + h);
    const g = Fu;
    Fu = null, (g?.isConnected ? g : document.getElementById("main"))?.focus({ preventScroll: !0 });
  };
  return /* @__PURE__ */ M.jsx(M.Fragment, { children: Gr.map((f) => /* @__PURE__ */ M.jsx(
    "dialog",
    {
      id: f.id,
      ref: (h) => {
        r.current[f.id] = h;
      },
      className: "policy-dialog",
      "aria-labelledby": `${f.id}-title`,
      onClose: c,
      onClick: (h) => {
        h.target === h.currentTarget && h.currentTarget.close();
      },
      children: /* @__PURE__ */ M.jsxs("div", { className: "policy-dialog__inner", children: [
        /* @__PURE__ */ M.jsxs("div", { className: "policy-dialog__head", children: [
          /* @__PURE__ */ M.jsx("h2", { className: "policy-dialog__title", id: `${f.id}-title`, children: f.title }),
          /* @__PURE__ */ M.jsxs("button", { type: "button", className: "btn btn--sm policy-dialog__close", onClick: () => r.current[f.id]?.close(), children: [
            "Close ",
            /* @__PURE__ */ M.jsx("kbd", { children: "Esc" })
          ] })
        ] }),
        f.body
      ] })
    },
    f.id
  )) });
}
const Ys = "site-settings";
let Kr = null;
function C0(i) {
  const s = document.getElementById(Ys);
  if (!(s instanceof HTMLDialogElement) || s.open) return;
  const r = document.activeElement;
  Kr = i ?? (r instanceof HTMLElement && r !== document.body ? r : null), s.showModal();
}
const Z1 = [
  "....#....",
  ".#.###.#.",
  "..#####..",
  ".###.###.",
  "###...###",
  ".###.###.",
  "..#####..",
  ".#.###.#.",
  "....#...."
], V1 = Z1.flatMap((i, s) => [...i].map((r, c) => r === "#" ? `M${c} ${s}h1v1h-1z` : "")).join("");
function J1() {
  return /* @__PURE__ */ M.jsx("svg", { width: "12", height: "12", viewBox: "0 0 9 9", "aria-hidden": "true", focusable: "false", shapeRendering: "crispEdges", children: /* @__PURE__ */ M.jsx("path", { fill: "currentColor", d: V1 }) });
}
function Ia({ name: i, value: s, current: r, onPick: c, children: f }) {
  return /* @__PURE__ */ M.jsxs("label", { className: "site-settings__opt", children: [
    /* @__PURE__ */ M.jsx("input", { type: "radio", name: i, value: s, checked: r === s, onChange: () => c(s) }),
    f
  ] });
}
function $1() {
  const { crt: i, toggleCrt: s, sound: r, toggleSound: c, music: f, setMusic: h, tempo: y, setTempo: g, visits: A, setVisits: T, forgetVisits: O } = m0(), m = ke.useRef(null), R = ke.useRef(null), H = () => {
    const D = Kr;
    Kr = null;
    const Z = D?.isConnected && D.getClientRects().length > 0 ? D : m.current;
    requestAnimationFrame(() => {
      document.querySelector("dialog[open]") || Z?.isConnected && document.activeElement !== Z && Z.focus({ preventScroll: !0 });
    });
  };
  return /* @__PURE__ */ M.jsxs(M.Fragment, { children: [
    /* @__PURE__ */ M.jsx(
      "button",
      {
        ref: m,
        type: "button",
        className: "bbs__toggle bbs__toggle--settings",
        onClick: (D) => C0(D.currentTarget),
        "aria-haspopup": "dialog",
        "aria-keyshortcuts": "T",
        "aria-label": "Site settings",
        title: "Site settings (T)",
        children: /* @__PURE__ */ M.jsx(J1, {})
      }
    ),
    /* @__PURE__ */ M.jsx(
      "dialog",
      {
        ref: R,
        id: Ys,
        className: "policy-dialog site-settings",
        "aria-labelledby": `${Ys}-title`,
        onClose: H,
        onClick: (D) => {
          D.target === D.currentTarget && D.currentTarget.close();
        },
        children: /* @__PURE__ */ M.jsxs("div", { className: "policy-dialog__inner", children: [
          /* @__PURE__ */ M.jsxs("div", { className: "policy-dialog__head", children: [
            /* @__PURE__ */ M.jsx("h2", { className: "policy-dialog__title", id: `${Ys}-title`, children: "Site settings" }),
            /* @__PURE__ */ M.jsxs("button", { type: "button", className: "btn btn--sm policy-dialog__close", onClick: () => R.current?.close(), children: [
              "Close ",
              /* @__PURE__ */ M.jsx("kbd", { children: "Esc" })
            ] })
          ] }),
          /* @__PURE__ */ M.jsxs("div", { className: "policy-dialog__body site-settings__body", children: [
            /* @__PURE__ */ M.jsxs("section", { "aria-labelledby": "ss-display", children: [
              /* @__PURE__ */ M.jsx("h3", { id: "ss-display", children: "Display" }),
              /* @__PURE__ */ M.jsxs("label", { className: "site-settings__opt", children: [
                /* @__PURE__ */ M.jsx("input", { type: "checkbox", checked: i, onChange: s }),
                "Show scanlines"
              ] }),
              /* @__PURE__ */ M.jsx("p", { className: "site-settings__note", children: "Motion follows your system setting." })
            ] }),
            /* @__PURE__ */ M.jsxs("section", { "aria-labelledby": "ss-sound", children: [
              /* @__PURE__ */ M.jsx("h3", { id: "ss-sound", children: "Sound" }),
              /* @__PURE__ */ M.jsxs("label", { className: "site-settings__opt", "data-sound-toggle": !0, children: [
                /* @__PURE__ */ M.jsx("input", { type: "checkbox", checked: r, onChange: c }),
                "Play sound"
              ] }),
              /* @__PURE__ */ M.jsxs("fieldset", { children: [
                /* @__PURE__ */ M.jsx("legend", { children: "Choose music" }),
                /* @__PURE__ */ M.jsx(Ia, { name: "ss-music", value: "classic", current: f, onPick: h, children: "Classic" }),
                /* @__PURE__ */ M.jsx(Ia, { name: "ss-music", value: "generated", current: f, onPick: h, children: "Generated score" }),
                Mr
              ] }),
              /* @__PURE__ */ M.jsxs("fieldset", { "aria-describedby": "ss-tempo-note", children: [
                /* @__PURE__ */ M.jsx("legend", { children: "Set tempo" }),
                /* @__PURE__ */ M.jsx(Ia, { name: "ss-tempo", value: "range", current: y, onPick: g, children: "Keep between 98 and 116 BPM" }),
                /* @__PURE__ */ M.jsx(Ia, { name: "ss-tempo", value: "follow", current: y, onPick: g, children: "Follow your activity" }),
                /* @__PURE__ */ M.jsx("p", { id: "ss-tempo-note", className: `site-settings__note${f === "generated" ? " is-idle" : ""}`, children: "Tempo changes apply to the generated score." })
              ] }),
              /* @__PURE__ */ M.jsxs("fieldset", { children: [
                /* @__PURE__ */ M.jsx("legend", { children: "Remember visits" }),
                /* @__PURE__ */ M.jsx(Ia, { name: "ss-visits", value: "off", current: A, onPick: T, children: "Start each visit from zero" }),
                /* @__PURE__ */ M.jsx(Ia, { name: "ss-visits", value: "local", current: A, onPick: T, children: "Remember visits on this device" }),
                /* @__PURE__ */ M.jsx("button", { type: "button", className: "btn btn--sm btn--ghost", onClick: O, children: "Forget visits" })
              ] }),
              Mr
            ] }),
            /* @__PURE__ */ M.jsxs("section", { "aria-labelledby": "ss-keys", children: [
              /* @__PURE__ */ M.jsx("h3", { id: "ss-keys", children: "Keys" }),
              /* @__PURE__ */ M.jsx(Q1, { id: "accessible-navigation", className: "btn btn--sm btn--ghost", children: "Show keyboard shortcuts" })
            ] })
          ] })
        ] })
      }
    )
  ] });
}
const Qr = [
  { to: "/play", label: "Play", key: "y" },
  { to: "/about", label: "About", key: "a" },
  { to: "/projects", label: "Projects", key: "p" },
  { to: "/roadmap", label: "Roadmap", key: "r" },
  { to: "/faq", label: "FAQ", key: "f" },
  { to: "/credits", label: "Credits", key: "d" }
], I1 = [
  { key: "h", label: "Home" },
  { key: "m", label: "Sound on or off" },
  { key: "c", label: "CRT effect on or off" },
  { key: "s", label: "Switch music" },
  { key: "t", label: "Site settings" },
  { key: "?", label: "Keyboard shortcuts" }
];
function W1({ label: i, k: s }) {
  const r = i.toLowerCase().indexOf(s);
  return r < 0 ? /* @__PURE__ */ M.jsx(M.Fragment, { children: i }) : /* @__PURE__ */ M.jsxs(M.Fragment, { children: [
    i.slice(0, r),
    /* @__PURE__ */ M.jsxs("span", { className: "hk", children: [
      /* @__PURE__ */ M.jsx("span", { className: "hk__b", "aria-hidden": "true", children: "[" }),
      i[r],
      /* @__PURE__ */ M.jsx("span", { className: "hk__b", "aria-hidden": "true", children: "]" })
    ] }),
    i.slice(r + 1)
  ] });
}
const F1 = Mb("K").map(([i, s]) => `M${i} ${s}h1v1h-1z`).join("");
function P1({ size: i = 22 }) {
  return /* @__PURE__ */ M.jsxs("svg", { width: i, height: i, viewBox: "-3.5 -3 16 16", "aria-hidden": "true", focusable: "false", className: "kmark", shapeRendering: "crispEdges", children: [
    /* @__PURE__ */ M.jsx("rect", { x: "-3.5", y: "-3", width: "16", height: "16", fill: "#072130" }),
    /* @__PURE__ */ M.jsx("path", { fill: "#4fe3ee", d: F1 })
  ] });
}
function eS() {
  const i = Jr(), { crt: s, toggleCrt: r, sound: c, activateSound: f, music: h, setMusic: y } = m0();
  ke.useEffect(() => {
  }, []);
  const A = {
    h: () => i("/"),
    m: f,
    c: r,
    s: () => y(h === "classic" ? "generated" : "classic"),
    t: () => C0(),
    "?": () => i({ hash: "#accessible-navigation" }, { preventScrollReset: !0 })
  }, T = {};
  for (const O of Qr) T[O.key] = () => i(Bg(O.to));
  return Object.assign(T, A), ab(T, [i, r, f]), /* @__PURE__ */ M.jsx("header", { className: "bbs", children: /* @__PURE__ */ M.jsxs("div", { className: "bbs__inner", children: [
    /* @__PURE__ */ M.jsxs(y0, { to: "/", className: "bbs__brand", "aria-keyshortcuts": "H", children: [
      /* @__PURE__ */ M.jsx(P1, {}),
      /* @__PURE__ */ M.jsxs("span", { className: "bbs__brand-text", children: [
        "KOLTO",
        /* @__PURE__ */ M.jsx("span", { className: "bbs__brand-labs", children: "LABS" })
      ] }),
      /* @__PURE__ */ M.jsx("span", { className: "sr-only", children: " home" })
    ] }),
    /* @__PURE__ */ M.jsx("nav", { className: "bbs__nav", "aria-label": "Main", children: /* @__PURE__ */ M.jsx("ul", { children: Qr.map((O) => /* @__PURE__ */ M.jsx("li", { children: /* @__PURE__ */ M.jsx(lb, { to: Bg(O.to), "aria-keyshortcuts": O.key.toUpperCase(), className: ({ isActive: m }) => m ? "is-active" : void 0, children: /* @__PURE__ */ M.jsx(W1, { label: O.label, k: O.key }) }) }, O.to)) }) }),
    /* @__PURE__ */ M.jsxs("div", { className: "bbs__toggles", children: [
      /* @__PURE__ */ M.jsx(
        "a",
        {
          href: wb.discord,
          target: "_blank",
          rel: "noopener noreferrer",
          className: "bbs__toggle bbs__toggle--discord",
          title: "Join the Kolto Labs Discord",
          children: /* @__PURE__ */ M.jsxs("span", { className: "bbs__toggle-label", children: [
            /* @__PURE__ */ M.jsx("span", { className: "bbs__toggle-name--hide-sm", children: "Join " }),
            "Discord"
          ] })
        }
      ),
      /* @__PURE__ */ M.jsxs("button", { type: "button", className: "bbs__toggle", "data-sound-toggle": !0, "aria-pressed": c, onClick: f, "aria-keyshortcuts": "M", "aria-label": "Sound", title: "Music and UI sounds (M)", children: [
        /* @__PURE__ */ M.jsx("span", { "aria-hidden": "true", children: "♪" }),
        /* @__PURE__ */ M.jsxs("span", { className: "bbs__toggle-label", children: [
          /* @__PURE__ */ M.jsx("span", { className: "bbs__toggle-name bbs__toggle-name--hide-sm", children: "Sound" }),
          " ",
          /* @__PURE__ */ M.jsx("b", { children: c ? "ON" : "OFF" })
        ] })
      ] }),
      /* @__PURE__ */ M.jsx("button", { type: "button", className: "bbs__toggle", "aria-pressed": s, onClick: r, "aria-keyshortcuts": "C", "aria-label": "CRT effect", title: "Scanlines and vignette (C)", children: /* @__PURE__ */ M.jsxs("span", { className: "bbs__toggle-label", children: [
        /* @__PURE__ */ M.jsx("span", { className: "bbs__toggle-name", children: "CRT" }),
        " ",
        /* @__PURE__ */ M.jsx("b", { children: s ? "ON" : "OFF" })
      ] }) }),
      /* @__PURE__ */ M.jsx($1, {})
    ] })
  ] }) });
}
function tS(i) {
  setTimeout(() => {
    throw i;
  }, 0);
}
class Rl {
  fns = [];
  depth = 0;
  holes = 0;
  on(s) {
    this.fns.push(s);
    let r = !0;
    return () => {
      if (!r) return;
      r = !1;
      const c = this.fns.indexOf(s);
      c < 0 || (this.depth > 0 ? (this.fns[c] = null, this.holes++) : this.fns.splice(c, 1));
    };
  }
  emit(s, r, c) {
    const f = this.fns, h = f.length;
    this.depth++;
    for (let y = 0; y < h; y++) {
      const g = f[y];
      if (g !== null)
        try {
          g(s, r, c);
        } catch (A) {
          tS(A);
        }
    }
    if (--this.depth === 0 && this.holes > 0) {
      let y = 0;
      for (let g = 0; g < f.length; g++) f[g] !== null && (f[y++] = f[g]);
      f.length = y, this.holes = 0;
    }
  }
  clear() {
    if (this.depth > 0)
      for (let s = 0; s < this.fns.length; s++) this.fns[s] !== null && (this.fns[s] = null, this.holes++);
    else
      this.fns.length = 0, this.holes = 0;
  }
}
function lS(i = () => performance.now()) {
  let s = 0, r = 0, c = !1, f = null;
  const h = new Rl(), y = () => i() / 1e3, g = () => (c ? r : y()) - s;
  function A(T) {
    T !== c && (T ? (r = y(), c = !0) : (s += Math.max(0, y() - r), c = !1), h.emit(!T, g()));
  }
  return {
    now: g,
    hidden: () => c,
    hiddenTotal: () => s + (c ? Math.max(0, y() - r) : 0),
    fromPerf: (T) => T / 1e3 - s,
    onVisibility: (T) => h.on(T),
    start() {
      if (f || typeof document > "u") return;
      f = new AbortController();
      const T = { signal: f.signal }, O = () => A(document.visibilityState === "hidden");
      document.addEventListener("visibilitychange", O, T), window.addEventListener("pagehide", () => A(!0), T), window.addEventListener("pageshow", O, T), O();
    },
    dispose() {
      f?.abort(), f = null, h.clear();
    }
  };
}
const nS = () => Zs("clock", () => lS());
function qs(i) {
  return typeof matchMedia == "function" ? matchMedia(i) : null;
}
function aS(i) {
  const s = i.frame.env;
  let r = !1, c = 0, f = 0, h = !1, y = !1, g = -1 / 0;
  function A() {
    const O = Math.max(1, window.innerWidth), m = Math.max(1, window.innerHeight);
    i.vw = O, i.vh = m, i.diag = Math.hypot(O, m), s.sizeClass = O < 560 ? "S" : O < 1e3 ? "M" : O < 1200 ? "L" : "XL";
  }
  function T() {
    s.reducedData = h || y, s.tier = r || c > 0 && c <= 4 || f > 0 && f <= 4 || s.reducedData ? "lite" : "full";
  }
  return {
    start(O) {
      const m = { passive: !0, signal: O };
      A(), window.addEventListener("resize", () => {
        A(), i.maskScroll(0.6);
      }, m);
      const R = qs("(pointer: coarse)"), H = qs("(hover: none)"), D = qs("(prefers-reduced-motion: reduce)"), Z = qs("(prefers-reduced-data: reduce)"), U = () => {
        r = !!(R?.matches || H?.matches), T();
      };
      R?.addEventListener("change", U, m), H?.addEventListener("change", U, m), s.reducedMotion = !!D?.matches, D?.addEventListener("change", () => {
        s.reducedMotion = !!D.matches, i.emit({ type: "reducedMotion", t: i.clock.now(), on: s.reducedMotion });
      }, m), y = !!Z?.matches, Z?.addEventListener("change", () => {
        y = Z.matches, T();
      }, m);
      const L = navigator;
      c = L.hardwareConcurrency || 0, f = L.deviceMemory || 0;
      const $ = L.connection;
      h = !!$?.saveData, $?.addEventListener?.("change", () => {
        h = !!$.saveData, T();
      }, m), U(), i.frame.pointer.fine = !r, g = -1 / 0;
    },
    stop() {
    },
    tick(O) {
      if (O - g < 60 && O >= g) return;
      g = O;
      const m = /* @__PURE__ */ new Date(), R = m.getHours() + m.getMinutes() / 60 + m.getSeconds() / 3600;
      s.daylight = 0.5 - 0.5 * Math.cos(2 * Math.PI * (R - 2) / 24);
    }
  };
}
const ni = (i) => i < 0 ? 0 : i > 1 ? 1 : i, D0 = (i, s) => i > 0 ? 1 - Math.exp(-i / s) : 0, Vl = (i, s, r, c) => i + D0(r, c) * (s - i), ti = (i, s, r) => i > 0 ? ni(Math.log(i / s) / Math.log(r / s)) : 0, Nl = (i, s) => i > 0 ? 1 - Math.exp(-i / s) : 0, Fg = (i, s, r) => Math.max(Math.min(i, s), Math.min(Math.max(i, s), r));
class _n {
  constructor(s) {
    this.tau = s;
  }
  tau;
  c = 0;
  t = 0;
  hit(s) {
    const r = s - this.t;
    this.c = (r > 0 ? this.c * Math.exp(-r / this.tau) : this.c) + 1, r > 0 && (this.t = s);
  }
  rate(s) {
    const r = s - this.t;
    return (r > 0 ? this.c * Math.exp(-r / this.tau) : this.c) / this.tau;
  }
  reset() {
    this.c = 0;
  }
}
class js {
  constructor(s, r = 0, c = 0) {
    this.tau = s, this.y = r, this.t = c;
  }
  tau;
  y;
  t;
  push(s, r) {
    return this.y = Vl(this.y, s, r - this.t, this.tau), r > this.t && (this.t = r), this.y;
  }
}
const uS = /* @__PURE__ */ new Set([
  "Shift",
  "Control",
  "Alt",
  "AltGraph",
  "Meta",
  "OS",
  "Super",
  "Hyper",
  "Fn",
  "FnLock",
  "CapsLock",
  "NumLock",
  "ScrollLock",
  "Symbol",
  "SymbolLock"
]), iS = /* @__PURE__ */ new Set(["ArrowUp", "ArrowDown", "ArrowLeft", "ArrowRight", "PageUp", "PageDown", " ", "Spacebar", "Home", "End"]);
function sS(i) {
  const s = i.frame.keys, r = new _n(4), c = new Float64Array(3);
  let f = 0, h = 0, y = -1 / 0;
  function g(A) {
    r.hit(A);
  }
  return {
    start(A) {
      window.addEventListener("keydown", (T) => {
        if (li(T.target)) {
          y = i.clock.now() + 2;
          return;
        }
        const O = i.clock.fromPerf(T.timeStamp);
        i.input(O), !(T.repeat || uS.has(T.key)) && (T.key === "Tab" ? (g(O), c[h] = O, h = (h + 1) % 3, f < 3 && f++) : iS.has(T.key) && g(O));
      }, { passive: !0, signal: A });
    },
    stop() {
    },
    tick(A) {
      const T = r.rate(A);
      s.rate = Nl(T, 1.5), s.typing = A < y, s.typing && i.input(A), s.keyboardNav = f === 3 && A - Math.min(c[0], c[1], c[2]) <= 60;
    },
    hotkey(A, T) {
      i.input(T), A === "nav" && g(T);
    }
  };
}
const oS = "a, button, summary, [role=button], [data-hover]", Iu = 20, kr = 32;
function cS(i) {
  const s = i.frame.pointer, r = i.frame.clicks;
  i.raw;
  const c = (we) => i.clock.fromPerf(we);
  let f = 0, h = 0, y = -1 / 0;
  const g = [0, 0, 0], A = [0, 0, 0];
  let T = 0, O = 0, m = 0, R = 0, H = !1, D = 0, Z = 0, U = !1;
  const L = new js(1), $ = new js(20), q = new js(0.5), ae = new js(0.8);
  let le = 0, he = 0, P = !1, ue = !0, Ye = 0.5, tt = 0.5, lt = 0.5, Ve = 0.5, ll = 0, ml = 0, je = 0;
  const B = new Float64Array(Iu), I = new Float64Array(Iu), W = new Float64Array(Iu);
  let Te = 0, re = 0, wt = 0, Qt = 0, nl = !1, b = 0.5, C = /* @__PURE__ */ new WeakMap(), Y = null, K = null;
  const me = new Float64Array(kr);
  let ge = 0, ve = 0;
  const X = new _n(4), ee = new _n(45), yt = new Float64Array(8);
  let Je = 0, al = 0, Ot = -1 / 0, Qe = 0.5, Se = -1, Mt = 0, kl = 0, Xt = 0, xn = -1 / 0;
  function An() {
    y = -1 / 0, T = 0, O = 0, H = !1, U = !1;
  }
  function gl() {
    Y !== null && clearTimeout(Y), Y = null, K = null, An(), Te = 0, re = 0, nl = !1, ue = !0, s.inside = null;
  }
  function ua(we, Me, xe) {
    le = we, he = Me, P = !0, ue = !1, Math.hypot(we - ll, Me - ml) > 2 && (ll = we, ml = Me, je = xe, i.input(xe));
    const V = xe - y;
    if (!(V <= 0.1)) {
      An(), f = we, h = Me, y = xe;
      return;
    }
    if (V < 2e-3) return;
    const te = i.diag * V;
    let Pe = (we - f) / te, nt = (Me - h) / te;
    f = we, h = Me, y = xe;
    const Zt = Math.hypot(Pe, nt);
    if (Zt > 8 && (Pe *= 8 / Zt, nt *= 8 / Zt), g[O] = Pe, A[O] = nt, O = (O + 1) % 3, T < 3 && T++, T === 3 && (Pe = Fg(g[0], g[1], g[2]), nt = Fg(A[0], A[1], A[2])), !H)
      m = Pe, R = nt, H = !0;
    else {
      const Xe = D0(V, 0.12), pl = m + Xe * (Pe - m), _t = R + Xe * (nt - R);
      let Le = (pl - m) / V, yl = (_t - R) / V;
      m = pl, R = _t;
      let ot = Math.hypot(Le, yl);
      if (ot > 400 && (Le *= 400 / ot, yl *= 400 / ot, ot = 400), q.push(ot, xe), !U)
        D = Le, Z = yl, U = !0;
      else {
        const $l = D + Xe * (Le - D), Rn = Z + Xe * (yl - Z), $s = Math.min(2e4, Math.hypot($l - D, Rn - Z) / V);
        D = $l, Z = Rn, ae.push($s, xe);
      }
    }
    const ul = Math.hypot(m, R);
    L.push(ul, xe);
  }
  function zn(we) {
    const Me = we - Ot;
    if (Me < 0.08) {
      Ot = we;
      return;
    }
    if (Me > 30 ? (Je = 0, al = 0, Qe = 0.5) : (yt[al] = Me, al = (al + 1) % 8, Je < 8 && Je++), Ot = we, X.hit(we), ee.hit(we), Je >= 4) {
      let xe = 0;
      for (let te = 0; te < Je; te++) xe += yt[te];
      xe /= Je;
      let V = 0;
      for (let te = 0; te < Je; te++) V += (yt[te] - xe) * (yt[te] - xe);
      Qe = 1 - Math.min(1, Math.sqrt(V / Je) / xe);
    }
    i.emit({ type: "click", t: we });
  }
  return {
    start(we) {
      const Me = { passive: !0, signal: we }, xe = { passive: !0, capture: !0, signal: we };
      je = i.clock.now(), L.t = $.t = q.t = ae.t = je, window.addEventListener("pointermove", (V) => {
        if (V.pointerType === "touch") {
          s.fine = !1, V.pointerId === Se && Math.hypot(V.clientX - kl, V.clientY - Xt) > 2 && i.input(c(V.timeStamp));
          return;
        }
        s.fine = !0;
        const te = typeof V.getCoalescedEvents == "function" ? V.getCoalescedEvents() : null;
        if (te && te.length > 0)
          for (let Pe = 0; Pe < te.length; Pe++) ua(te[Pe].clientX, te[Pe].clientY, c(te[Pe].timeStamp));
        else
          ua(V.clientX, V.clientY, c(V.timeStamp));
      }, Me), window.addEventListener("pointerdown", (V) => {
        if (V.pointerType !== "touch") {
          s.fine = !0;
          return;
        }
        const te = c(V.timeStamp);
        s.fine = !1, Se = V.pointerId, Mt = te, kl = V.clientX, Xt = V.clientY, i.input(te);
      }, Me), window.addEventListener("pointerup", (V) => {
        if (V.pointerType !== "touch" || V.pointerId !== Se) return;
        const te = c(V.timeStamp);
        te - Mt <= 0.25 && Math.hypot(V.clientX - kl, V.clientY - Xt) <= 10 && zn(te), Se = -1, xn = te;
      }, Me), window.addEventListener("pointercancel", (V) => {
        V.pointerId === Se && (Se = -1);
      }, Me), window.addEventListener("click", (V) => {
        if (V.detail === 0 && li(document.activeElement)) return;
        const te = c(V.timeStamp);
        i.input(te), !(V.detail !== 0 && (V.pointerType === "touch" || te - xn < 0.8)) && zn(te);
      }, xe), window.addEventListener("pointerover", (V) => {
        if (V.pointerType === "touch" || !(V.target instanceof Element)) return;
        const te = V.target.closest(oS);
        if (!te) return;
        const Pe = c(V.timeStamp), nt = C.get(te);
        if (nt !== void 0 && Pe - nt < 60 || K === te) return;
        Y !== null && clearTimeout(Y), K = te;
        const Zt = () => {
          if (Y = null, K !== te) return;
          if (s.speed > 0.9) {
            Y = setTimeout(Zt, 80);
            return;
          }
          const ul = i.clock.now();
          C.set(te, ul), me[ve] = ul, ve = (ve + 1) % kr, ge < kr && ge++;
          const Xe = te.matches("a") ? "link" : te.matches("button") ? "button" : te.matches("summary,[role=button]") ? "disclosure" : "card";
          i.emit({ type: "hover", t: ul, kind: Xe });
        };
        Y = setTimeout(Zt, 80);
      }, xe), window.addEventListener("pointerout", (V) => {
        K && V.target instanceof Element && K.contains(V.target) && !(V.relatedTarget instanceof Node && K.contains(V.relatedTarget)) && (Y !== null && clearTimeout(Y), Y = null, K = null), V.relatedTarget === null && V.pointerType !== "touch" && gl();
      }, Me), window.addEventListener("blur", gl, Me), document.addEventListener("pointerlockchange", gl, Me);
    },
    stop() {
      Y !== null && clearTimeout(Y), Y = null, K = null, C = /* @__PURE__ */ new WeakMap();
    },
    tick(we, Me) {
      we - y > 0.1 && (L.push(0, we), q.push(0, we), ae.push(0, we));
      const xe = P ? ni(le / i.vw) : 0.5, V = P ? ni(he / i.vh) : 0.5;
      Ye = Vl(Ye, xe, Me, 0.25), tt = Vl(tt, V, Me, 0.25), lt = Vl(lt, xe, Me, 8), Ve = Vl(Ve, V, Me, 8);
      const te = s.fine && P && !ue;
      if (te) {
        const Xe = le / i.diag, pl = he / i.diag;
        if (nl) {
          const ot = Xe - wt, $l = pl - Qt;
          B[re] = ot, I[re] = $l, W[re] = Math.hypot(ot, $l), re = (re + 1) % Iu, Te < Iu && Te++;
        }
        wt = Xe, Qt = pl, nl = !0;
        let _t = 0, Le = 0, yl = 0;
        for (let ot = 0; ot < Te; ot++)
          _t += B[ot], Le += I[ot], yl += W[ot];
        yl > 0.01 && (b = Vl(b, Math.min(1, Math.hypot(_t, Le) / yl), Me, 2));
      }
      let Pe = 0;
      for (let Xe = 0; Xe < ge; Xe++) we - me[Xe] < 60 && Pe++;
      s.x = Ye, s.y = tt, s.slowX = lt, s.slowY = Ve;
      const nt = te ? Math.hypot(m, R) : 0;
      s.headingX = nt > 1e-3 ? m / nt : 0, s.headingY = nt > 1e-3 ? R / nt : 0, s.headingStrength = Nl(nt, 1.5), s.speed = ti(L.y, 0.02, 3), s.accel = ti(q.y, 0.5, 50), s.jerk = ti(ae.y, 10, 2e3), s.straightness = b, s.hover = Nl(Pe, 6), s.still = Math.max(0, we - je), s.inside = te && i.inside ? i.inside(le, he) : null;
      const Zt = X.rate(we), ul = ee.rate(we);
      if (r.fast = Nl(Zt, 0.5), r.slow = Nl(ul, 0.08), r.regularity = Qe, Je) {
        const Xe = Array.from(yt.slice(0, Je)).sort((_t, Le) => _t - Le);
        r.medianIci = Je & 1 ? Xe[Je >> 1] : (Xe[Je / 2 - 1] + Xe[Je / 2]) / 2;
        const pl = [0, 0, 0];
        for (const _t of yt.slice(0, Je)) pl[_t < 0.35 ? 0 : _t <= 1.5 ? 1 : 2]++;
        r.bins = pl.map((_t) => _t / Je);
      } else
        r.medianIci = 0, r.bins = [0, 0, 0];
    }
  };
}
function rS(i) {
  const s = i.frame.presence, r = i.frame.pointer;
  let c = !0, f = 0;
  function h(y, g) {
    y !== s.band && (s.band = y, i.emit({ type: "presence", t: g, band: y }));
  }
  return {
    start(y) {
      const g = { passive: !0, signal: y };
      c = document.hasFocus(), f = i.clock.now(), window.addEventListener("focus", () => {
        c = !0, i.input(i.clock.now());
      }, g), window.addEventListener("blur", () => {
        c = !1, f = i.clock.now();
      }, g);
    },
    stop() {
    },
    tick(y) {
      const g = Math.max(0, y - i.lastInput), A = r.fine && r.inside !== null ? 180 : 60, T = g <= A ? 1 : Math.exp(-(g - A) / 120), O = c ? 0 : Math.max(0, y - f), m = T * Math.exp(-O / 30);
      s.p = m, s.idle = g, h(g < 5 ? "active" : m >= 1 ? "resting" : m >= 0.2 ? "idle" : "away", y);
    },
    hide(y) {
      s.p = 0, h("away", y);
    }
  };
}
function fS(i) {
  const s = i.length - 1;
  if (s < 1) return 0;
  const r = /* @__PURE__ */ new Map(), c = /* @__PURE__ */ new Map();
  for (let h = 0; h < s; h++) {
    const y = i[h] + ">" + i[h + 1];
    r.set(y, (r.get(y) ?? 0) + 1), c.set(i[h], (c.get(i[h]) ?? 0) + 1);
  }
  let f = 0;
  for (const [h, y] of r) f -= y / s * Math.log2(y / c.get(h.slice(0, h.indexOf(">"))));
  return ni(f / 3);
}
function dS(i, s) {
  const r = i.frame.route, c = i.frame.dwell, f = r.history, h = /* @__PURE__ */ new Set(), y = new _n(60), g = new _n(180);
  let A = !1, T = 0, O = -1 / 0;
  return {
    notify(m, R, H) {
      const D = R || H - O < 1;
      if (O = -1 / 0, !A) {
        A = !0, r.key = m, f.push(m), h.add(m), i.emit({ type: "route", t: H, from: null, to: m, pop: D });
        return;
      }
      if (m === r.key) return;
      const Z = r.key;
      r.key = m, f.push(m), f.length > 32 && f.shift(), y.hit(H), h.has(m) || (h.add(m), g.hit(H)), T = 0, r.entropy = fS(f), i.maskScroll(0.6), s(), i.emit({ type: "route", t: H, from: Z, to: m, pop: D });
    },
    start(m) {
      window.addEventListener("popstate", () => {
        O = i.clock.now();
      }, { passive: !0, signal: m });
    },
    stop() {
    },
    tick(m, R) {
      T += i.frame.presence.p * R, c.route = T, c.g = 1 - Math.exp(-T / 90);
      const H = y.rate(m), D = g.rate(m);
      r.rate = Nl(H, 1 / 20), r.newRoutes = Nl(D, 1 / 60);
    }
  };
}
function hS(i) {
  const s = i.frame.scroll;
  let r = 0, c = 0, f = 0, h = 0, y = 0, g = 0;
  const A = new _n(20), T = new _n(30);
  let O = 0, m = 0, R = 0, H = !0, D = -1 / 0, Z = !1, U = -1 / 0;
  return {
    start(L) {
      const $ = { passive: !0, signal: L };
      window.addEventListener("scroll", () => {
        const q = i.clock.now();
        q >= i.maskUntil && i.input(q);
      }, $), window.addEventListener("wheel", (q) => i.input(i.clock.fromPerf(q.timeStamp)), $), window.addEventListener("hashchange", () => i.maskScroll(0.6), $), window.addEventListener("resize", () => {
        H = !0;
      }, $), r = window.scrollY;
    },
    stop() {
    },
    tick(L, $) {
      const q = window.scrollY, ae = q !== r, le = L < i.maskUntil;
      let he = 0;
      q !== r && (H = !0, $ > 0 && !le && (he = (q - r) / (i.vh * $))), r = q, he > 20 ? he = 20 : he < -20 && (he = -20);
      const P = Math.abs(he);
      c = Vl(c, P, $, 0.3), f = Vl(f, he, $, 0.3);
      const ue = $ > 0 ? Math.abs(f - y) / $ : 0;
      if (h = Vl(h, ue, $, 0.5), y = f, P > 0.1) {
        const Ve = he > 0 ? 1 : -1;
        g !== 0 && Ve !== g && A.hit(L), g = Ve;
      }
      H && L - D >= 1 && (R = document.documentElement.scrollHeight - i.vh, D = L, H = Z, Z = !1);
      const Ye = ni(q / Math.max(1, R));
      if (ae && !le && (Ye <= 2e-3 || Ye >= 0.998) && L - U >= 4 && (U = L, i.emit({ type: "edge", t: L })), Ye > O && (O = Ye), le)
        O > m && (m = O);
      else
        for (; O >= m + 0.1; )
          T.hit(L), m += 0.1;
      const tt = A.rate(L), lt = T.rate(L);
      s.speed = ti(c, 0.05, 8), s.velocity = f, s.accel = ti(h, 0.5, 20), s.reversals = Nl(tt, 0.15), s.depth = Ye, s.newDepth = Nl(lt, 1 / 20);
    },
    resetRoute() {
      O = 0, m = 0, g = 0, H = !0, D = -1 / 0, Z = !0;
    }
  };
}
const mS = "main section, main [data-section]";
function gS(i) {
  const s = i.frame.dwell;
  let r = null, c = null, f = null, h = [], y = /* @__PURE__ */ new WeakMap();
  const g = /* @__PURE__ */ new Set();
  let A = null, T = 0;
  const O = new _n(30);
  let m = !1;
  function R(L) {
    L !== A && (A = L, T = 0, s.sectionId = L, i.emit({ type: "section", t: i.clock.now(), id: L }));
  }
  function H() {
    let L = -1;
    for (const $ of g) {
      const q = y.get($);
      q !== void 0 && q > L && (L = q);
    }
    R(L >= 0 ? `${i.frame.route.key}:${L}` : null);
  }
  function D() {
    if (f = null, !r) return;
    const L = Array.from(document.querySelectorAll(mS));
    if (L.length === h.length && L.every((q, ae) => q === h[ae])) {
      A === null && H();
      return;
    }
    r.disconnect(), g.clear(), y = /* @__PURE__ */ new WeakMap(), h = L, L.forEach((q, ae) => {
      y.set(q, ae), r.observe(q);
    }), L.length === 0 && H();
  }
  function Z() {
    f === null && (f = setTimeout(D, 100));
  }
  function U() {
    if (li(document.activeElement)) return;
    const L = document.getSelection(), $ = !!(L && L.rangeCount > 0 && !L.isCollapsed);
    $ && !m && O.hit(i.clock.now()), m = $;
  }
  return {
    start(L) {
      typeof IntersectionObserver == "function" && (r = new IntersectionObserver((q) => {
        for (const ae of q)
          ae.isIntersecting ? g.add(ae.target) : g.delete(ae.target);
        H();
      }, { rootMargin: "-45% 0px -45% 0px" }), typeof MutationObserver == "function" && (c = new MutationObserver(Z), c.observe(document.getElementById("main") ?? document.body, { childList: !0, subtree: !0 })), D());
      const $ = { passive: !0, signal: L };
      document.addEventListener("selectionchange", U, $), document.addEventListener("copy", () => {
        li(document.activeElement) || O.hit(i.clock.now());
      }, $);
    },
    stop() {
      r?.disconnect(), c?.disconnect(), r = null, c = null, f !== null && clearTimeout(f), f = null, h = [], g.clear();
    },
    tick(L, $) {
      A !== null && (T += i.frame.presence.p * $), s.section = T;
      const q = O.rate(L);
      i.frame.reading = Nl(q, 1 / 30);
    },
    resetRoute() {
      R(null), Z();
    }
  };
}
const pS = 50;
function yS() {
  return {
    t: 0,
    pointer: { x: 0.5, y: 0.5, slowX: 0.5, slowY: 0.5, headingX: 0, headingY: 0, headingStrength: 0, speed: 0, accel: 0, jerk: 0, straightness: 0.5, hover: 0, fine: !0, still: 0, inside: null },
    clicks: { fast: 0, slow: 0, regularity: 0.5, medianIci: 0, bins: [0, 0, 0] },
    keys: { rate: 0, typing: !1, keyboardNav: !1 },
    scroll: { speed: 0, velocity: 0, accel: 0, reversals: 0, depth: 0, newDepth: 0 },
    dwell: { section: 0, route: 0, sectionId: null, g: 0 },
    route: { key: "Home", rate: 0, newRoutes: 0, entropy: 0, history: [] },
    reading: 0,
    presence: { p: 1, idle: 0, band: "active", visible: !0 },
    env: { sizeClass: "L", daylight: 0.5, reducedMotion: !1, reducedData: !1, tier: "full" }
  };
}
function U0(i) {
  const s = yS(), r = new Rl(), c = {
    route: new Rl(),
    click: new Rl(),
    hover: new Rl(),
    section: new Rl(),
    edge: new Rl(),
    presence: new Rl(),
    visibility: new Rl(),
    reducedMotion: new Rl()
  }, f = {
    frame: s,
    raw: {},
    clock: i,
    vw: 1,
    vh: 1,
    diag: 1,
    maskUntil: 0,
    lastInput: 0,
    inside: null,
    input(q) {
      q > f.lastInput && (f.lastInput = q);
    },
    maskScroll(q) {
      const ae = i.now() + q;
      ae > f.maskUntil && (f.maskUntil = ae);
    },
    emit(q) {
      c[q.type].emit(q);
    }
  }, h = aS(f), y = cS(f), g = sS(f), A = hS(f), T = rS(f), O = gS(f), m = dS(f, () => {
    A.resetRoute(), O.resetRoute();
  }), R = [h, y, g, A, T, O, m];
  let H = null, D = null, Z = 0, U = null;
  function L() {
    const q = i.now(), ae = q > Z ? q - Z : 0;
    Z = q;
    for (let le = 0; le < R.length; le++) R[le].tick(q, ae);
    s.t = q, r.emit(s);
  }
  function $(q) {
    q && D === null ? (Z = i.now(), D = setInterval(L, pS)) : !q && D !== null && (clearInterval(D), D = null);
  }
  return {
    clock: i,
    frame: () => s,
    subscribe: (q) => r.on(q),
    on: (q, ae) => c[q].on(ae),
    notifyRoute(q, ae) {
      m.notify(q, ae, i.now());
    },
    markProgrammaticScroll(q = 600) {
      f.maskScroll(q / 1e3);
    },
    notifyHotkey(q) {
      g.hotkey(q, i.now());
    },
    start(q) {
      if (typeof window > "u") return;
      if (H) {
        q?.route && m.notify(q.route, !1, i.now());
        return;
      }
      i.start(), H = new AbortController();
      const ae = i.now();
      f.lastInput = ae, f.maskUntil = 0;
      for (const le of R) le.start(H.signal);
      q?.route && m.notify(q.route, !1, ae), U = i.onVisibility((le, he) => {
        s.presence.visible = le, le || T.hide(he), $(le), f.emit({ type: "visibility", t: he, visible: le });
      }), s.presence.visible = !i.hidden(), $(!i.hidden());
    },
    dispose() {
      $(!1), U?.(), U = null, H?.abort(), H = null;
      for (const q of R) q.stop();
      r.clear();
      for (const q of Object.keys(c)) c[q].clear();
      Cr("bus");
    },
    running: () => H !== null,
    setInsideResolver(q) {
      f.inside = q;
    },
    raw: () => f.raw
  };
}
const H0 = () => Zs("bus", () => U0(nS())), vS = /* @__PURE__ */ Object.freeze(/* @__PURE__ */ Object.defineProperty({
  __proto__: null,
  createBus: U0,
  getBus: H0
}, Symbol.toStringTag, { value: "Module" }));
function bS(i, s) {
  H0().notifyRoute(i, s);
}
const Pg = "kolto:sound";
function SS(i) {
  try {
    !document.cookie.split(";").some((r) => r.trim().startsWith("kolto_sound=")) && localStorage.getItem(Pg) === null && localStorage.setItem(Pg, i);
  } catch {
  }
}
function TS(i, s = {}) {
  s.defaultSound && SS(s.defaultSound), Js(() => "Projects"), qv.createRoot(i).render(
    /* @__PURE__ */ M.jsxs(Wv, { children: [
      /* @__PURE__ */ M.jsx(eS, {}),
      /* @__PURE__ */ M.jsx(X1, {}),
      /* @__PURE__ */ M.jsx("div", { className: "crt-overlay", "aria-hidden": "true" })
    ] })
  );
}
function ES() {
  try {
    bS("Projects", !1);
  } catch {
  }
}
window.KoltoShell = { mount: TS, navigated: ES };
export {
  Rl as E,
  Mr as U,
  nS as a,
  wS as b,
  ni as c,
  Cr as d,
  Vl as e,
  ta as f,
  H0 as g,
  Nl as n,
  Zs as s
};
