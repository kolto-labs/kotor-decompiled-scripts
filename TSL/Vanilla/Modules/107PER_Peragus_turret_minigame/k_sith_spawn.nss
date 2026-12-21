#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_PATH, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RUN, 1);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_START_AT_NEAREST, 1);
	int nRandom = d4(1);
	if ((nRandom == 1)) {
		GN_SetWalkWayPointsSeries(1);
	}
	else {
		if ((nRandom == 2)) {
			GN_SetWalkWayPointsSeries(2);
		}
		else {
			if ((nRandom == 3)) {
				GN_SetWalkWayPointsSeries(3);
			}
			else {
				if ((nRandom == 4)) {
					GN_SetWalkWayPointsSeries(4);
				}
			}
		}
	}
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
