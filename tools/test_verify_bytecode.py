import hashlib
from pathlib import Path
import subprocess
import tempfile
import unittest

from verify_bytecode import MANIFEST, manifest, plan, resolve_pr_changes, verify


def _proc(stdout=b"", stderr=b"", returncode=0):
    return subprocess.CompletedProcess([], returncode, stdout=stdout, stderr=stderr)


class PlanningTests(unittest.TestCase):
    def test_transitive_includes_are_game_scoped_and_deletions_are_seen(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            header = Path("K1/Data/scripts.bif/shared.nss")
            wrapper = Path("K1/Data/scripts.bif/wrapper.nss")
            entry = Path("K1/Modules/Room/caller.nss")
            sequel = Path("TSL/Vanilla/Modules/Room/caller.nss")
            for file, text in {
                wrapper: '#include "shared.nss"',
                entry: '#include "wrapper"\nvoid main() {}',
                sequel: '#include "shared"\nvoid main() {}',
            }.items():
                full = root / file
                full.parent.mkdir(parents=True, exist_ok=True)
                full.write_text(text)
            self.assertEqual(
                plan({wrapper, entry, sequel}, {header}, {entry: ()}, True, repo_root=root),
                ([entry], [wrapper]),
            )
            (root / wrapper).write_text('// #include "shared.nss"')
            (root / header).write_text("int Value = 1;")
            with self.assertRaisesRegex(ValueError, "No executable caller"):
                plan(
                    {header, wrapper, entry, sequel},
                    {header},
                    {entry: ()},
                    True,
                    repo_root=root,
                )
            with self.assertRaisesRegex(ValueError, "source was removed"):
                plan({wrapper, sequel}, {entry}, {entry: ()}, True, repo_root=root)

    def test_manifest_distinguishes_archive_copies(self):
        prefix = "source\tcontainer\tsha256\n"
        first = f"K1/Modules/First/same.nss\tfirst_s.rim\t{'0'*64}\n"
        second = f"K1/Modules/Second/same.nss\tsecond_s.rim\t{'1'*64}\n"
        self.assertEqual(len(manifest(prefix + first + second)), 2)
        with self.assertRaisesRegex(ValueError, "duplicate"):
            manifest(prefix + first + first)

    def test_resolve_pr_changes_policy_rules(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            entry = Path("K1/Modules/m01/s.nss")
            (root / entry).parent.mkdir(parents=True, exist_ok=True)
            (root / entry).write_text("int helper = 1;\n")
            refs = {entry: ("m01_s.rim", "0" * 64)}

            # Reject committed .ncs binary
            ncs = Path("K1/Modules/m01/s.ncs")
            (root / ncs).write_bytes(b"NCS V1.0")
            with self.assertRaisesRegex(ValueError, "NCS binaries"):
                resolve_pr_changes(
                    "origin/main",
                    refs,
                    {entry},
                    {},
                    repo_root=root,
                    git_runner=lambda _r, *args, check=True: _proc(
                        stdout=f"{ncs.as_posix()}\0".encode() if args[0] == "diff" else b""
                    ),
                )

            # Reject altered manifest digest
            baseline_tsv = f"source\tcontainer\tsha256\n{entry.as_posix()}\tm01_s.rim\t{'1'*64}\n".encode()
            with self.assertRaisesRegex(ValueError, "Existing archive reference changed"):
                resolve_pr_changes(
                    "origin/main",
                    refs,
                    {entry},
                    {},
                    repo_root=root,
                    git_runner=lambda _r, *args, check=True: _proc(
                        stdout=(
                            f"{MANIFEST.as_posix()}\0".encode()
                            if args[0] == "diff"
                            else baseline_tsv
                        )
                    ),
                )

            # Reject archived executable losing its entry point
            with self.assertRaisesRegex(ValueError, "lost its entry point"):
                resolve_pr_changes(
                    "origin/main",
                    refs,
                    {entry},
                    {},
                    repo_root=root,
                    git_runner=lambda _r, *args, check=True: _proc(
                        stdout=(
                            f"{entry.as_posix()}\0".encode()
                            if args[0] == "diff"
                            else b"void main() {}\n"
                        )
                    ),
                )

            # Reject removed standalone source
            removed_sa = Path("tools/bytecode/standalone/K1/Modules/m01/s.entry.nss")
            with self.assertRaisesRegex(ValueError, "Standalone source was removed"):
                resolve_pr_changes(
                    "origin/main",
                    refs,
                    {entry},
                    {},
                    repo_root=root,
                    git_runner=lambda _r, *args, check=True: _proc(
                        stdout=f"{removed_sa.as_posix()}\0".encode() if args[0] == "diff" else b""
                    ),
                )

    def test_verify_kq_checks_and_multi_table_fallback(self):
        payload = b"NCS V1.0exact"
        expected = hashlib.sha256(payload).hexdigest()
        entry = Path("K1/Modules/m01/s.nss")
        tables = {"K1": [Path("K1.nss"), Path("conversation-11.nss")]}

        # kq read failure
        err, prof = verify(
            entry,
            ("m01_s.rim", expected),
            "odynsscomp",
            tables,
            install="/fake",
            kq_runner=lambda _cmd: _proc(stdout=b"", returncode=1),
        )
        self.assertIn("kq could not read", err)
        self.assertIsNone(prof)

        # kq digest mismatch
        err, prof = verify(
            entry,
            ("m01_s.rim", expected),
            "odynsscomp",
            tables,
            install="/fake",
            kq_runner=lambda _cmd: _proc(stdout=b"NCS V1.0wrong", returncode=0),
        )
        self.assertIn("does not match the manifest", err)
        self.assertIsNone(prof)

        # First table fails to compile, second table matches expected SHA-256
        calls = []

        def fake_compiler(cmd):
            table_name = Path(cmd[cmd.index("-n") + 1]).stem
            out_path = Path(cmd[cmd.index("-o") + 1])
            calls.append(table_name)
            if table_name == "K1":
                return _proc(stderr=b"arg mismatch", returncode=1)
            out_path.write_bytes(payload)
            return _proc(returncode=0)

        err, prof = verify(
            entry,
            ("m01_s.rim", expected),
            "odynsscomp",
            tables,
            compiler_runner=fake_compiler,
        )
        self.assertIsNone(err)
        self.assertEqual(prof, "conversation-11")
        self.assertEqual(calls, ["K1", "conversation-11"])


if __name__ == "__main__":
    unittest.main()
