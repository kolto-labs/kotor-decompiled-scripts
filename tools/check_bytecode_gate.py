"""Exercise the PR change check with an archived K1 reference."""

from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

from verify_bytecode import MANIFEST

ROOT = Path(__file__).resolve().parents[1]
SOURCE = Path("K1/Data/scripts.bif/01_test.nss")


def main(compiler):
    with tempfile.TemporaryDirectory(prefix="bytecode-gate-") as tmp:
        fixture = Path(tmp)

        def git(*args):
            subprocess.run(["git", *args], cwd=fixture, check=True, capture_output=True)

        git("init")
        git("config", "user.name", "Bytecode fixture")
        git("config", "user.email", "fixture@example.invalid")
        manifest = fixture / MANIFEST
        manifest.parent.mkdir(parents=True)
        shutil.copyfile(ROOT / MANIFEST, manifest)
        source = fixture / SOURCE
        source.parent.mkdir(parents=True)
        original = (ROOT / SOURCE).read_bytes()
        source.write_bytes(original)
        git("add", "--all")
        git("commit", "-m", "Track the vanilla fixture")

        cmd = [
            sys.executable,
            "-B",
            str(ROOT / "tools/verify_bytecode.py"),
            "--base",
            "HEAD",
            "--compiler",
            compiler,
        ]
        for data, status, diagnostic in (
            (original + b"\n// Comment-only edit\n", 0, "1/1 exact"),
            (b'void main() { PrintString("Changed bytecode"); }\n', 1, "compiled"),
        ):
            source.write_bytes(data)
            result = subprocess.run(cmd, cwd=fixture, capture_output=True, text=True)
            print(result.stdout, end="")
            if result.returncode != status or diagnostic not in result.stdout:
                raise SystemExit(result.stderr or "Unexpected bytecode gate result")


if __name__ == "__main__":
    main(str(Path(sys.argv[1]).resolve(strict=True)))
