#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("204TEL_Mercs_Dead", 1);
	if ((GetGlobalNumber("204TEL_Mercs_Dead") == 3)) {
		object o204_Habat = GetObjectByTag("204_Habat", 0);
		if (GetIsObjectValid(o204_Habat)) {
			object oPC = GetFirstPC();
			SetLocalBoolean(o204_Habat, 36, 1);
			AssignCommand(o204_Habat, ClearAllActions());
			AssignCommand(oPC, ClearAllActions());
			AssignCommand(o204_Habat, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
	}
}
