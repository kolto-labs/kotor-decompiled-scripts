#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DAMAGED, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_COMBAT_ROUND_END, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetMinOneHP(OBJECT_SELF, 1);
}
