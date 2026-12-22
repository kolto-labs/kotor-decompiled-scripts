#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DAMAGED, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	PlaceCritterTreasure(OBJECT_SELF, (Random(2) + 1), 0);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
