#include "k_inc_walk_leh"
#include "k_inc_util_old"

void main() {
	ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_FRIENDLY_1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_CIRCULAR);
	GN_SetWalkWayPointsSeries(2);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
