#include "k_inc_gen_ambient"

void main() {
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	PlayAnimation(ANIMATION_LOOPING_DEACTIVATE, 1.0, 999.0);
	GN_SetSpawnInCondition(SW_FLAG_AI_OFF, TRUE);
}
