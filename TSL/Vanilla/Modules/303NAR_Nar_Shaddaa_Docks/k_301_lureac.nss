#include "k_inc_switch"

void main() {
	IncrementGlobalNumber("303NAR_LUN", 1);
	if ((GetGlobalNumber("303NAR_LUN") >= 3)) {
		if (GetJournalEntry("30011")) {
			AddJournalQuestEntry("30011", 22, 0);
		}
		ExecuteScript("a_gbl_react", GetFirstPC(), 0);
		return;
	}
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
