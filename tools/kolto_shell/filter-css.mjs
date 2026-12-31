// Keeps only the navbar, settings dialog and CRT overlay from the site's
// stylesheet, so the explorer's own page styles are never overridden.
//   node filter-css.mjs in.css out.css
import { readFileSync, writeFileSync } from 'node:fs';
import postcss from 'postcss';

const [, , input, output] = process.argv;

// Selectors (after stripping a leading `html...` state prefix) that belong to the shell.
const KEEP = [/^\.bbs/, /^\.hk/, /^\.btn/, /^kbd/, /^\.crt-overlay/, /^\.policy-/, /^\.site-settings/, /^\.sr-only/, /^\.kmark/];
// These class names also exist in the explorer, so they are scoped to the shell's own parts.
const SCOPE_DIALOG = [/^\.btn/, /^kbd/];
const SCOPE_BAR = [/^\.sr-only/];

const stripState = (sel) => sel.replace(/^html(?:\.[\w-]+|\[[^\]]*\])* /, '');

function mapSelector(sel) {
  const bare = stripState(sel.trim());
  if (!KEEP.some((re) => re.test(bare))) return null;
  if (SCOPE_DIALOG.some((re) => re.test(bare))) return sel.replace(bare, `.policy-dialog ${bare}`);
  if (SCOPE_BAR.some((re) => re.test(bare))) return sel.replace(bare, `.bbs ${bare}`);
  return sel;
}

const root = postcss.parse(readFileSync(input, 'utf8'));
const used = new Set();

root.walkRules((rule) => {
  if (rule.parent?.type === 'atrule' && /keyframes$/.test(rule.parent.name)) return;
  const isRoot = rule.selector.trim() === ':root';
  const next = isRoot ? [rule.selector] : rule.selectors.map(mapSelector).filter(Boolean);
  if (!next.length) {
    rule.remove();
    return;
  }
  rule.selectors = next;
  rule.walkDecls(/^animation(-name)?$/, (d) => d.value.split(/[\s,]+/).forEach((v) => used.add(v)));
});

root.walkAtRules((at) => {
  if (/keyframes$/.test(at.name) && !used.has(at.params)) at.remove();
  else if (at.name === 'font-face' && !/Departure Mono/.test(at.toString())) at.remove();
  else if (['media', 'supports'].includes(at.name) && !at.nodes?.length) at.remove();
});

// A second pass: drop media blocks that became empty after rule removal.
root.walkAtRules((at) => {
  if (['media', 'supports'].includes(at.name) && !at.nodes?.length) at.remove();
});

writeFileSync(output, root.toString());
console.error(`css: ${readFileSync(input, 'utf8').length} -> ${root.toString().length} bytes`);
