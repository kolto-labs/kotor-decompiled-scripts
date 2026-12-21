"""Derive historical compiler tables without downloading extra NSS files."""

PROFILES = {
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


def historical_tables(directory, game, stock):
    stock_lines = stock.read_text(encoding="latin1").splitlines(keepends=True)
    for profile, replacements in PROFILES.get(game, {}).items():
        for declaration in replacements:
            if stock_lines.count(declaration + "\n") != 1:
                raise ValueError(f"Expected one NWScript declaration for {profile}: {declaration}")
        table = directory / f"{profile}.nss"
        table.write_text(
            "".join(replacements.get(line.rstrip("\n"), line.rstrip("\n")) + "\n"
                    for line in stock_lines),
            encoding="latin1",
        )
        yield table
