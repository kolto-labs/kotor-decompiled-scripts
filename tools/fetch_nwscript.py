"""Fetch the pinned NWScript declarations used by the bytecode checker."""

import argparse
import hashlib
from http.client import IncompleteRead
from pathlib import Path
import re
import sys
import time
from urllib.error import HTTPError, URLError
from urllib.request import urlopen

SOURCE = (
    "https://raw.githubusercontent.com/KotORPublicDomain/DeNCS/"
    "1f87a47fdb93b19a560d07415b025d415a4905d2/src/main/resources"
)
# Resource filename, upstream SHA-256, and the SHA-256 of the validated CI table.
TABLES = {
    "K1": (
        "k1_nwscript.nss",
        "fa4386a4f6e20df6e4ea6d93d9bd277f4f11b1578cfbed874ec5c7ec8220efcf",
        "108b2b859abf4c63637fc3f7c7c1ae95a3a34cff41f35a470363d33e6b8252e8",
    ),
    "TSL": (
        "tsl_nwscript.nss",
        "653d1affa7566b86a82a14660a53c8a7828c23bb1314793d0851ba9de6b53d18",
        "6594803aa36ccd40a3382b9c48f8e9bc076ceacbf3aa1c4471098aadc11ca946",
    ),
}
COMMENTS = re.compile(rb'"(?:\\.|[^"\\])*"|/\*[\s\S]*?\*/|//[^\r\n]*')


def check_digest(data, expected, label):
    actual = hashlib.sha256(data).hexdigest()
    if actual != expected:
        raise ValueError(
            f"{label} SHA-256 mismatch (expected {expected}, got {actual})"
        )


RETRYABLE_HTTP = frozenset((408, 429, 500, 502, 503, 504))
RETRY_DELAYS = (1, 2, 4)


def download(url):
    for attempt in range(len(RETRY_DELAYS) + 1):
        try:
            with urlopen(url, timeout=30) as response:
                length = response.getheader("Content-Length")
                expected = int(length) if length is not None else None
                if expected is not None and not 0 <= expected <= 1024 * 1024:
                    raise ValueError(f"Invalid or oversized Content-Length: {length}")
                raw = response.read(1024 * 1024)
                if expected is not None and len(raw) < expected:
                    raise IncompleteRead(raw, expected - len(raw))
                return raw
        except HTTPError as exc:
            exc.close()
            if exc.code not in RETRYABLE_HTTP:
                raise
            error = exc
        except (URLError, OSError, IncompleteRead) as exc:
            error = exc
        if attempt == len(RETRY_DELAYS):
            raise error
        delay = RETRY_DELAYS[attempt]
        print(
            f"Download failed for {url} (attempt {attempt + 1}/4): "
            f"{error}; retrying in {delay}s",
            file=sys.stderr,
        )
        time.sleep(delay)


def fetch_tables(directory):
    directory.mkdir(parents=True, exist_ok=True)
    for game, (filename, upstream_digest, table_digest) in TABLES.items():
        raw = download(f"{SOURCE}/{filename}")
        check_digest(raw, upstream_digest, f"{game} download")
        code = COMMENTS.sub(lambda m: m[0] if m[0].startswith(b'"') else b" ", raw)
        code = (
            b"\n".join(line.strip() for line in code.splitlines() if line.strip())
            + b"\n"
        )
        if game == "TSL":
            # Match the signatures in the Steam scripts.bif used by the archive audit.
            for old, retail in (
                (
                    b"void SetAvailableNPCId(int nNPC, object oidNPC);",
                    b"void SetAvailableNPCId(INT nNPC, OBJECT_ID oidNPC);",
                ),
                (
                    b"int GetBonusForcePoints( object oCreature );",
                    b"void GetBonusForcePoints( object oCreature );",
                ),
            ):
                if code.count(b"\n" + old + b"\n") != 1:
                    raise ValueError(f"Unexpected TSL declaration: {old!r}")
                code = code.replace(b"\n" + old + b"\n", b"\n" + retail + b"\n")
        check_digest(code, table_digest, f"{game} compiler table")
        (directory / f"{game}.nss").write_bytes(code)


def verified_tables(directory):
    paths = {}
    for game, (_, _, table_digest) in TABLES.items():
        table = directory / f"{game}.nss"
        check_digest(table.read_bytes(), table_digest, f"{game} compiler table")
        paths[game] = table
    return paths


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    try:
        fetch_tables(parser.parse_args().directory)
    except (OSError, ValueError, IncompleteRead) as exc:
        parser.exit(1, f"Could not prepare NWScript declarations: {exc}\n")
