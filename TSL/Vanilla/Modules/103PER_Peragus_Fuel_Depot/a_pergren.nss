#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP, 1);
	GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS_MOBILE, 1);
	PlaceTreasureDroid(OBJECT_SELF, (Random(4) - 2), 0);
	SetNPCAIStyle(OBJECT_SELF, 4);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
