// Reconstructed Manaan variant backed by k_inc_generic_v1.
#include "k_inc_generic_v1"
#include "k_inc_utility"

int SHIP_TAKEOFF_CUTSCENE = 1;
int SHIP_LANDING_CUTSCENE = 2;
int NONE = 0;
int QUEEDLE = 1;
int CASSANDRA = 2;
int JAX = 3;
int QUEEDLE_CHAMP = 4;

int QUEEDLE_TIME = 3012;
int CASSANDRA_TIME = 2702;
int JAX_TIME = 2548;
int CHAMP_TIME = 2348;

int PLOT_HARVEST_STOPPED = 3;
int PLOT_KOLTO_DESTROYED = 4;

int STEAM_DAMAGE_AMOUNT = 25;
string RACE_DEFAULT = GetStringByStrRef(32289);
string STEAM_PLACEABLE = "man27_visstm0";
string ROLAND_TAG = "man26_repdip";

void TurnOnPartyAI()
{
    int nIdx;
    object oNPC;
    for(nIdx = 0; nIdx <= 2; nIdx++)
    {
        oNPC = GetPartyMemberByIndex(nIdx);
        if(GetIsObjectValid(oNPC) &&
           GetFirstPC() != oNPC)
        {
            ExecuteScript("k_pman_aion",oNPC);
        }
    }
}
