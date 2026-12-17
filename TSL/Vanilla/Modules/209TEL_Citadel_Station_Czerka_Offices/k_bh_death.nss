#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("203TEL_Bounty_Hunters", 1);
	if ((GetGlobalNumber("203TEL_Bounty_Hunters") == 2)) {
		object oDoor_meeting = GetObjectByTag("door_meeting", 0);
		AssignCommand(oDoor_meeting, ActionUnlockObject(oDoor_meeting));
		DelayCommand(0.1, AssignCommand(oDoor_meeting, ActionOpenDoor(oDoor_meeting)));
		AddJournalQuestEntry("exch_meeting", 30, 0);
		SetGlobalNumber("200TEL_CzerkaM_Exch", 7);
		SetAreaUnescapable(0);
	}
}
