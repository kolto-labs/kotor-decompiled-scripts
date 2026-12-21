// Reconstructed race times with surviving area and race helpers.
#include "k_inc_generic"
#include "k_inc_utility"

int SHIP_TAKEOFF_CUTSCENE = 1;
int SHIP_LANDING_CUTSCENE = 2;
int NONE = 0;
int QUEEDLE = 1;
int CASSANDRA = 2;
int JAX = 3;
int QUEEDLE_CHAMP = 4;

int QUEEDLE_TIME = 2382;
int CASSANDRA_TIME = 2325;
int JAX_TIME = 2250;
int CHAMP_TIME = 2248;

int PLOT_HARVEST_STOPPED = 3;
int PLOT_KOLTO_DESTROYED = 4;

//effect EFFECT_STEAM = EffectDamage(15);
int STEAM_DAMAGE_AMOUNT = 25;
string RACE_DEFAULT = GetStringByStrRef(32289);
string STEAM_PLACEABLE = "man27_visstm0";
string ROLAND_TAG = "man26_repdip";
void PlaceNPC(string sTag)
{
    if(!GetIsObjectValid(GetObjectByTag(sTag)))
    {
        CreateObject(OBJECT_TYPE_CREATURE,sTag,GetLocation(GetObjectByTag("POST_" + sTag)));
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

int GetPlayerLostLastRaceGlobal()
{
    return GetGlobalBoolean("man_PlayerLostLast");
}

int GetManaanRaceStateGlobal()
{
    return GetGlobalNumber("man_ManaanRaceState");
}

int GetQueedleStateGlobal()
{
    return GetGlobalNumber("tat_QueedleState");
}

void SetOpponent(int nOpponent)
{
    SetGlobalNumber("MAN_SWOOP_OPP",nOpponent);
}

void SetQueedleGaveMoneyBackLocal(int bValue)
{
    // This uses SW_PLOT_BOOLEAN_05 for Queedle in the area man_26ab.

    if (bValue == TRUE || bValue == FALSE)
    {
        UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_05, bValue);
    }
}
