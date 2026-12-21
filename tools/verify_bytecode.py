"""Validate changed vanilla NWScript against game archive SHA-256 digests."""

import argparse
from collections import Counter, defaultdict, deque
from concurrent.futures import ThreadPoolExecutor
import csv
import hashlib
import io
import os
from pathlib import Path
import re
import subprocess
import tempfile

from fetch_nwscript import fetch_tables, verified_tables
from historical_tables import historical_tables

GLOBALS = {"K1": Path("K1/Data/scripts.bif"), "TSL": Path("TSL/Vanilla/Data/Scripts")}
MANIFEST = "tools/bytecode/references.tsv"
STANDALONE = Path("tools/bytecode/standalone")
COMMENTS = re.compile(r'"(?:\\.|[^"\\])*"|//[^\r\n]*|/\*[\s\S]*?\*/')
INCLUDE = re.compile(r'(?mi)^[ \t]*#[ \t]*include[ \t]+"([^"\r\n]+)"')
ENTRY = re.compile(r"\b(?:void\s+main|int\s+StartingConditional)\s*\([^)]*\)\s*\{")


def git(*args):
    return subprocess.check_output(["git", *args])


def game(path):
    if path.parts[0] == "K1":
        return "K1"
    if path.parts[:2] == ("TSL", "Vanilla"):
        return "TSL"


def tracked_sources():
    return {
        Path(name)
        for name in os.fsdecode(git("ls-files", "-z")).split("\0")
        if name and Path(name).suffix.lower() == ".nss" and game(Path(name))
    }


def standalone_sources(sources, refs):
    """Resolve archived NCS variants whose shared NSS has no entry point."""
    standalone = {}
    for name in os.fsdecode(git("ls-files", "-z", "--", str(STANDALONE))).split("\0"):
        if not name:
            continue
        wrapper = Path(name)
        relative = wrapper.relative_to(STANDALONE)
        if not relative.name.endswith(".entry.nss"):
            raise ValueError(f"Expected an .entry.nss standalone source: {wrapper}")
        original = relative.with_name(relative.name.removesuffix(".entry.nss") + ".nss")
        if original not in refs or original not in sources:
            raise ValueError(f"No manifest-backed shared source for standalone entry: {wrapper}")
        if wrapper.is_symlink() or not wrapper.is_file():
            raise ValueError(f"Expected a regular standalone source: {wrapper}")
        if ENTRY.search(COMMENTS.sub(" ", original.read_text(encoding="latin1"))):
            raise ValueError(f"Standalone source shadows an executable: {original}")
        if not ENTRY.search(COMMENTS.sub(" ", wrapper.read_text(encoding="latin1"))):
            raise ValueError(f"Standalone source has no entry point: {wrapper}")
        standalone[original] = wrapper
    return standalone


def manifest(data):
    rows = {}
    for row in csv.DictReader(io.StringIO(data), delimiter="\t"):
        path = Path(row["source"])
        if (
            not game(path)
            or path.suffix != ".nss"
            or ".." in path.parts
            or not re.fullmatch(r"[a-zA-Z0-9_]+\.(bif|rim|erf|mod)", row["container"])
            or not re.fullmatch(r"[0-9a-f]{64}", row["sha256"])
            or path in rows
        ):
            raise ValueError(f"Invalid or duplicate reference row: {path}")
        rows[path] = (row["container"], row["sha256"])
    if not rows:
        raise ValueError("Reference manifest is empty")
    return rows


def strip_comments(source):
    return COMMENTS.sub(lambda match: match[0] if match[0][0] == '"' else " ", source)


def plan(sources, changed, refs, require_callers):
    """Use file names within the same game for conservative reverse dependencies."""
    reverse = defaultdict(set)
    source_text = {}
    for path in sorted(sources):
        if path.is_symlink() or not path.is_file():
            raise ValueError(f"Expected a regular NSS source: {path}")
        code = strip_comments(path.read_text(encoding="latin1"))
        source_text[path] = code
        for name in INCLUDE.findall(code):
            stem = Path(name.replace("\\", "/")).name.lower().removesuffix(".nss")
            reverse[game(path), stem].add(path)
    affected = set(changed)
    queue = deque(changed if require_callers else [])
    while queue:
        path = queue.popleft()
        callers = reverse[game(path), path.stem.lower()] - affected
        affected.update(callers)
        queue.extend(callers)
    executables, headers = [], []
    for path in sorted(affected):
        if path not in sources:
            if path in refs:
                raise ValueError(f"Archived source was removed: {path}")
        elif ENTRY.search(COMMENTS.sub(" ", source_text[path])):
            if path not in refs:
                raise ValueError(f"No game archive reference for executable: {path}")
            executables.append(path)
        else:
            headers.append(path)
    if require_callers:
        executable_set = set(executables)
        for header in sorted(changed & set(headers)):
            seen = {header}
            pending = deque([header])
            while pending and seen.isdisjoint(executable_set):
                dependency = pending.popleft()
                callers = reverse[game(dependency), dependency.stem.lower()] - seen
                seen.update(callers)
                pending.extend(callers)
            if seen.isdisjoint(executable_set):
                raise ValueError(
                    f"No executable caller available for changed include: {header}"
                )
    return executables, headers


def tables(directory, prepared=None):
    if prepared is None:
        prepared = directory
        fetch_tables(prepared)
    paths = {game_id: [path] for game_id, path in verified_tables(prepared).items()}
    stock = paths["K1"][0].read_text(encoding="latin1")
    declaration = re.search(r"(?m)^void ActionStartConversation\([^\n]+\);$", stock)
    if declaration is None:
        raise ValueError("Expected the K1 ActionStartConversation declaration")
    for profile, suffix in (
        ("conversation-11", ", int bUseLeader = FALSE"),
        ("conversation-5", ', string sNameObjectToIgnore1 = ""'),
    ):
        cut = declaration[0].find(suffix)
        if cut == -1:
            raise ValueError(f"Could not derive declaration profile {profile}")
        table = directory / f"{profile}.nss"
        table.write_text(
            stock[: declaration.start() + cut] + ");" + stock[declaration.end() :],
            encoding="latin1",
        )
        paths["K1"].append(table)
    for game_id, candidates in paths.items():
        candidates.extend(historical_tables(directory, game_id, candidates[0]))
    return paths


def verify(path, reference, compiler, engine_tables, install=None, standalone=None):
    game_id = game(path)
    container, expected = reference
    if install:
        label = "data/" + container if container.endswith(".bif") else container
        ref = subprocess.run(
            [
                "kq",
                "cat",
                "--install",
                install,
                "--from",
                label,
                "--raw",
                path.stem + ".ncs",
            ],
            capture_output=True,
            timeout=180,
        )
        if ref.returncode or not ref.stdout.startswith(b"NCS V1.0"):
            return f"{path}: kq could not read {label}/{path.stem}.ncs", None
        if hashlib.sha256(ref.stdout).hexdigest() != expected:
            return (
                f"{path}: installed reference does not match the manifest ({label})",
                None,
            )
    with tempfile.TemporaryDirectory(prefix="vanilla-ncs-") as tmp:
        output = Path(tmp) / "script.ncs"
        failures = []
        for table in engine_tables[game_id]:
            output.unlink(missing_ok=True)
            result = subprocess.run(
                [
                    compiler,
                    "--restrict-includes",
                    "-c",
                    str(standalone or path),
                    "-g",
                    "1" if game_id == "K1" else "2",
                    "-n",
                    str(table),
                    "-i",
                    str(GLOBALS[game_id]),
                    "-o",
                    str(output),
                ],
                capture_output=True,
                timeout=30,
            )
            if result.returncode or not output.is_file():
                error = (
                    (result.stderr or result.stdout).decode(errors="replace").strip()
                )
                failures.append(f"{table.stem}: compilation failed: {error[:300]!r}")
                continue
            actual = hashlib.sha256(output.read_bytes()).hexdigest()
            if actual == expected:
                return None, table.stem
            failures.append(f"{table.stem}: compiled {actual}")
    return f"{path}: {container}: expected {expected}. " + " | ".join(failures), None


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    scope = parser.add_mutually_exclusive_group(required=True)
    scope.add_argument("--base", help="Git merge base for pull request validation")
    scope.add_argument(
        "--all", action="store_true", help="Audit every paired executable"
    )
    scope.add_argument("--paths", nargs="+", type=Path)
    scope.add_argument(
        "--smoke", action="store_true", help="Check one reference per game"
    )
    parser.add_argument("--compiler", default="odynsscomp")
    parser.add_argument(
        "--nwscript-dir",
        type=Path,
        default=os.environ.get("NWSCRIPT_TABLE_DIR"),
        help="Directory prepared by tools/fetch_nwscript.py (default: fetch into a temporary directory)",
    )
    parser.add_argument("--jobs", type=int, default=min(8, os.cpu_count() or 1))
    parser.add_argument("--k1-install", help="Also check installed K1 archives with kq")
    parser.add_argument(
        "--tsl-install", help="Also check installed TSL archives with kq"
    )
    args = parser.parse_args()
    try:
        refs = manifest(Path(MANIFEST).read_text())
        sources = tracked_sources()
        standalone = standalone_sources(sources, refs)
        changed_standalone = set()
        if args.base:
            changed = {
                Path(p)
                for p in os.fsdecode(
                    git("diff", "--name-only", "--no-renames", "-z", args.base, "--")
                ).split("\0")
                if p
            }
            standalone_paths = set(standalone.values())
            removed = {
                path for path in changed
                if path.is_relative_to(STANDALONE) and path not in standalone_paths
            }
            if removed:
                raise ValueError(f"Standalone source was removed: {min(removed)}")
            changed_standalone = {source for source, path in standalone.items() if path in changed}
            binaries = sorted(
                p for p in changed if p.suffix.lower() == ".ncs" and p.exists()
            )
            if binaries:
                raise ValueError(
                    f"Keep NCS binaries out of the repository: {binaries[0]}"
                )
            if Path(MANIFEST) in changed:
                if git("ls-tree", args.base, "--", MANIFEST):
                    baseline = manifest(git("show", f"{args.base}:{MANIFEST}").decode())
                    altered = next(
                        (p for p in baseline if refs.get(p) != baseline[p]), None
                    )
                    if altered:
                        raise ValueError(
                            f"Existing archive reference changed: {altered}"
                        )
                    changed.update(refs.keys() - baseline.keys())
            changed = {p for p in changed if p.suffix.lower() == ".nss" and game(p)}
            for path in sorted(changed & refs.keys() & sources):
                old = subprocess.run(
                    ["git", "show", f"{args.base}:{path.as_posix()}"],
                    capture_output=True,
                )
                if (
                    old.returncode == 0
                    and ENTRY.search(COMMENTS.sub(" ", old.stdout.decode("latin1")))
                    and not ENTRY.search(
                        COMMENTS.sub(" ", path.read_text(encoding="latin1"))
                    )
                ):
                    raise ValueError(
                        f"Archived executable lost its entry point: {path}"
                    )
        elif args.all:
            changed = refs.keys()
        elif args.smoke:
            changed = {
                Path("K1/Data/scripts.bif/01_test.nss"),
                Path(
                    "TSL/Vanilla/Modules/001EBO_Ebon_Hawk_(prologue_interior)/a_3cfd_end.nss"
                ),
            }
        else:
            changed = set(args.paths)
            if changed - sources:
                raise ValueError(f"Unknown vanilla source: {min(changed - sources)}")
        if args.smoke:
            paths, headers = sorted(changed), []
            if changed - sources or changed - refs.keys():
                raise ValueError("A smoke-test source or reference is missing")
        elif changed:
            paths, headers = plan(sources, changed, refs, require_callers=not args.all)
        else:
            paths, headers = [], []
        wrappers = (changed & standalone.keys()) | changed_standalone
        paths = sorted(set(paths) | wrappers)
        for path in sorted(wrappers):
            print(f"Standalone source: {standalone[path]}")
        for path in headers:
            if path in changed and path not in wrappers:
                print(f"Include-only source: {path}")
        installs = {"K1": args.k1_install, "TSL": args.tsl_install}
        with tempfile.TemporaryDirectory(prefix="nwscript-tables-") as temp:
            engine_tables = tables(Path(temp), args.nwscript_dir) if paths else {}
            with ThreadPoolExecutor(max_workers=max(1, min(args.jobs, 32))) as pool:
                results = list(
                    pool.map(
                        lambda path: verify(
                            path,
                            refs[path],
                            args.compiler,
                            engine_tables,
                            installs[game(path)],
                            standalone.get(path),
                        ),
                        paths,
                    )
                )
        failures = [error for error, _ in results if error]
        for profile, count in sorted(
            Counter(profile for _, profile in results if profile).items()
        ):
            print(f"{profile}: {count} exact")
        for error in failures:
            print(error)
        print(
            f"Vanilla bytecode: {len(paths)-len(failures)}/{len(paths)} exact, {len(failures)} failed."
        )
        return bool(failures)
    except (OSError, ValueError, subprocess.SubprocessError) as exc:
        print(f"Validation failed: {exc}")
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
