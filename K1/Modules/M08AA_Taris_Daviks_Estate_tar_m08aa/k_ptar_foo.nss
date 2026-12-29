#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, 0);
	ClearAllActions();
	DelayCommand(1.0, GN_WalkWayPoints());
}
