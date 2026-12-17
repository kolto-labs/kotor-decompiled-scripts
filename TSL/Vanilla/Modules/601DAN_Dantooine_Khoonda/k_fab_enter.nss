#include "k_inc_fab"

void main() {
	if (((GetGlobalNumber("604DAN_Vrook_Status") > 2) && (GetGlobalNumber("601DAN_Azkul") == 0))) {
		int int3 = 0;
		while ((int3 <= 5)) {
			FAB_Spawn("g_merc", int3);
			(int3++);
		}
		FAB_Spawn("npc_azkul", 0);
		AssignCommand(GetObjectByTag("npc_azkul", 0), ActionStartConversation(GetFirstPC(), "azkul", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}
