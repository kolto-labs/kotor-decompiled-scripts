#include "k_inc_generic"
#include "k_inc_treas_k2"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_PATH, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_START_AT_NEAREST, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_PAUSE_LONG, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE_END, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	SetLocalBoolean(OBJECT_SELF, 66, 1);
	GN_WalkWayPoints();
}
