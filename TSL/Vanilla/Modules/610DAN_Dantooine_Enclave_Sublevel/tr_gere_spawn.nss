#include "k_inc_fab"

void main() {
	object oEntering = GetEnteringObject();
	if ((!GetIsPartyLeader(oEntering))) {
		return;
	}
	if (GetLocalBoolean(GetObjectByTag("tr_gere_talk", 0), 30)) {
		return;
	}
	SetLocalBoolean(GetObjectByTag("tr_gere_talk", 0), 30, 1);
	AurPostString("Spawning Gerevick", 5, 5, 5.0);
	FAB_Spawn("npc_gerevick", 0);
	FAB_Spawn("npc_goon", 0);
	FAB_Spawn("npc_goon", 1);
	FAB_Spawn("npc_goon", 2);
	FAB_Spawn("npc_goon", 3);
}
