#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("200TEL_Killers_Dead", 1);
	if ((GetGlobalNumber("200TEL_Killers_Dead") == 2)) {
		AddJournalQuestEntry("killers", 20, 0);
		SetGlobalNumber("202TEL_Bounty_Killers", 3);
	}
}
