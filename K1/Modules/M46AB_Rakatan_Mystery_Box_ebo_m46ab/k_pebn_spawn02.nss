#include "k_inc_walk_box"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_ONCE);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
