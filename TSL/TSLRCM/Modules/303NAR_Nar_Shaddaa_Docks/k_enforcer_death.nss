#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("303NAR_Enforcers_Dead", 1);
	if ((GetGlobalNumber("303NAR_Enforcers_Dead") == 2)) {
		object oChano = GetObjectByTag("chano", 0);
		SetLocalBoolean(oChano, 30, 1);
		AssignCommand(oChano, ClearAllActions());
		AssignCommand(oChano, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}
