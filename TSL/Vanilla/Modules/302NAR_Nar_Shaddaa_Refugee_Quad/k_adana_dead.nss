#include "k_inc_switch"

void main() {
	AddJournalQuestEntry("30001", 33, 1);
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
