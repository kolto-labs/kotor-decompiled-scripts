#include "k_inc_switch"

void main() {
	object object1;
	IncrementGlobalNumber("201TEL_Thugs", 1);
	if ((GetGlobalNumber("201TEL_Thugs") == 6)) {
		IncrementGlobalNumber("201TEL_Thugs", 1);
		DelayCommand(1.0, AddJournalQuestEntry("restdroid", 20, 0));
		AssignCommand(GetObjectByTag("201_ith_drd", 0), ClearAllActions());
		AssignCommand(GetObjectByTag("201_ith_drd", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
