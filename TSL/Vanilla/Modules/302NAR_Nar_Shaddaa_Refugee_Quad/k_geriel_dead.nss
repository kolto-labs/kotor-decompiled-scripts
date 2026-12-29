#include "k_inc_switch"

void main() {
	int int1 = GetJournalEntry("30005");
	int int3 = GetJournalEntry("30004");
	if (((int1 != 22) && (int1 != 32))) {
		if ((((int1 == 10) || (int1 == 0)) || (int1 == 9))) {
			AddJournalQuestEntry("30005", 21, 1);
		}
		else {
			AddJournalQuestEntry("30005", 31, 0);
			if ((int3 != 0)) {
				AddJournalQuestEntry("30004", 31, 1);
				if ((GetJournalEntry("30003") == 22)) {
					AddJournalQuestEntry("30004", 41, 1);
				}
			}
		}
	}
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
