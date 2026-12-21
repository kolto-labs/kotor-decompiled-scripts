#include "k_inc_switch"

void main() {
	int int1 = GetJournalEntry("30004");
	int nGlobal = GetGlobalNumber("302NAR_Saquesh");
	if ((int1 != 0)) {
		switch (nGlobal) {
			case 0:
				AddJournalQuestEntry("30004", 20, 1);
				break;
			case 1:
				AddJournalQuestEntry("30004", 41, 1);
				break;
			case 2:
				AddJournalQuestEntry("30004", 42, 1);
				break;
		}
	}
	AddJournalQuestEntry("30003", 22, 1);
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
