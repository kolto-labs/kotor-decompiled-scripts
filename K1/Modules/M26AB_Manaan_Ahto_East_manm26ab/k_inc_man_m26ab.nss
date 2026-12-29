// Reconstructed Ahto East subset of the Manaan helpers.
// The original include name and boundaries are unknown.

#include "k_inc_man_arrest"

void PlaceNPC(string sTag)
{
    if(!GetIsObjectValid(GetObjectByTag(sTag)))
    {
        CreateObject(OBJECT_TYPE_CREATURE,sTag,GetLocation(GetObjectByTag("POST_" + sTag)));
    }
}

void SetPlayerLostLastRaceGlobal(int bValue)
{
    if (bValue == TRUE || bValue == FALSE)
    {
        SetGlobalBoolean("man_PlayerLostLast", bValue);
    }
    return;
}

int GetManaanRaceStateGlobal()
{
    return GetGlobalNumber("man_ManaanRaceState");
}

void SetManaanRaceStateGlobal(int bValue)
{
    SetGlobalNumber("man_ManaanRaceState", bValue);

    return;
}

void SetQueedleStateGlobal(int bValue)
{
    SetGlobalNumber("tat_QueedleState", bValue);

    return;
}

int GetQueedleUpgradeGlobal()
{
    return GetGlobalBoolean("man_QueedleUpgrade");
}

void SetHuktaMadGlobal(int bValue)
{
    if (bValue == TRUE || bValue == FALSE)
    {
        SetGlobalBoolean("man_HuktaMad", bValue);
    }
    return;
}

void SetPlayerNotPaidLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_01 for Race Coordinator in the area man_26ab.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(GetObjectByTag("man26_swpreg"), SW_PLOT_BOOLEAN_01, bValue);
    }
}

int HasNeverTriggered()
{
    int bReturn;
    if(UT_GetPlotBooleanFlag(OBJECT_SELF,SW_PLOT_BOOLEAN_10) == FALSE)
    {
        bReturn = TRUE;
        UT_SetPlotBooleanFlag(OBJECT_SELF,SW_PLOT_BOOLEAN_10,TRUE);
    }
    return bReturn;
}

void SetOpponent(int nOpponent)
{
    SetGlobalNumber("MAN_SWOOP_OPP",nOpponent);
}

int GetOpponent()
{
    return GetGlobalNumber("MAN_SWOOP_OPP");
}

void SetTokenRaceTime(int nToken, int nRacerTime)
{
    // calculate the time components
    int nMinutes = nRacerTime/6000;
    int nSeconds = (nRacerTime - (nMinutes * 6000)) / 100;
    int nFractions =  nRacerTime - ((nMinutes * 6000) + (nSeconds * 100));

    //building the time string
    string sTime = IntToString(nMinutes) + ":";
    if (nSeconds < 10)
    {
        sTime = sTime + "0";
    }
    sTime = sTime + IntToString(nSeconds) + ":";
    if(nFractions < 10)
    {
        sTime = sTime + "0";
    }
    sTime = sTime + IntToString(nFractions);
    SetCustomToken(nToken,sTime);

}

void InitiateSitters()
{
    int nNth = 0;
    object oPlaceable = GetObjectByTag("man_drinking",nNth);
    while (GetIsObjectValid(oPlaceable))
    {
        AssignCommand(oPlaceable,ActionPlayAnimation(ANIMATION_PLACEABLE_ANIMLOOP02));
        nNth++;
        oPlaceable = GetObjectByTag("man_drinking",nNth);
    }
    nNth = 0;
    oPlaceable = GetObjectByTag("man_cards",nNth);
    while (GetIsObjectValid(oPlaceable))
    {
        AssignCommand(oPlaceable,ActionPlayAnimation(ANIMATION_PLACEABLE_ANIMLOOP03));
        nNth++;
        oPlaceable = GetObjectByTag("man_cards",nNth);
    }
    nNth = 0;
    oPlaceable = GetObjectByTag("man_sitting",nNth);
    while (GetIsObjectValid(oPlaceable))
    {
        AssignCommand(oPlaceable,ActionPlayAnimation(ANIMATION_PLACEABLE_ANIMLOOP01));
        nNth++;
        oPlaceable = GetObjectByTag("man_sitting",nNth);
    }
}
