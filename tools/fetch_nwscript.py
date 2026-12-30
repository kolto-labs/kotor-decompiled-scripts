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

from nwscript_corpus import strip_comments_bytes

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


def fetch_tables(directory, downloader=download):
    directory.mkdir(parents=True, exist_ok=True)
    for game, (filename, upstream_digest, table_digest) in TABLES.items():
        raw = downloader(f"{SOURCE}/{filename}")
        check_digest(raw, upstream_digest, f"{game} download")
        code = strip_comments_bytes(raw)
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


HISTORICAL_PROFILES = {
    "K1": {
        "early-module": {
            'void StartNewModule(string sModuleName, string sWayPoint="", string sMovie1="", string sMovie2="", string sMovie3="", string sMovie4="", string sMovie5="", string sMovie6="");':
                'void StartNewModule(string sModuleName, string sWayPoint="", string sMovie1="", string sMovie2="");',
        },
        "early-pazaak": {
            'void PlayPazaak(int nOpponentPazaakDeck, string sEndScript, int nMaxWager, int bShowTutorial=FALSE, object oOpponent=OBJECT_INVALID);':
                'void PlayPazaak(int nOpponentPazaakDeck, string sEndScript, int nMaxWager, int bShowTutorial=FALSE);',
        },
        "action-bark": {
            'void ActionBarkString(int strRef);':
                'void ActionBarkString(object oTarget, int strRef);',
        },
        "early-dialog": {
            'int BeginConversation(string sResRef="", object oObjectToDialog=OBJECT_INVALID);':
                'int StartConversation();',
        },
        "credits": {
            'void StartCreditSequence( int bTransparentBackground );':
                'void StartCreditSequence( int bTransparentBackground, string sCredits );',
        },
        "destroy-object": {
            'void DestroyObject(object oDestroy, float fDelay=0.0f, int bNoFade = FALSE, float fDelayUntilFade = 0.0f);':
                'void DestroyObject(object oDestroy, float fDelay=0.0f);',
        },
        "nw-spells": {
            'int ResistForce(object oSource, object oTarget);':
                'int ResistSpell(object oSource, object oTarget);',
            'effect EffectBlasterDeflectionIncrease(int nChange);':
                'int GetIsReactionTypeFriendly(object oTarget, object oSource=OBJECT_SELF);',
            'void YavinHackCloseDoor( object oidDoor );':
                'void YavinHackCloseDoor( object oidDoor );\nint VFX_BEAM_LIGHTNING = 73;\nint VFX_IMP_LIGHTNING_S = 75;\nint SPELL_LIGHTNING_BOLT = 101;\nint METAMAGIC_MAXIMIZE = 4;\nint METAMAGIC_EMPOWER = 1;\nint SAVING_THROW_TYPE_ELECTRICITY = 8;\nint VFX_IMP_MAGIC_RESISTANCE_USE = 250;\nint VFX_IMP_GLOBE_USE = 251;\nint VFX_IMP_SPELL_MANTLE_USE = 254;',
        },
        "endgame": {
            'void EndGame( int nShowEndGameGui=TRUE );':
                'void EndGame();',
        },
        "party-join": {
            'int AddPartyMember(int nNPC, object oCreature);':
                'int AddPartyMember(object oCreature);',
        },
        "party-gui": {
            'void ShowPartySelectionGUI(string sExitScript = "", int nForceNPC1 = -1, int nForceNPC2 = -1);':
                'void ShowPartySelectionGUI(string sExitScript = "");',
        },
        # The two original party calls used slots 569 and 570.
        "party-object": {
            'int MusicBackgroundGetBattleTrack(object oArea);':
                'int AddPartyMember(object oCreature);',
            'int GetHasInventory(object oObject);':
                'int RemovePartyMember(object oCreature);',
            'int AddPartyMember(int nNPC, object oCreature);':
                'int LaterAddPartyMember(int nNPC, object oCreature);',
            'int RemovePartyMember(int nNPC);':
                'int LaterRemovePartyMember(int nNPC);',
        },
    },
    "TSL": {
        "bark": {
            "void BarkString(object oCreature,int strRef, int nBarkX = -1, int nBarkY = -1);":
                "void BarkString(object oCreature,int strRef);",
        },
        "alignment": {
            "void AdjustAlignment(object oSubject, int nAlignment, int nShift, int bDontModifyNPCs = FALSE);":
                "void AdjustAlignment(object oSubject, int nAlignment, int nShift);",
        },
    },
}


def derive_historical_tables(directory, game, stock):
    stock_lines = stock.read_text(encoding="latin1").splitlines()
    for profile, replacements in HISTORICAL_PROFILES.get(game, {}).items():
        for declaration in replacements:
            if stock_lines.count(declaration) != 1:
                raise ValueError(
                    f"Expected one NWScript declaration for {profile}: {declaration}"
                )
        table = directory / f"{profile}.nss"
        table.write_text(
            "\n".join(replacements.get(line, line) for line in stock_lines) + "\n",
            encoding="latin1",
        )
        yield table


def prepare_compiler_tables(directory, prepared=None, downloader=download):
    """Prepare stock and derived historical compiler tables for K1 and TSL."""
    if prepared is None:
        prepared = directory
        fetch_tables(prepared, downloader=downloader)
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
        candidates.extend(derive_historical_tables(directory, game_id, candidates[0]))
    return paths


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
