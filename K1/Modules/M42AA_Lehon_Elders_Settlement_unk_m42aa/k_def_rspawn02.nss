#include "k_inc_generic"

void main() {
	ActionPlayAnimation(5, 1.0, 0.0);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE_END, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
