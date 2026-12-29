#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_CIRCULAR, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_PAUSE_SHORT, 1);
	GN_SetWalkWayPointsSeries(2);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	PlaceCritterTreasure(OBJECT_SELF, (Random(3) + 1), 0);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	GN_WalkWayPoints();
}
