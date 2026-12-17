#include "k_inc_ai_old"

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 1:
			{
				object oNpc_azkul = GetObjectByTag("npc_azkul", 0);
				AssignCommand(oNpc_azkul, ClearAllActions());
				AssignCommand(oNpc_azkul, ActionMoveToObject(GetObjectByTag("sw_azkul_exit", 0), 0, 1.0));
			}
			break;
		case 2:
			{
				object oG_merc_east;
				int int3 = 0;
				while ((int3 <= 5)) {
				oG_merc_east = GetObjectByTag("g_merc_east", int3);
				if (GetIsObjectValid(oG_merc_east)) {
					DelayCommand(0.1, ChangeToStandardFaction(oG_merc_east, 1));
					DelayCommand(0.1, AssignCommand(oG_merc_east, ActionAttack(GetFirstPC(), 0)));
				}
					(int3++);
				}
				DelayCommand(0.2, GN_OldDetermineCombatRound(OBJECT_INVALID));
				object object7 = GetObjectByTag("npc_azkul", 0);
				DelayCommand(0.3, DestroyObject(object7, 0.0, 0, 0.0, 0));
			}
			break;
	}
}
