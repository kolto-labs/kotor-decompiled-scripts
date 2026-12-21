#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	GN_SetSpawnInCondition(SW_FLAG_BOSS_AI, 1);
	GN_SetSpawnInCondition(SW_FLAG_DYNAMIC_COMBAT_ZONE, 1);
	DelayCommand(0.5, ExecuteScript("k_def_buff", OBJECT_SELF, 0xFFFFFFFF));
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
