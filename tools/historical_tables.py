"""Derive historical compiler tables without downloading extra NSS files."""

PROFILES = {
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


def historical_tables(directory, game, stock):
    stock_lines = stock.read_text(encoding="latin1").splitlines()
    for profile, replacements in PROFILES.get(game, {}).items():
        for declaration in replacements:
            if stock_lines.count(declaration) != 1:
                raise ValueError(f"Expected one NWScript declaration for {profile}: {declaration}")
        table = directory / f"{profile}.nss"
        table.write_text(
            "\n".join(replacements.get(line, line) for line in stock_lines) + "\n",
            encoding="latin1",
        )
        yield table
