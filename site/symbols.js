// Pure NWScript symbol analysis for Go to Definition. No DOM.
//
// maskCode() blanks comments and strings (keeping offsets and newlines) so the
// scanners below never match text inside them. analyze() records file-scope
// functions, prototypes, structs and variables, plus the brace depth at the
// start of every line so locals can be resolved to their enclosing function.

const TYPES = "void|int|float|string|object|vector|location|effect|event|talent|itemproperty|action";
const TYPE_RE = `(?:struct\\s+[A-Za-z_]\\w*|${TYPES})`;
const FN_RE = new RegExp(`^\\s*(?:const\\s+)?(${TYPE_RE})\\s+([A-Za-z_]\\w*)\\s*\\(`);
const VAR_RE = new RegExp(`^\\s*(const\\s+)?(${TYPE_RE})\\s+([A-Za-z_]\\w*)\\s*(=|;|,)`);
const STRUCT_RE = /^\s*struct\s+([A-Za-z_]\w*)\s*\{/;

export const KEYWORDS = new Set([
  "if", "else", "switch", "case", "default", "while", "for", "do", "break", "continue",
  "return", "const", "struct", ...TYPES.split("|"),
]);

export function isIdentifier(s) {
  return /^[A-Za-z_]\w*$/.test(s);
}

export function maskCode(src) {
  const out = new Array(src.length);
  let i = 0;
  const n = src.length;
  const blank = (ch) => (ch === "\n" || ch === "\r" ? ch : " ");
  while (i < n) {
    const c = src[i];
    const d = src[i + 1];
    if (c === "/" && d === "/") {
      while (i < n && src[i] !== "\n") out[i] = blank(src[i++]);
    } else if (c === "/" && d === "*") {
      out[i++] = " ";
      out[i++] = " ";
      while (i < n && !(src[i] === "*" && src[i + 1] === "/")) out[i] = blank(src[i++]);
      if (i < n) {
        out[i++] = " ";
        out[i++] = " ";
      }
    } else if (c === '"') {
      out[i++] = " ";
      while (i < n && src[i] !== '"' && src[i] !== "\n") {
        if (src[i] === "\\" && i + 1 < n) out[i++] = " ";
        out[i] = blank(src[i++]);
      }
      if (i < n && src[i] === '"') out[i++] = " ";
    } else {
      out[i] = c;
      i++;
    }
  }
  return out.join("");
}

function matchParen(text, openIdx) {
  let depth = 0;
  for (let i = openIdx; i < text.length; i++) {
    if (text[i] === "(") depth++;
    else if (text[i] === ")" && --depth === 0) return i;
  }
  return -1;
}

function addDef(map, name, def) {
  const prev = map.get(name);
  // A real body beats a prototype; otherwise the first declaration wins.
  if (!prev || (!prev.hasBody && def.hasBody)) map.set(name, def);
}

export function analyze(src) {
  const masked = maskCode(src);
  const lines = masked.split("\n");
  const starts = [];
  const depthAt = [];
  let off = 0;
  let depth = 0;
  for (const ln of lines) {
    starts.push(off);
    depthAt.push(depth);
    for (let i = 0; i < ln.length; i++) {
      if (ln[i] === "{") depth++;
      else if (ln[i] === "}") depth = Math.max(0, depth - 1);
    }
    off += ln.length + 1;
  }

  const globals = new Map();
  for (let li = 0; li < lines.length; li++) {
    if (depthAt[li] !== 0) continue;
    const line = lines[li];

    const fn = FN_RE.exec(line);
    if (fn) {
      const open = starts[li] + line.indexOf("(", fn.index + fn[0].length - 1);
      const close = matchParen(masked, open);
      if (close >= 0) {
        const after = /\S/.exec(masked.slice(close + 1, close + 200));
        const ch = after ? masked[close + 1 + after.index] : "";
        if (ch === "{" || ch === ";") {
          addDef(globals, fn[2], { line: li + 1, kind: "function", hasBody: ch === "{", type: fn[1].replace(/\s+/g, " ") });
        }
      }
      continue;
    }

    const st = STRUCT_RE.exec(line);
    if (st) {
      addDef(globals, st[1], { line: li + 1, kind: "struct", hasBody: true, type: "struct" });
      continue;
    }

    const v = VAR_RE.exec(line);
    if (v) {
      addDef(globals, v[3], { line: li + 1, kind: v[1] ? "constant" : "variable", hasBody: true, type: v[2].replace(/\s+/g, " ") });
      {
        const semi = masked.indexOf(";", starts[li]);
        const from = starts[li] + line.indexOf(v[3], v[0].indexOf(v[3])) + v[3].length;
        const rest = masked.slice(from, semi < 0 ? undefined : semi);
        let d = 0;
        let seg = "";
        const segs = [];
        for (const ch of rest) {
          if (ch === "(" || ch === "{") d++;
          else if (ch === ")" || ch === "}") d--;
          if (ch === "," && d === 0) {
            segs.push(seg);
            seg = "";
          } else seg += ch;
        }
        segs.push(seg);
        for (const s of segs.slice(1)) {
          const m = /^\s*([A-Za-z_]\w*)/.exec(s);
          if (m) addDef(globals, m[1], { line: li + 1, kind: v[1] ? "constant" : "variable", hasBody: true, type: v[2] });
        }
      }
    }
  }
  return { globals, lines, depthAt };
}

// Closest declaration of `word` at or above `lineIdx` (0-based) inside the
// function that contains it. Returns a 1-based line or null.
export function resolveLocal(analysis, lineIdx, word) {
  const re = new RegExp(`\\b${TYPE_RE}\\s+${word}\\b\\s*(?:=|;|,|\\)|\\[)`);
  for (let i = Math.min(lineIdx, analysis.lines.length - 1); i >= 0; i--) {
    if (re.test(analysis.lines[i])) return i + 1;
    if (analysis.depthAt[i] === 0 && i < lineIdx) break;
  }
  return null;
}

export function wordAt(text, offset) {
  const isW = (ch) => ch !== undefined && /\w/.test(ch);
  let a = offset;
  let b = offset;
  while (a > 0 && isW(text[a - 1])) a--;
  while (b < text.length && isW(text[b])) b++;
  const w = text.slice(a, b);
  return isIdentifier(w) ? w : "";
}
