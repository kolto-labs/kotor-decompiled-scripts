#include "k_inc_utility"
#include "k_inc_ai_old"

void main() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO) == 0)) {
		AurPostString("k_fab_rependd: I'm not repaired!!", 7, 7, 7.0);
		GN_ResetDroidDeactivationState(OBJECT_SELF);
	}
	else {
		if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_REPAIR_ACTIVATE_PATROL_ROUTE) == 1)) {
			AurPostString("k_fab_rependd: Why don't you go walk around!", 7, 8, 7.0);
			ChangeToStandardFaction(OBJECT_SELF, 2);
			GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, 0);
			GN_WalkWayPoints();
			GN_OldDetermineCombatRound(OBJECT_INVALID);
		}
	}
}
