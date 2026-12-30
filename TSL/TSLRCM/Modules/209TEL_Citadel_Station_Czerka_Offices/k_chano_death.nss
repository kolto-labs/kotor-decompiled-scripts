#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	if ((GetGlobalNumber("203TEL_DroidInt_1") == 5)) {
		SetGlobalNumber("200TEL_CzerkaM_Exch", 15);
		AddJournalQuestEntry("opo_chano", 22, 0);
	}
	if (IsNPCPartyMember(6)) {
		if ((GetGlobalNumber("203TEL_DroidInt_1") == 4)) {
			AssignCommand(GetObjectByTag("kreia", 0), ActionStartConversation(GetFirstPC(), "203kreia", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
	}
}
