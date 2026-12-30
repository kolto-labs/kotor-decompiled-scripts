#include "k_inc_gen_ambient"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	DelayCommand(20.0, SetLightsaberPowered(OBJECT_SELF, 1, 1, 0));
}
