"""Maps a module directory name to the planet (or ship) it belongs to.

Used by build_site.py so the Script Explorer can filter and sort by planet.
K1 module names end in a location code (`..._tar_m03aa`, `..._danm13`); TSL
names start with one (`101PER_...`). Anything that isn't tied to a location
(scripts.bif, global.rim, Override, ...) is "Shared".
"""

from __future__ import annotations

import re

SHARED = "Shared (engine and includes)"
OTHER = "Other"

K1_CODES = {
    "end": "Endar Spire",
    "tar": "Taris",
    "ebo": "Ebon Hawk",
    "dan": "Dantooine",
    "tat": "Tatooine",
    "kas": "Kashyyyk",
    "man": "Manaan",
    "kor": "Korriban",
    "korr": "Korriban",
    "lev": "Leviathan",
    "unk": "Lehon",
    "sta": "Star Forge",
    "liv": "Yavin Station",
}

TSL_CODES = {
    "EBO": "Ebon Hawk",
    "PER": "Peragus",
    "HAR": "Harbinger",
    "TEL": "Telos",
    "NAR": "Nar Shaddaa",
    "DXN": "Dxun",
    "ONM": "Onderon",
    "OND": "Onderon",
    "NIH": "Ravager",
    "DAN": "Dantooine",
    "KOR": "Korriban",
    "MAL": "Malachor V",
    "COR": "Coruscant",
}

# K1 STUNT_* cutscene modules carry no code, only words in the name.
STUNT_WORDS = [
    ("Dodonna_Flagship", "Space battle"),
    ("Ebon_Hawk", "Ebon Hawk"),
    ("Leviathan", "Leviathan"),
    ("Star_Forge", "Star Forge"),
    ("Lehon", "Lehon"),
    ("Rakatan_Temple", "Lehon"),
]

# Display order: K1 story order, then the extra TSL locations, then the rest.
ORDER = [
    "Endar Spire", "Taris", "Ebon Hawk", "Dantooine", "Tatooine", "Kashyyyk", "Manaan",
    "Korriban", "Leviathan", "Lehon", "Star Forge", "Yavin Station", "Peragus", "Harbinger", "Telos",
    "Nar Shaddaa", "Dxun", "Onderon", "Ravager", "Malachor V", "Coruscant",
    "Space battle", OTHER, SHARED,
]

_K1_SUFFIX = re.compile(r"_([a-z]{3,4}?)m?_?m?\d+[a-z]*$")
_TSL_PREFIX = re.compile(r"^\d{3}([A-Z]{3})_")
_SHARED_NAMES = {"scripts.bif", "global.rim", "miniglobal.rim", "scripts", "override"}


def planet_for_module(module: str) -> str:
    if module.lower() in _SHARED_NAMES:
        return SHARED
    m = _TSL_PREFIX.match(module)
    if m:
        return TSL_CODES.get(m.group(1), OTHER)
    if module.startswith("STUNT_"):
        for word, planet in STUNT_WORDS:
            if word in module:
                return planet
        return OTHER
    m = _K1_SUFFIX.search(module)
    if m and m.group(1) in K1_CODES:
        return K1_CODES[m.group(1)]
    for word, planet in STUNT_WORDS:
        if word in module:
            return planet
    return OTHER


def planet_table(modules: list[str]) -> tuple[list[str], list[int]]:
    """Returns (planet names in display order, planet index for each module)."""
    per_module = [planet_for_module(m) for m in modules]
    present = set(per_module)
    names = [p for p in ORDER if p in present] + sorted(present - set(ORDER))
    index = {p: i for i, p in enumerate(names)}
    return names, [index[p] for p in per_module]
