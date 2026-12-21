#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	if ((GetGlobalNumber("Tar_SelBoun") == 10)) {
		AddJournalQuestEntry("tar_selvenbounty", 66, 0);
	}
	SetGlobalNumber("Tar_SelBoun", 20);
	Db_PostString("Selven at 20", 5, 5, 1.0);
	SpeakString("GEN_I_AM_DEAD", 3);
	SpeakString("GEN_ATTACK_MY_TARGET", 3);
	if (GN_GetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH)) {
		SignalEvent(OBJECT_SELF, EventUserDefined(1007));
	}
}
