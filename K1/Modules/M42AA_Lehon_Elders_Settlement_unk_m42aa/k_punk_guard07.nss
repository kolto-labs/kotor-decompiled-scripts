#include "k_inc_generic"

void main() {
	AssignCommand(GetObjectByTag("unk42_compdoor", 0), ActionOpenDoor(GetObjectByTag("unk42_compdoor", 0)));
	if ((!GN_GetSpawnInCondition(SW_FLAG_AI_OFF))) {
		SpeakString("GEN_I_AM_DEAD", 3);
		SpeakString("GEN_ATTACK_MY_TARGET", 3);
	}
	if (GN_GetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH)) {
		SignalEvent(OBJECT_SELF, EventUserDefined(1007));
	}
}
