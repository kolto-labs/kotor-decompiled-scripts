#!/usr/bin/env python3
"""Unit tests for tools/build_site.py."""

import json
from pathlib import Path
import tempfile
import unittest

from build_site import build_site, index_corpus, scan_corpus


def write_file(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="latin1")


class BuildSiteTests(unittest.TestCase):
    def test_dependencies_clones_samename_and_similarity(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            repo = Path(td) / "repo"
            out = Path(td) / "out"

            # Shared K1 headers (with an intentional cycle test between h_a and h_b)
            write_file(
                repo / "K1/Data/scripts.bif/h_a.nss",
                '#include "h_b"\nvoid HelperA() { DelayCommand(1.0, ActionWait(1.0)); }\n',
            )
            write_file(
                repo / "K1/Data/scripts.bif/h_b.nss",
                '#include "h_a"\nvoid HelperB() { ActionWait(1.0); }\n',
            )

            # Two scripts with identical normalized source (exact clones, same name)
            clone_src = (
                '#include "h_a"\n'
                "void main() {\n"
                '\tobject o = GetObjectByTag("door_01");\n'
                '\tAssignCommand(o, ActionOpenDoor(o));\n'
                '\tSetGlobalNumber("PLOT_DOOR", 1);\n'
                '\tPlaySound("al_door_open");\n'
                "}\n"
            )
            write_file(repo / "K1/Modules/m01/s_door.nss", clone_src)
            write_file(repo / "K1/Modules/m02/s_door.nss", clone_src.replace("\n", "\r\n"))

            # Similar script (shares almost all calls/strings, different name & one extra call)
            sim_src = (
                '#include "h_a"\n'
                "void main() {\n"
                '\tobject o = GetObjectByTag("door_01");\n'
                '\tAssignCommand(o, ActionOpenDoor(o));\n'
                '\tSetGlobalNumber("PLOT_DOOR", 1);\n'
                '\tPlaySound("al_door_open");\n'
                '\tSetLocked(o, 0);\n'
                "}\n"
            )
            write_file(repo / "K1/Modules/m03/s_door_unlock.nss", sim_src)

            # Unrelated script
            write_file(
                repo / "K1/Modules/m04/s_unrelated.nss",
                'void main() { GiveGoldToCreature(GetFirstPC(), 42); }\n',
            )

            # Manifest row for m01/s_door.nss
            write_file(
                repo / "tools/bytecode/references.tsv",
                "source\tcontainer\tsha256\n"
                f"K1/Modules/m01/s_door.nss\tm01_s.rim\t{'a' * 64}\n",
            )

            # Minimal frontend asset check
            write_file(repo / "site/index.html", "<!doctype html><title>Test</title>")
            write_file(repo / "site/vendor/lib/chunks/a.js", "export {};")

            stats = build_site(repo, out, skip_stubs=False)
            self.assertEqual(stats["scripts"], 6)
            self.assertTrue((out / "index.html").is_file())
            self.assertTrue((out / "vendor/lib/chunks/a.js").is_file())
            self.assertTrue((out / "raw/K1/Modules/m01/s_door.nss").is_file())
            self.assertTrue((out / "search-stubs/0.html").is_file())

            catalog = json.loads((out / "data/catalog.json").read_text(encoding="utf-8"))
            by_path = {row[4]: row for row in catalog["rows"]}

            ha = by_path["K1/Data/scripts.bif/h_a.nss"]
            hb = by_path["K1/Data/scripts.bif/h_b.nss"]
            d1 = by_path["K1/Modules/m01/s_door.nss"]
            d2 = by_path["K1/Modules/m02/s_door.nss"]
            du = by_path["K1/Modules/m03/s_door_unlock.nss"]
            un = by_path["K1/Modules/m04/s_unrelated.nss"]

            # Headers flagged correctly and cycle edges preserved
            self.assertEqual(ha[7], 1)
            self.assertEqual(d1[7], 0)
            self.assertIn(hb[0], ha[11])
            self.assertIn(ha[0], hb[11])
            self.assertIn(d1[0], ha[12])
            self.assertEqual(catalog["containers"][d1[8]], "m01_s.rim")
            self.assertEqual(d1[9], "a" * 64)

            # Cross-location & normalized clone grouping
            self.assertIn(d2[0], d1[13])  # sameName
            self.assertIn(d2[0], d1[14])  # clones despite CRLF vs LF

            # Similarity: s_door_unlock matches s_door, excludes clones, ignores unrelated
            sim_ids_d1 = [item[0] for item in d1[15]]
            self.assertIn(du[0], sim_ids_d1)
            self.assertNotIn(d2[0], sim_ids_d1)
            self.assertNotIn(un[0], sim_ids_d1)

    def test_catalog_maps_modules_to_planets(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            repo = Path(td) / "repo"
            write_file(repo / "K1/Data/scripts.bif/h_a.nss", "void HA() {}\n")
            write_file(repo / "K1/Modules/M03AA_Taris_Lower_City_tar_m03aa/k_ptar_x.nss", "void main() {}\n")
            write_file(repo / "TSL/Vanilla/Modules/101PER_Peragus_Administration_Level/a_x.nss", "void main() {}\n")
            catalog, _ = index_corpus(scan_corpus(repo), {})
            names = [catalog["planets"][i] for i in catalog["modulePlanet"]]
            by_module = dict(zip(catalog["modules"], names))
            self.assertEqual(by_module["scripts.bif"], "Shared (engine and includes)")
            self.assertEqual(by_module["M03AA_Taris_Lower_City_tar_m03aa"], "Taris")
            self.assertEqual(by_module["101PER_Peragus_Administration_Level"], "Peragus")

    def test_repo_and_branch_metadata(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            repo = Path(td) / "repo"
            out = Path(td) / "out"
            write_file(repo / "K1/Modules/m01/s_test.nss", "void main() {}\n")
            build_site(
                repo,
                out,
                skip_stubs=True,
                github_repo="fork-owner/kotor-decompiled-scripts",
                branch="dev",
            )
            catalog = json.loads((out / "data/catalog.json").read_text(encoding="utf-8"))
            self.assertEqual(catalog["repo"], "fork-owner/kotor-decompiled-scripts")
            self.assertEqual(catalog["branch"], "dev")

    def test_include_precedence_in_process(self) -> None:
        def rec(game: str, tree_idx: int, tree: str, parent: str, name: str, text: str) -> dict:
            raw = text.encode("latin1")
            return {
                "game": game,
                "treeIdx": tree_idx,
                "tree": tree,
                "module": parent.split("/")[-1],
                "parentRel": parent,
                "name": name,
                "stemLower": name.removesuffix(".nss").lower(),
                "path": f"{parent}/{name}",
                "rawBytes": raw,
                "text": text,
            }

        records = [
            rec("TSL", 5, "TSL/TSLRCM", "TSL/TSLRCM/Modules/m01", "caller.nss", '#include "k_shared"\nvoid main() {}'),
            rec("TSL", 5, "TSL/TSLRCM", "TSL/TSLRCM/Override", "k_shared.nss", "int x = 1;"),
            rec("TSL", 3, "TSL/Vanilla", "TSL/Vanilla/Data/Scripts", "k_shared.nss", "int x = 2;"),
        ]
        catalog, _stats = index_corpus(records, {})
        by_path = {row[4]: row for row in catalog["rows"]}
        # TSLRCM Override must beat Vanilla Data/Scripts
        caller = by_path["TSL/TSLRCM/Modules/m01/caller.nss"]
        override = by_path["TSL/TSLRCM/Override/k_shared.nss"]
        vanilla = by_path["TSL/Vanilla/Data/Scripts/k_shared.nss"]
        self.assertEqual(caller[11], [override[0]])
        self.assertNotIn(vanilla[0], caller[11])


if __name__ == "__main__":
    unittest.main()
