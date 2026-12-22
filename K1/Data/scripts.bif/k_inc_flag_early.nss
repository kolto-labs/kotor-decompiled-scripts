// Reconstructed shared plot flags and setter from the Taris and Ebon Hawk scripts.
// Plot Flag Constants.
int SW_PLOT_BOOLEAN_01 = 0;
int SW_PLOT_BOOLEAN_02 = 1;
int SW_PLOT_BOOLEAN_03 = 2;
int SW_PLOT_BOOLEAN_04 = 3;
int SW_PLOT_BOOLEAN_05 = 4;
int SW_PLOT_BOOLEAN_06 = 5;
int SW_PLOT_BOOLEAN_07 = 6;
int SW_PLOT_BOOLEAN_08 = 7;
int SW_PLOT_BOOLEAN_09 = 8;
int SW_PLOT_BOOLEAN_10 = 9;
int SW_PLOT_HAS_TALKED_TO = 10;

void UT_SetPlotBooleanFlag(object oTarget, int nIndex, int nState)
{
    if(nIndex >= 0 && nIndex <= 9 && GetIsObjectValid(oTarget))
    {
        if(nState == TRUE || nState == FALSE)
        {
            SetLocalBoolean(oTarget, nIndex, nState);
        }
    }
}
