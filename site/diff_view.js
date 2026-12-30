// Side-by-side diff view. Syntax highlighting reuses highlightLines, and long
// runs of unchanged lines are folded behind a click.

import { highlightLines } from "./catalog_engine.js";
import { diffLines, diffStats, foldRows, pairRows } from "./diff.js";

const splitLines = (s) => s.replace(/\r\n/g, "\n").split("\n");

function rowHtml(row, hlA, hlB) {
  const la = row.a >= 0 ? `<td class="ln">${row.a + 1}</td><td class="lc ${row.kind === "chg" ? "d-del" : ""}">${hlA[row.a]}</td>` : `<td class="ln"></td><td class="lc d-empty"></td>`;
  const lb = row.b >= 0 ? `<td class="ln">${row.b + 1}</td><td class="lc ${row.kind === "chg" ? "d-add" : ""}">${hlB[row.b]}</td>` : `<td class="ln"></td><td class="lc d-empty"></td>`;
  return `<tr class="d-${row.kind}">${la}${lb}</tr>`;
}

// Renders into `container`. Returns { added, removed, identical, approximate }.
export function renderDiff(container, { srcA, srcB, nameA, nameB, incMapA, incMapB }) {
  const a = splitLines(srcA);
  const b = splitLines(srcB);
  const { ops, approximate } = diffLines(a, b);
  const stats = diffStats(ops);
  const identical = stats.added === 0 && stats.removed === 0;

  if (identical) {
    container.innerHTML = `<div class="empty-state"><h2>No differences</h2><p class="comments-note">${nameA} and ${nameB} have the same lines.</p></div>`;
    return { ...stats, identical, approximate };
  }

  const hlA = highlightLines(srcA, incMapA);
  const hlB = highlightLines(srcB, incMapB);
  const segs = foldRows(pairRows(ops), 3);

  const body = segs
    .map((seg, i) =>
      seg.folded
        ? `<tr class="d-fold" data-seg="${i}"><td colspan="4"><button type="button" class="btn d-expand">Show ${seg.rows.length.toLocaleString()} unchanged line${seg.rows.length === 1 ? "" : "s"}</button></td></tr>`
        : seg.rows.map((r) => rowHtml(r, hlA, hlB)).join(""),
    )
    .join("");

  container.innerHTML =
    (approximate ? `<div class="d-note">These files differ too much for a line-by-line match, so the whole changed region is shown as removed and re-added.</div>` : "") +
    `<table class="diff-table"><colgroup><col class="c-ln"><col><col class="c-ln"><col></colgroup>` +
    `<thead><tr><th colspan="2" title="${nameA}">${nameA}</th><th colspan="2" title="${nameB}">${nameB}</th></tr></thead>` +
    `<tbody>${body}</tbody></table>`;

  container.querySelectorAll(".d-expand").forEach((btn) => {
    btn.addEventListener("click", () => {
      const tr = btn.closest("tr");
      const seg = segs[Number(tr.dataset.seg)];
      tr.outerHTML = seg.rows.map((r) => rowHtml(r, hlA, hlB)).join("");
    });
  });

  return { ...stats, identical, approximate };
}
