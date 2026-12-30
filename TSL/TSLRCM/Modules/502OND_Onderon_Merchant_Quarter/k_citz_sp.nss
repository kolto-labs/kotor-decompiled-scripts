#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_RANDOM, 1);
	GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 1);
	GN_SetSpawnInCondition(SW_FLAG_COMMONER_BEHAVIOR, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetWalkWayPointsSeries(1);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
