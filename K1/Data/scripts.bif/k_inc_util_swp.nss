// Reconstructed utility variant for the Ebon Hawk swoop transitions.
#include "k_inc_flag_early"

int UT_GetPlotBooleanFlag(object oTarget, int nIndex)
{
    int nPlotBoolean;
    if(nIndex >= 0 && nIndex <= 9 && GetIsObjectValid(oTarget))
    {
        nPlotBoolean = GetLocalBoolean(oTarget, nIndex);
        if(nPlotBoolean > 0)
        {
            return TRUE;
        }
    }
    return FALSE;
}
