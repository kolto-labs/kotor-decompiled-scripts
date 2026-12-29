#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_RANDOM, 1);
	GN_SetWalkWayPointsSeries(3);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
