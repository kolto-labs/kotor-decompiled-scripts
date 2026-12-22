#include "k_inc_generic"

void main() {
	if (GetGlobalBoolean("Tar_ZaxBounty") == TRUE) {
		AddJournalQuestEntry("tar_matrik", 66, 0);
	}
	SetGlobalNumber("Tar_Matrik", 40);
	SpeakString("GEN_I_AM_DEAD", 3);
	SpeakString("GEN_ATTACK_MY_TARGET", 3);
	if (GN_GetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH)) {
		SignalEvent(OBJECT_SELF, EventUserDefined(1007));
	}
}
