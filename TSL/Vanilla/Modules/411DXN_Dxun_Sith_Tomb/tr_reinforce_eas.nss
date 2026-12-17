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
	FAB_Spawn("g_sithcomm02", 0);
	FAB_Spawn("g_sithtroop003", 3);
	FAB_Spawn("g_darkjedi01_e3", 1);
	FAB_Spawn("g_darkjedi01_e3", 2);
	FAB_Spawn("c_boma2", 2);
	FAB_Spawn("c_boma2", 3);
}
