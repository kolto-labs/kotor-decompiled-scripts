#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_COMMONER_BEHAVIOR, 1);
	GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	GN_WalkWayPoints();
}
