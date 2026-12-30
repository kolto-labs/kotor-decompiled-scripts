#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_treasure"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DAMAGED, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_COMBAT_ROUND_END, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	GN_WalkWayPoints();
}
