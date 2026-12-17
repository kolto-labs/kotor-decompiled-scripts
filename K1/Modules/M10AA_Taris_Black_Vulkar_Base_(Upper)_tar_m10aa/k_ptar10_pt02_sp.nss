#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_CIRCULAR, 1);
	GN_SetWalkWayPointsSeries(2);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
