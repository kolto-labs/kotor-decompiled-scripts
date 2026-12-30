// Reconstructed Tatooine variant backed by k_inc_generic_v1.
#include "k_inc_utility"
#include "k_inc_generic_v1"
// racer constants
int NONE = 0;
int GARM = 1;
int YUKA = 2;
int ZORIIS = 3;

// race time constants
int GARM_TIME = 2600;
int YUKA_TIME = 2470;
int ZORIIS_TIME = 2350;
string RACE_DEFAULT = GetStringByStrRef(32289);

void SetGammoreansDeadGlobal(int bValue)
{
    if (bValue == TRUE || bValue == FALSE)
    {
        SetGlobalBoolean("tat_GammoreansDead", bValue);
    }
    return;
}

void SetTuskenAmbushLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_01 for the area kas_m18aa.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_01, bValue);
    }

    return;
}
