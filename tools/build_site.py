#!/usr/bin/env python3
"""Build static GitHub Pages Script Explorer data, raw assets, and Pagefind stubs."""

from __future__ import annotations

import argparse
from collections import defaultdict
import csv
from datetime import datetime, timezone
import hashlib
import html
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time

from planets import planet_table
from nwscript_corpus import (
    FALLBACK_INCLUDE_DIRS,
    TREES,
    extract_includes,
    has_entry_point,
    load_manifest as load_corpus_manifest,
    strip_comments,
)

CALL_RE = re.compile(r"\b([A-Za-z_][A-Za-z0-9_]*)\s*\(")
STR_LIT_RE = re.compile(r'"([^"\\\r\n]{3,40})"')
IGNORED_CALLS = frozenset(
    {
        "if",
        "for",
        "while",
        "switch",
        "return",
        "sizeof",
        "main",
        "StartingConditional",
    }
)
DENCS_SUB_RE = re.compile(r"^sub\d+$", re.IGNORECASE)

# shortcut: skip tokens appearing in >25% of scripts to bound quadratic candidate pairs;
# upgrade to MinHash/LSH if the corpus grows far beyond ~25k scripts.
MAX_TOKEN_DF_FRAC = 0.25
MIN_JACCARD = 0.25
MAX_SIMILAR = 8
MAX_CANDIDATE_TOKENS = 48
MAX_CLONE_OR_SAMENAME = 80


def load_manifest(repo_root: Path) -> dict[str, tuple[str, str]]:
    return {
        path.as_posix(): ref for path, ref in load_corpus_manifest(repo_root).items()
    }


def extract_features(code_with_strings: str, include_stems: list[str]) -> set[str]:
    feats: set[str] = {f"i:{s}" for s in include_stems}
    code_no_strings = strip_comments(code_with_strings, keep_strings=False)
    for name in CALL_RE.findall(code_no_strings):
        if name in IGNORED_CALLS or DENCS_SUB_RE.match(name):
            continue
        feats.add(f"c:{name.lower()}")
    for lit in STR_LIT_RE.findall(code_with_strings):
        clean = lit.strip().lower()
        if clean and " " not in clean:
            feats.add(f"s:{clean}")
    return feats


def compute_similar(
    feature_sets: list[set[str]],
    clone_sets: list[set[int]],
    games: list[str],
) -> list[list[list[int]]]:
    total = len(feature_sets)
    if total == 0:
        return []
    max_df = total if total < 20 else max(2, int(total * MAX_TOKEN_DF_FRAC))
    inv: dict[str, list[int]] = defaultdict(list)
    for idx, fset in enumerate(feature_sets):
        for tok in fset:
            inv[tok].append(idx)

    # Keep only informative tokens (appearing in 2..max_df scripts)
    common = {tok for tok, ids in inv.items() if len(ids) > max_df or len(ids) < 2}
    for tok in common:
        del inv[tok]

    # Prefer rarer tokens when capping candidate fan-out
    results: list[list[list[int]]] = [[] for _ in range(total)]
    for i in range(total):
        fset = feature_sets[i]
        if len(fset) < 2:
            continue
        toks = [t for t in fset if t in inv]
        if not toks:
            continue
        toks.sort(key=lambda t: len(inv[t]))
        counts: dict[int, int] = defaultdict(int)
        game_i = games[i]
        for tok in toks[:MAX_CANDIDATE_TOKENS]:
            for j in inv[tok]:
                if j != i and games[j] == game_i:
                    counts[j] += 1
        if not counts:
            continue
        clones_i = clone_sets[i]
        len_i = len(fset)
        scored: list[tuple[float, int]] = []
        for j, inter in counts.items():
            if j in clones_i:
                continue
            union = len_i + len(feature_sets[j]) - inter
            if union <= 0:
                continue
            sim = inter / union
            if sim >= MIN_JACCARD:
                scored.append((sim, j))
        if not scored:
            continue
        scored.sort(key=lambda item: (-item[0], item[1]))
        results[i] = [[j, int(round(sim * 100))] for sim, j in scored[:MAX_SIMILAR]]
    return results


GITHUB_REMOTE_RE = re.compile(r"github\.com[:/]([^/\s]+/[^/\s]+?)(?:\.git)?/?$")


def detect_repo_slug(repo_root: Path) -> str:
    env_slug = os.environ.get("GITHUB_REPOSITORY", "").strip()
    if env_slug and "/" in env_slug:
        return env_slug
    for cmd in (
        ["git", "-C", str(repo_root), "remote", "get-url", "origin"],
        ["git", "-C", str(repo_root), "remote", "-v"],
    ):
        try:
            out = subprocess.check_output(
                cmd, stderr=subprocess.DEVNULL, text=True
            )
        except (OSError, subprocess.CalledProcessError):
            continue
        match = GITHUB_REMOTE_RE.search(out)
        if match:
            return match.group(1)
    return ""


def detect_branch() -> str:
    return os.environ.get("GITHUB_REF_NAME", "").strip() or "main"


def scan_corpus(repo_root: Path) -> list[dict]:
    """Read tracked corpus .nss files into in-memory record dicts."""
    records: list[dict] = []
    for tree_idx, (game, tree_rel) in enumerate(TREES):
        base = repo_root / tree_rel
        if not base.is_dir():
            continue
        for file_path in sorted(base.rglob("*.nss")):
            if file_path.is_symlink() or not file_path.is_file():
                continue
            rel = file_path.relative_to(repo_root).as_posix()
            raw_bytes = file_path.read_bytes()
            text = raw_bytes.decode("latin1")
            records.append(
                {
                    "game": game,
                    "treeIdx": tree_idx,
                    "tree": tree_rel,
                    "module": file_path.parent.name,
                    "parentRel": file_path.parent.relative_to(repo_root).as_posix(),
                    "name": file_path.name,
                    "stemLower": file_path.stem.lower(),
                    "path": rel,
                    "rawBytes": raw_bytes,
                    "text": text,
                }
            )
    return records


def index_corpus(
    raw_records: list[dict],
    refs: dict[str, tuple[str, str]],
    repo_slug: str = "",
    branch: str = "main",
) -> tuple[dict, dict]:
    """Build catalog metadata, include graph, clones, and similarity in-process."""
    tree_names = [t[1] for t in TREES]
    modules: list[str] = []
    mod_index: dict[str, int] = {}
    containers: list[str] = [""]
    cont_index: dict[str, int] = {"": 0}

    def get_mod_id(name: str) -> int:
        if name not in mod_index:
            mod_index[name] = len(modules)
            modules.append(name)
        return mod_index[name]

    def get_cont_id(name: str) -> int:
        if name not in cont_index:
            cont_index[name] = len(containers)
            containers.append(name)
        return cont_index[name]

    records: list[dict] = []
    by_dir_stem: dict[tuple[str, str], int] = {}
    by_tree_stem: dict[tuple[str, str], list[int]] = defaultdict(list)
    by_game_stem: dict[tuple[str, str], list[int]] = defaultdict(list)
    by_name: dict[str, list[int]] = defaultdict(list)
    by_retail_sha: dict[str, list[int]] = defaultdict(list)
    by_src_sha: dict[str, list[int]] = defaultdict(list)
    feature_sets: list[set[str]] = []
    games: list[str] = []

    for rec in raw_records:
        rel = rec["path"]
        raw_bytes = rec["rawBytes"]
        text = rec["text"]
        game = rec["game"]
        tree_rel = rec["tree"]
        parent_rel = rec["parentRel"]
        module_name = rec["module"]
        name = rec["name"]
        stem_lower = rec["stemLower"]

        norm_bytes = text.replace("\r\n", "\n").encode("utf-8")
        full_src_sha = hashlib.sha256(norm_bytes).hexdigest()
        lines = text.count("\n") + (0 if not text or text.endswith("\n") else 1)

        container, retail_sha = refs.get(rel, ("", ""))
        code_with_strings = strip_comments(text, keep_strings=True)
        is_header = not has_entry_point(text)
        inc_stems = extract_includes(text)

        idx = len(records)
        records.append(
            {
                "id": idx,
                "game": game,
                "treeIdx": rec["treeIdx"],
                "tree": tree_rel,
                "modIdx": get_mod_id(module_name),
                "module": module_name,
                "parentRel": parent_rel,
                "name": name,
                "path": rel,
                "lines": lines,
                "bytes": len(raw_bytes),
                "flags": 1 if is_header else 0,
                "contIdx": get_cont_id(container),
                "container": container,
                "retailSha": retail_sha,
                "srcShaFull": full_src_sha,
                "srcSha": full_src_sha[:12],
                "incStems": inc_stems,
            }
        )
        games.append(game)
        by_dir_stem[(parent_rel.lower(), stem_lower)] = idx
        by_tree_stem[(tree_rel, stem_lower)].append(idx)
        by_game_stem[(game, stem_lower)].append(idx)
        by_name[name.lower()].append(idx)
        if retail_sha:
            by_retail_sha[retail_sha].append(idx)
        by_src_sha[full_src_sha].append(idx)
        feature_sets.append(extract_features(code_with_strings, inc_stems))

    # Resolve direct #include edges (5-tier precedence) and reverse callers
    includes: list[list[int]] = [[] for _ in records]
    callers: list[list[int]] = [[] for _ in records]
    for rec in records:
        i = rec["id"]
        parent_l = rec["parentRel"].lower()
        tree_rel = rec["tree"]
        game = rec["game"]
        seen_targets: list[int] = []
        for stem in rec["incStems"]:
            target = by_dir_stem.get((parent_l, stem))
            if target is None and tree_rel == "TSL/TSLRCM":
                ov_hits = by_dir_stem.get(("tsl/tslrcm/override", stem))
                if ov_hits is not None:
                    target = ov_hits
            if target is None:
                for fb in FALLBACK_INCLUDE_DIRS.get(game, []):
                    fb_hit = by_dir_stem.get((fb.lower(), stem))
                    if fb_hit is not None:
                        target = fb_hit
                        break
            if target is None:
                tree_hits = by_tree_stem.get((tree_rel, stem))
                if tree_hits:
                    target = tree_hits[0]
            if target is None:
                game_hits = by_game_stem.get((game, stem))
                if game_hits:
                    target = game_hits[0]
            if target is not None and target != i and target not in seen_targets:
                seen_targets.append(target)
        includes[i] = seen_targets
        for t in seen_targets:
            callers[t].append(i)

    # Cross-location sameName & exact clones (retailSha or full srcSha)
    same_name_lists: list[list[int]] = []
    clone_lists: list[list[int]] = []
    clone_sets: list[set[int]] = []
    for rec in records:
        i = rec["id"]
        sn = [x for x in by_name[rec["name"].lower()] if x != i]
        same_name_lists.append(sn[:MAX_CLONE_OR_SAMENAME])

        cset: set[int] = set()
        if rec["retailSha"]:
            cset.update(by_retail_sha[rec["retailSha"]])
        cset.update(by_src_sha[rec["srcShaFull"]])
        cset.discard(i)
        clone_sets.append(cset)
        clone_lists.append(sorted(cset)[:MAX_CLONE_OR_SAMENAME])

    similar_lists = compute_similar(feature_sets, clone_sets, games)

    rows = [
        [
            rec["id"],
            rec["treeIdx"],
            rec["modIdx"],
            rec["name"],
            rec["path"],
            rec["lines"],
            rec["bytes"],
            rec["flags"],
            rec["contIdx"],
            rec["retailSha"],
            rec["srcSha"],
            includes[rec["id"]],
            callers[rec["id"]],
            same_name_lists[rec["id"]],
            clone_lists[rec["id"]],
            similar_lists[rec["id"]],
        ]
        for rec in records
    ]

    catalog = {
        "version": 1,
        "generatedAt": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "repo": repo_slug,
        "branch": branch,
        "trees": tree_names,
        "modules": modules,
        "planets": planet_table(modules)[0],
        "modulePlanet": planet_table(modules)[1],
        "containers": containers,
        "fields": [
            "id",
            "treeIdx",
            "modIdx",
            "name",
            "path",
            "lines",
            "bytes",
            "flags",
            "contIdx",
            "retailSha",
            "srcSha",
            "includes",
            "callers",
            "sameName",
            "clones",
            "similar",
        ],
        "rows": rows,
    }
    stats = {
        "scripts": len(records),
        "trees": {t: sum(1 for r in records if r["tree"] == t) for t in tree_names},
        "includeEdges": sum(len(x) for x in includes),
        "cloneScripts": sum(1 for x in clone_lists if x),
        "similarScripts": sum(1 for x in similar_lists if x),
    }
    return catalog, stats


def emit_site(
    out_dir: Path,
    repo_root: Path,
    raw_records: list[dict],
    catalog: dict,
    skip_stubs: bool = False,
) -> int:
    """Write raw scripts, Pagefind HTML stubs, catalog.json, and static assets."""
    if out_dir.exists():
        shutil.rmtree(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    raw_root = out_dir / "raw"
    stubs_root = out_dir / "search-stubs"
    if not skip_stubs:
        stubs_root.mkdir(parents=True, exist_ok=True)

    containers = catalog["containers"]
    for idx, rec in enumerate(raw_records):
        rel = rec["path"]
        dest_raw = raw_root / rel
        dest_raw.parent.mkdir(parents=True, exist_ok=True)
        dest_raw.write_bytes(rec["rawBytes"])

        if not skip_stubs:
            row = catalog["rows"][idx]
            stub_path = stubs_root / f"{idx}.html"
            esc_rel = html.escape(rel)
            esc_tree = html.escape(rec["tree"])
            esc_name = html.escape(rec["name"])
            esc_mod = html.escape(rec["module"])
            esc_cont = html.escape(containers[row[8]])
            esc_code = html.escape(rec["text"])
            stub_html = (
                "<!doctype html><html lang='en'><head><meta charset='utf-8'>"
                f"<title>{esc_name} ({esc_tree})</title></head><body>"
                f"<main data-pagefind-body data-pagefind-filter='tree:{esc_tree}'>"
                f"<span data-pagefind-meta='id'>{idx}</span>"
                f"<span data-pagefind-meta='path'>{esc_rel}</span>"
                f"<h1>{esc_name}</h1>"
                f"<p>{esc_mod} {esc_cont} {esc_rel}</p>"
                f"<pre>{esc_code}</pre></main></body></html>"
            )
            stub_path.write_text(stub_html, encoding="utf-8")

    data_dir = out_dir / "data"
    data_dir.mkdir(parents=True, exist_ok=True)
    catalog_json = json.dumps(catalog, separators=(",", ":"))
    (data_dir / "catalog.json").write_text(catalog_json, encoding="utf-8")
    # Flat list of real script paths. The search-counting Worker checks hits
    # against it so only scripts that exist can be counted.
    path_idx = catalog["fields"].index("path")
    (data_dir / "paths.json").write_text(
        json.dumps([row[path_idx] for row in catalog["rows"]], separators=(",", ":")),
        encoding="utf-8",
    )

    site_src = repo_root / "site"
    if site_src.is_dir():
        for asset in site_src.iterdir():
            if asset.is_file() and not asset.name.endswith(".test.mjs"):
                shutil.copy2(asset, out_dir / asset.name)
        vendor = site_src / "vendor"
        if vendor.is_dir():
            shutil.copytree(vendor, out_dir / "vendor", dirs_exist_ok=True)

    return len(catalog_json.encode("utf-8"))


def build_site(
    repo_root: Path,
    out_dir: Path,
    skip_stubs: bool = False,
    github_repo: str = "",
    branch: str = "",
) -> dict:
    t0 = time.monotonic()
    repo_root = repo_root.resolve()
    out_dir = out_dir.resolve()
    refs = load_manifest(repo_root)
    raw_records = scan_corpus(repo_root)
    resolved_repo = github_repo.strip() or detect_repo_slug(repo_root)
    resolved_branch = branch.strip() or detect_branch()
    catalog, stats = index_corpus(
        raw_records, refs, repo_slug=resolved_repo, branch=resolved_branch
    )
    stats["catalogBytes"] = emit_site(
        out_dir, repo_root, raw_records, catalog, skip_stubs=skip_stubs
    )
    stats["elapsedSec"] = round(time.monotonic() - t0, 2)
    return stats


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", type=Path, default=Path("."))
    parser.add_argument("--out", type=Path, default=Path("_site"))
    parser.add_argument(
        "--skip-stubs",
        action="store_true",
        help="Skip generating Pagefind HTML stubs (faster for tests)",
    )
    parser.add_argument(
        "--github-repo",
        default="",
        help="Override owner/repo slug written to catalog.json",
    )
    parser.add_argument(
        "--branch",
        default="",
        help="Override default branch written to catalog.json",
    )
    args = parser.parse_args(argv)
    stats = build_site(
        args.repo,
        args.out,
        skip_stubs=args.skip_stubs,
        github_repo=args.github_repo,
        branch=args.branch,
    )
    print(json.dumps(stats, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
