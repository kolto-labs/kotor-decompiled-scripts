#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_CIRCULAR, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_START_AT_NEAREST, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	PlaceCritterTreasure(OBJECT_SELF, (Random(4) - 2), 0);
	SetNPCAIStyle(OBJECT_SELF, 4);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, 1);
}
