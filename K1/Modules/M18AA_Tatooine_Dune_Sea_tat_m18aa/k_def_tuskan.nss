#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_ONCE, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RUN, 1);
	SetNPCAIStyle(OBJECT_SELF, 4);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
