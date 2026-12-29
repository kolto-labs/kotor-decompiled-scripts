#include "k_inc_generic"

// Prototypes
void sub2(int intParam1);

void sub2(int intParam1) {
}

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP, 1);
	GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS_MOBILE, 1);
	sub2(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
