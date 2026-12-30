"""Unit tests for tools/nwscript_corpus.py."""

from pathlib import Path
import tempfile
import unittest

from nwscript_corpus import (
    extract_includes,
    game_for_path,
    has_entry_point,
    load_manifest,
    parse_manifest,
    strip_comments,
    strip_comments_bytes,
)


class NwscriptCorpusTests(unittest.TestCase):
    def test_game_for_path(self) -> None:
        self.assertEqual(game_for_path(Path("K1/Data/scripts.bif/a.nss")), "K1")
        self.assertEqual(game_for_path(Path("TSL/Vanilla/Modules/m/a.nss")), "TSL")
        self.assertIsNone(game_for_path(Path("TSL/TSLRCM/Modules/m/a.nss")))
        self.assertIsNone(game_for_path(Path("TSL/Aspyr/Modules/m/a.nss")))

    def test_strip_comments_preserves_strings_when_requested(self) -> None:
        src = 'string s = "// not comment"; // real\n/* block */ int x = 1;'
        kept = strip_comments(src, keep_strings=True)
        self.assertIn('"// not comment"', kept)
        self.assertNotIn("// real", kept)
        self.assertNotIn("block", kept)
        dropped = strip_comments(src, keep_strings=False)
        self.assertNotIn("// not comment", dropped)
        b_kept = strip_comments_bytes(src.encode("utf-8"))
        self.assertIn(b'"// not comment"', b_kept)
        self.assertNotIn(b"block", b_kept)

    def test_extract_includes_normalizes_and_ignores_comments(self) -> None:
        src = (
            '// #include "ignored"\n'
            '/* #include "also_ignored" */\n'
            '#include "dir\\\\K_INC_Foo.NSS"\n'
            '  #include "bar"\n'
        )
        self.assertEqual(extract_includes(src), ["k_inc_foo", "bar"])

    def test_has_entry_point(self) -> None:
        self.assertTrue(has_entry_point("void main() { return; }"))
        self.assertTrue(has_entry_point("int StartingConditional() { return 1; }"))
        self.assertFalse(has_entry_point("void main();"))
        self.assertFalse(has_entry_point("// void main() {}"))
        self.assertFalse(has_entry_point('string s = "void main() {}";'))

    def test_manifest_validation_and_load(self) -> None:
        prefix = "source\tcontainer\tsha256\n"
        good = f"K1/Modules/m01/s.nss\tm01_s.rim\t{'a' * 64}\n"
        parsed = parse_manifest(prefix + good)
        self.assertEqual(parsed[Path("K1/Modules/m01/s.nss")], ("m01_s.rim", "a" * 64))
        with self.assertRaisesRegex(ValueError, "duplicate"):
            parse_manifest(prefix + good + good)
        with self.assertRaisesRegex(ValueError, "empty"):
            parse_manifest(prefix)
        with self.assertRaisesRegex(ValueError, "Invalid"):
            parse_manifest(prefix + f"K1/../bad.nss\tm01_s.rim\t{'a' * 64}\n")

        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            self.assertEqual(load_manifest(root), {})
            p = root / "tools/bytecode/references.tsv"
            p.parent.mkdir(parents=True)
            p.write_text(prefix + good, encoding="utf-8")
            self.assertEqual(len(load_manifest(root)), 1)


if __name__ == "__main__":
    unittest.main()
