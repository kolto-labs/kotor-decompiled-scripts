#include "k_inc_switch"

void main() {
	object oPylon3 = GetObjectByTag("pylon3", 0);
	AssignCommand(oPylon3, ActionUnlockObject(oPylon3));
	AssignCommand(oPylon3, ActionOpenDoor(oPylon3));
	AddJournalQuestEntry("bithstd", 20, 1);
	IncrementGlobalNumber("300NAR_Exchange_Gap", 1);
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
