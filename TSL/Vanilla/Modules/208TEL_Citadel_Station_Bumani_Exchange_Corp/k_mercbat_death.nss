#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("203TEL_Merc_Batono", 1);
	if ((GetGlobalNumber("203TEL_Merc_Batono") == 2)) {
		SetLocalBoolean(GetObjectByTag("203_batono", 0), 38, 1);
		AssignCommand(GetObjectByTag("203_batono", 0), ClearAllActions());
		AssignCommand(GetObjectByTag("203_batono", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}
