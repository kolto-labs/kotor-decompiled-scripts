#include "k_inc_generic"

void main() {
	object oPC = GetFirstPC();
	object oNpc_azkul = GetObjectByTag("npc_azkul", 0);
	DelayCommand(1.0, AssignCommand(oNpc_azkul, GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 1)));
	object oG_merc;
	int int1 = 0;
	while ((int1 <= 5)) {
		oG_merc = GetObjectByTag("g_merc", int1);
		if (GetIsObjectValid(oG_merc)) {
			DelayCommand(1.0, AssignCommand(oG_merc, GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 1)));
		}
		(int1++);
	}
}
