// Reconstructed race timing variant. Only functions reached by the matching scripts are included.
#include "k_inc_utility"
#include "k_inc_generic"
// racer constants
int NONE = 0;
int GARM = 1;
int YUKA = 2;
int ZORIIS = 3;

// race time constants
int GARM_TIME = 2390;
int YUKA_TIME = 2329;
int ZORIIS_TIME = 2251;
string RACE_DEFAULT = GetStringByStrRef(32289);

int GetTatooineRacerGlobal()
{
    return GetGlobalBoolean("tat_SwoopRacer");
}

void SetTatooineRacerGlobal(int bValue)
{
    if (bValue == TRUE || bValue == FALSE)
    {
        SetGlobalBoolean("tat_SwoopRacer", bValue);
    }

    return;
}

int GetLostLastRaceGlobal()
{
    return GetGlobalBoolean("tat_LostLastRace");
}

void SetLostLastRaceGlobal(int bValue)
{
    if (bValue == TRUE || bValue == FALSE)
    {
        SetGlobalBoolean("tat_LostLastRace", bValue);
    }

    return;
}

int GetRaceCompleteGlobal()
{
    return GetGlobalNumber("tat_RaceComplete");
}

void SetRaceCompleteGlobal(int bValue)
{
    SetGlobalNumber("tat_RaceComplete", bValue);

    return;
}

int GetRaceWonNotPaidGlobal()
{
    return GetGlobalBoolean("tat_NotPaid");
}

void SetRaceWonNotPaidGlobal(int bValue)
{
    if (bValue == TRUE || bValue == FALSE)
    {
        SetGlobalBoolean("tat_NotPaid", bValue);
    }

    return;
}

int GetCelisNicoInfoLocal()
{
    // This uses SW_PLOT_BOOLEAN_01 for the area tat_m17ae.

    return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_01);
}

void SetCelisNicoInfoLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_01 for the area tat_m17ae.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_01, bValue);
    }

    return;
}

int GetBulliedNicoLocal()
{
    // This uses SW_PLOT_BOOLEAN_02 for the area tat_m17ae.

    return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_02);
}

void SetBulliedNicoLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_02 for the area tat_m17ae.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_02, bValue);
    }

    return;
}

int GetCelisDealLocal()
{
    // This uses SW_PLOT_BOOLEAN_03 for the area tat_m17ae.

    return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_03);
}

void SetCelisDealLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_03 for the area tat_m17ae.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_03, bValue);
    }

    return;
}

int GetNicoHappyLocal()
{
    // This uses SW_PLOT_BOOLEAN_01 for Nico in the area tat_m17ae.

    return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void SetNicoHappyLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_01 for Nico in the area kas_m17ae.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, bValue);
    }

    return;
}

int GetNicoTalkTimesSubstituteLocal()
{
    // This uses SW_PLOT_BOOLEAN_02 for Nico in the area tat_m17ae.

    return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
}

void SetNicoTalkTimesSubstituteLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_02 for Nico in the area tat_m17ae.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, bValue);
    }

    return;
}

int GetMottaPaidThePlayerLocal()
{
    // This uses SW_PLOT_BOOLEAN_02 for Motta in the area tat_m17ae.

    return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
}

void SetMottaPaidThePlayerLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_02 for Motta in the area tat_m17ae.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, bValue);
    }

    return;
}

int GetGarmNamedLocal()
{
    // This uses SW_PLOT_BOOLEAN_01 for Garm Totryl in the area tat_m17ae.

    return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void SetGarmNamedLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_01 for Garm Totryl in the area tat_m17ae.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, bValue);
    }

    return;
}

int GetYukarNamedLocal()
{
    // This uses SW_PLOT_BOOLEAN_01 for Yuka Rill in the area tat_m17ae.

    return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void SetYukarNamedLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_01 for Yuka Rill in the area tat_m17ae.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, bValue);
    }

    return;
}

int GetYukarMadLocal()
{
    // This uses SW_PLOT_BOOLEAN_02 for Yuka Rill in the area tat_m17ae.

    return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
}

void SetYukarMadLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_02 for Yuka Rill in the area tat_m17ae.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, bValue);
    }

    return;
}

int GetZoriisNamedLocal()
{
    // This uses SW_PLOT_BOOLEAN_01 for Zoriis Bafka in the area tat_m17ae.

    return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void SetZoriisNamedLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_01 for Zoriis Bafka in the area tat_m17ae.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, bValue);
    }

    return;
}

int GetPlayerRacedAtAllGlobal()
// set when yuka talks about power struggle
{
    return GetGlobalBoolean("tat_playerhasraced");
}

void SetPlayerRacedAtAllGlobal(int bValue)
{
    if (bValue == TRUE || bValue == FALSE)
    {
        SetGlobalBoolean("tat_playerhasraced", bValue);
    }
    return;
}

void SetOpponent(int nOpponent)
{
    SetGlobalNumber("TAT_SWOOP_OPP",nOpponent);
}

int GetPlayerAttemptedOfficialRaceGlobal()
{
    return GetGlobalBoolean("tat_oneofficialrace");
}

void SetPlayerAttemptedOfficialRaceGlobal(int bValue)
{
    if (bValue == TRUE || bValue == FALSE)
    {
        SetGlobalBoolean("tat_oneofficialrace", bValue);
    }

    return;
}

int GetPlayerGotFreeRaceGlobal()
{
    return GetGlobalBoolean("tat_freeracegiven");
}

void SetPlayerGotFreeRaceGlobal(int bValue)
{
    if (bValue == TRUE || bValue == FALSE)
    {
        SetGlobalBoolean("tat_freeracegiven", bValue);
    }

    return;
}
