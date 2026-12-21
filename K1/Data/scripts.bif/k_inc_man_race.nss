// Earlier race-area helpers recovered from the Manaan callers.

#include "k_inc_man_old"

void SetPlayerLostLastRaceGlobal(int bValue)
{
    if (bValue == TRUE || bValue == FALSE)
    {
        SetGlobalBoolean("man_PlayerLostLast", bValue);
    }
    return;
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

//This global indicates that player gave money to Queedle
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
