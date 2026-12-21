#include "k_inc_switch"

void main() {
	ExecuteScript("a_gbl_react", OBJECT_SELF, 0);
	if (((GetJournalEntry("30002") == 14) || (GetJournalEntry("30002") == 15))) {
		AddJournalQuestEntry("30002", 16, 0);
	}
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
