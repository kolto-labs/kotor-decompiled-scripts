#include "k_inc_switch"

void main() {
	AddJournalQuestEntry("DroidRetrieval", 60, 0);
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
