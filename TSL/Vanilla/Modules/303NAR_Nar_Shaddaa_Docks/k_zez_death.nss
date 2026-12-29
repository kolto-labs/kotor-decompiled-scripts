#include "k_inc_switch"

void main() {
	SetGlobalNumber("000_ZezKaiEll_Dead", 1);
	AddJournalQuestEntry("LostJedi", 43, 1);
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
