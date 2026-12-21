// Stock flag routines used with the earlier Dune Sea declaration layouts.

//::///////////////////////////////////////////////
//:: Set Boolean Plot Flag
//:: Copyright (c) 2001 Bioware Corp.
//:://////////////////////////////////////////////
/*
    Sets the boolean state of a plot bit field
*/
//:://////////////////////////////////////////////
//:: Created By: Preston Watamaniuk
//:: Created On: July 15, 2002
//:://////////////////////////////////////////////

void UT_SetPlotBooleanFlag(object oTarget, int nIndex, int nState)
{
    int nLevel = GetHitDice(GetFirstPC());
    if(nState == TRUE)
    {
        if(nIndex == SW_PLOT_COMPUTER_OPEN_DOORS ||
           nIndex == SW_PLOT_REPAIR_WEAPONS ||
           nIndex == SW_PLOT_REPAIR_TARGETING_COMPUTER ||
           nIndex == SW_PLOT_REPAIR_SHIELDS)
        {
            GiveXPToCreature(GetFirstPC(), nLevel * 15);
        }
        else if(nIndex == SW_PLOT_COMPUTER_USE_GAS || nIndex == SW_PLOT_REPAIR_ACTIVATE_PATROL_ROUTE || nIndex == SW_PLOT_COMPUTER_MODIFY_DROID)
        {
            GiveXPToCreature(GetFirstPC(), nLevel * 20);
        }
        else if(nIndex == SW_PLOT_COMPUTER_DEACTIVATE_TURRETS ||
                nIndex == SW_PLOT_COMPUTER_DEACTIVATE_DROIDS)
        {
            GiveXPToCreature(GetFirstPC(), nLevel * 10);
        }
    }
    if(nIndex >= 0 && nIndex <= 19 && GetIsObjectValid(oTarget))
    {
        if(nState == TRUE || nState == FALSE)
        {
            SetLocalBoolean(oTarget, nIndex, nState);
        }
    }
}

//::///////////////////////////////////////////////
//:: Get Talked To Flag
//:: Copyright (c) 2001 Bioware Corp.
//:://////////////////////////////////////////////
/*
    Returns the state of the Talk to Flag
*/
//:://////////////////////////////////////////////
//:: Created By: Preston Watamaniuk
//:: Created On: July 15, 2002
//:://////////////////////////////////////////////

int UT_GetTalkedToBooleanFlag(object oTarget)
{
    int nPlotFlag;
    if(GetIsObjectValid(oTarget))
    {
        nPlotFlag = GetLocalBoolean(oTarget, SW_PLOT_HAS_TALKED_TO);
        if(nPlotFlag > 0)
        {
            return TRUE;
        }
    }
    return FALSE;
}
