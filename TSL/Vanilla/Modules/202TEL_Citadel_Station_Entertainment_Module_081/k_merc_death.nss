#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("202TEL_Mercs", 1);
	if ((GetGlobalNumber("202TEL_Mercs") == 2)) {
		object oSullustan = GetObjectByTag("sullustan", 0);
		SetLocalBoolean(oSullustan, 37, 1);
		AssignCommand(oSullustan, ClearAllActions());
		AssignCommand(oSullustan, ActionStartConversation(GetFirstPC(), "", 0, 1, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}
