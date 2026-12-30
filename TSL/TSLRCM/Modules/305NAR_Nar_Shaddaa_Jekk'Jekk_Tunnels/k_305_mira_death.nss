#include "k_inc_switch"

void main() {
	object oVisquis = GetObjectByTag("Visquis", 0);
	object oHanharr = GetObjectByTag("Hanharr", 0);
	object oMira = GetObjectByTag("Mira", 0);
	AssignCommand(GetFirstPC(), ClearAllActions());
	AssignCommand(oVisquis, ClearAllActions());
	AssignCommand(oVisquis, ActionStartConversation(GetFirstPC(), "305end", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
