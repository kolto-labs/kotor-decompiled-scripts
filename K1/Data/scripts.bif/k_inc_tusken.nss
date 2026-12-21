// Early area flag shared by the Sand People container scripts.
#include "k_inc_tat"

int GetTuskenContainerLocalEarly(object oTarget = OBJECT_SELF)
{
    return UT_GetPlotBooleanFlag(GetArea(oTarget), SW_PLOT_BOOLEAN_01);
}

void SetTuskenContainerLocalEarly(int bValue, object oTarget = OBJECT_SELF)
{
    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(GetArea(oTarget), SW_PLOT_BOOLEAN_01, bValue);
    }

    return;
}
