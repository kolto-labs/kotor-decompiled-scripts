#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	if ((GetTag(OBJECT_SELF) == "k_sta_sithfreeze")) {
		GN_SetSpawnInCondition(SW_FLAG_BOSS_AI, 1);
	}
}
