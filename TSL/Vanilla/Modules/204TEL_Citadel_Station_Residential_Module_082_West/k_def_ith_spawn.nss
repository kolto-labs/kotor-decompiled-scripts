#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_START_AT_NEAREST, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_PAUSE_RANDOM, 1);
	GN_SetSpawnInCondition(SW_FLAG_USE_WAYPOINT_ANIMATION, 1);
	SetLocalNumber(OBJECT_SELF, 29, 0);
	GN_SetSpawnInCondition(SW_FLAG_COMMONER_BEHAVIOR, 1);
	GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS_MOBILE, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	GN_WalkWayPoints();
}
