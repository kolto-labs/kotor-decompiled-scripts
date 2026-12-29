#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("201TEL_TSF_Dead", 1);
	if ((GetGlobalNumber("201TEL_TSF_Dead") == 3)) {
		object oSamhan = GetObjectByTag("Samhan", 0);
		SetLocalBoolean(oSamhan, 36, 1);
		AssignCommand(oSamhan, ClearAllActions());
		AssignCommand(oSamhan, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}
