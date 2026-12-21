import os
from pathlib import Path
import tempfile
import unittest

from verify_bytecode import manifest, plan


class PlanningTests(unittest.TestCase):
    def test_transitive_includes_are_game_scoped_and_deletions_are_seen(self):
        with tempfile.TemporaryDirectory() as directory:
            original = Path.cwd()
            try:
                os.chdir(directory)
                header = Path("K1/Data/scripts.bif/shared.nss")
                wrapper = Path("K1/Data/scripts.bif/wrapper.nss")
                entry = Path("K1/Modules/Room/caller.nss")
                sequel = Path("TSL/Vanilla/Modules/Room/caller.nss")
                for file, text in {
                    wrapper: '#include "shared.nss"',
                    entry: '#include "wrapper"\nvoid main() {}',
                    sequel: '#include "shared"\nvoid main() {}',
                }.items():
                    file.parent.mkdir(parents=True, exist_ok=True)
                    file.write_text(text)
                self.assertEqual(
                    plan({wrapper, entry, sequel}, {header}, {entry: ()}, True),
                    ([entry], [wrapper]),
                )
                wrapper.write_text('// #include "shared.nss"')
                header.write_text("int Value = 1;")
                with self.assertRaisesRegex(ValueError, "No executable caller"):
                    plan({header, wrapper, entry, sequel}, {header}, {entry: ()}, True)
                with self.assertRaisesRegex(ValueError, "source was removed"):
                    plan({wrapper, sequel}, {entry}, {entry: ()}, True)
            finally:
                os.chdir(original)

    def test_manifest_distinguishes_archive_copies(self):
        prefix = "source\tcontainer\tsha256\n"
        first = f"K1/Modules/First/same.nss\tfirst_s.rim\t{'0'*64}\n"
        second = f"K1/Modules/Second/same.nss\tsecond_s.rim\t{'1'*64}\n"
        self.assertEqual(len(manifest(prefix + first + second)), 2)
        with self.assertRaisesRegex(ValueError, "duplicate"):
            manifest(prefix + first + first)


if __name__ == "__main__":
    unittest.main()
