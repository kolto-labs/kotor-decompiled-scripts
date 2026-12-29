#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	int int3;
	object object1;
	switch (nParam1) {
		case 0:
			int3 = GetJournalEntry("matter_leader");
			AddJournalQuestEntry("matter_leader", (int3 + 10), 0);
			SetGlobalNumber("503OND_Gelesi_Gone", 1);
			break;
		case 1:
			int3 = GetJournalEntry("matter_leader");
			AddJournalQuestEntry("matter_leader", (int3 + 10), 0);
			DelayCommand(3.0, DestroyObject(GetObjectByTag("gelesi", 0), 0.0, 0, 0.0, 0));
			SetGlobalNumber("503OND_Gelesi_Gone", 2);
			{
				object oNpc_panar = GetObjectByTag("npc_panar", 0);
				DelayCommand(3.0, AssignCommand(oNpc_panar, ClearAllActions()));
				DelayCommand(3.0, AssignCommand(oNpc_panar, ActionJumpToObject(GetObjectByTag("sw_exit", 0), 1)));
				DelayCommand(5.0, AssignCommand(oNpc_panar, ActionForceMoveToObject(GetObjectByTag("wp_panar", 0), 0, 1.0, 30.0)));
				DelayCommand(3.0, DestroyObject(GetObjectByTag("thugcs", 0), 0.0, 0, 0.0, 0));
			}
			break;
		case 2:
			{
				object object8 = GetObjectByTag("npc_panar", 0);
				object oThugcs = GetObjectByTag("thugcs", 0);
				object oGelesi = GetObjectByTag("gelesi", 0);
				DelayCommand(3.5, AssignCommand(object8, ActionMoveToObject(GetObjectByTag("sw_exit", 0), 0, 1.0)));
				DelayCommand(0.5, AssignCommand(oThugcs, ActionMoveToObject(GetObjectByTag("sw_exit", 0), 0, 1.0)));
				DelayCommand(2.0, AssignCommand(oGelesi, ActionMoveToObject(GetObjectByTag("sw_exit", 0), 0, 1.0)));
			}
			break;
		case 3:
			{
				object object17 = GetObjectByTag("npc_panar", 0);
				AssignCommand(object17, ActionJumpToObject(GetObjectByTag("wp_panar_escort", 0), 1));
				CreateObject(1, "npc_bthug002", GetLocation(GetObjectByTag("wp_thug_escort", 0)), 0);
			}
			break;
	}
}
