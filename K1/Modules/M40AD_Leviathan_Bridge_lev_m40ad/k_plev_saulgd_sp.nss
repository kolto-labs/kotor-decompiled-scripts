#include "k_inc_generic"

void main() {
	SetNPCAIStyle(OBJECT_SELF, 4);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
