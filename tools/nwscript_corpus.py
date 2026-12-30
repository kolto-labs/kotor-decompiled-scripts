"""Shared NWScript corpus layout, lexical inspection, and manifest validation."""

from __future__ import annotations

import csv
import io
from pathlib import Path
import re

MANIFEST = Path("tools/bytecode/references.tsv")
STANDALONE = Path("tools/bytecode/standalone")
GLOBALS = {
    "K1": Path("K1/Data/scripts.bif"),
    "TSL": Path("TSL/Vanilla/Data/Scripts"),
}
TREES = [
    ("K1", "K1/Data"),
    ("K1", "K1/Modules"),
    ("K1", "K1/Rims"),
    ("TSL", "TSL/Vanilla"),
    ("TSL", "TSL/Aspyr"),
    ("TSL", "TSL/TSLRCM"),
]
FALLBACK_INCLUDE_DIRS = {
    "K1": [str(GLOBALS["K1"])],
    "TSL": [str(GLOBALS["TSL"])],
}

COMMENTS = re.compile(r'"(?:\\.|[^"\\])*"|//[^\r\n]*|/\*[\s\S]*?\*/')
COMMENTS_BYTES = re.compile(rb'"(?:\\.|[^"\\])*"|/\*[\s\S]*?\*/|//[^\r\n]*')
INCLUDE = re.compile(r'(?mi)^[ \t]*#[ \t]*include[ \t]+"([^"\r\n]+)"')
ENTRY = re.compile(r"\b(?:void\s+main|int\s+StartingConditional)\s*\([^)]*\)\s*\{")
CONTAINER_RE = re.compile(r"[a-zA-Z0-9_]+\.(bif|rim|erf|mod)")
SHA256_RE = re.compile(r"[0-9a-f]{64}")


def game_for_path(path: Path) -> str | None:
    if path.parts and path.parts[0] == "K1":
        return "K1"
    if path.parts[:2] == ("TSL", "Vanilla"):
        return "TSL"
    return None


def strip_comments(source: str, keep_strings: bool = True) -> str:
    def repl(match: re.Match[str]) -> str:
        text = match.group(0)
        if keep_strings and text.startswith('"'):
            return text
        return " "

    return COMMENTS.sub(repl, source)


def strip_comments_bytes(raw: bytes) -> bytes:
    return COMMENTS_BYTES.sub(
        lambda m: m[0] if m[0].startswith(b'"') else b" ", raw
    )


def extract_includes(source: str) -> list[str]:
    """Return lowercased include stems from comment-stripped NWScript source."""
    code = strip_comments(source, keep_strings=True)
    return [
        Path(name.replace("\\", "/")).name.lower().removesuffix(".nss")
        for name in INCLUDE.findall(code)
    ]


def has_entry_point(source: str) -> bool:
    """Return True when source defines void main() or int StartingConditional()."""
    return ENTRY.search(strip_comments(source, keep_strings=False)) is not None


def parse_manifest(data: str) -> dict[Path, tuple[str, str]]:
    rows: dict[Path, tuple[str, str]] = {}
    for row in csv.DictReader(io.StringIO(data), delimiter="\t"):
        path = Path(row["source"])
        if (
            not game_for_path(path)
            or path.suffix != ".nss"
            or ".." in path.parts
            or not CONTAINER_RE.fullmatch(row["container"])
            or not SHA256_RE.fullmatch(row["sha256"])
            or path in rows
        ):
            raise ValueError(f"Invalid or duplicate reference row: {path}")
        rows[path] = (row["container"], row["sha256"])
    if not rows:
        raise ValueError("Reference manifest is empty")
    return rows


def load_manifest(repo_root: Path) -> dict[Path, tuple[str, str]]:
    manifest_path = repo_root / MANIFEST
    if not manifest_path.is_file():
        return {}
    return parse_manifest(manifest_path.read_text(encoding="utf-8"))
