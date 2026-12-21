#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_PATH, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	PlaceTreasureDroid(OBJECT_SELF, (Random(2) + 1), 0);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	DelayCommand(0.4, GN_ResetDroidDeactivationState(OBJECT_SELF));
}
