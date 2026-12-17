#include "k_inc_fab"

void main() {
	object oEntering = GetEnteringObject();
	if ((!GetIsPartyLeader(oEntering))) {
		return;
	}
	if (GetLocalBoolean(OBJECT_SELF, 40)) {
		return;
	}
	SetLocalBoolean(OBJECT_SELF, 40, 1);
	FAB_Spawn("demo_grenade", 0);
	FAB_Spawn("g_sithtroop003", 0);
	FAB_Spawn("g_sithtroop003", 1);
	FAB_Spawn("g_sithtroop003", 2);
	FAB_Spawn("g_darkjedi01_e3", 0);
	FAB_Spawn("c_boma2", 0);
	FAB_Spawn("c_boma2", 1);
	DestroyObject(GetObjectByTag("tdroid", 0), 0.0, 0, 0.0, 0);
}
