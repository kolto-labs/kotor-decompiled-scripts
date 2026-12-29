#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	DelayCommand(0.5, ExecuteScript("k_def_buff", OBJECT_SELF, 0xFFFFFFFF));
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
