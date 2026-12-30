"""Unit tests for compiler table provisioning in tools/fetch_nwscript.py."""

from pathlib import Path
import tempfile
import unittest

import fetch_nwscript


class FetchNwscriptTests(unittest.TestCase):
    def test_fetch_tables_rejects_bad_digest_without_network(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            with self.assertRaisesRegex(ValueError, "SHA-256 mismatch"):
                fetch_nwscript.fetch_tables(Path(td), downloader=lambda _url: b"bad")

    def test_prepare_compiler_tables_derives_conversation_and_historical_profiles(self) -> None:
        cached = Path("/var/tmp/odynss-tables")
        if not (cached / "K1.nss").is_file() or not (cached / "TSL.nss").is_file():
            self.skipTest("Cached /var/tmp/odynss-tables not present")
        with tempfile.TemporaryDirectory() as td:
            out = Path(td)
            tables = fetch_nwscript.prepare_compiler_tables(out, prepared=cached)
            k1_names = [p.stem for p in tables["K1"]]
            tsl_names = [p.stem for p in tables["TSL"]]
            self.assertEqual(k1_names[0], "K1")
            self.assertIn("conversation-11", k1_names)
            self.assertIn("conversation-5", k1_names)
            self.assertIn("early-pazaak", k1_names)
            self.assertIn("party-object", k1_names)
            self.assertEqual(tsl_names, ["TSL", "bark", "alignment"])

            conv11 = (out / "conversation-11.nss").read_text(encoding="latin1")
            self.assertNotIn("int bUseLeader = FALSE", conv11)
            conv5 = (out / "conversation-5.nss").read_text(encoding="latin1")
            self.assertNotIn('sNameObjectToIgnore1 = ""', conv5)


if __name__ == "__main__":
    unittest.main()
