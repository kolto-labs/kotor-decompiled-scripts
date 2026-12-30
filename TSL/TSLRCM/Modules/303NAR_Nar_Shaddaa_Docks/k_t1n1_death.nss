#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	object oB4D4 = GetObjectByTag("B4D4", 0);
	AssignCommand(oB4D4, ClearAllActions());
	AssignCommand(oB4D4, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
}
