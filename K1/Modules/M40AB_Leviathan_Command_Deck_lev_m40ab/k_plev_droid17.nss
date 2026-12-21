#include "k_inc_generic"

void main() {
	ChangeToStandardFaction(OBJECT_SELF, 2);
	AssignCommand(OBJECT_SELF, GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_ONCE, 1));
	AssignCommand(OBJECT_SELF, GN_WalkWayPoints());
}
