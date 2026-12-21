#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DAMAGED, 1);
	SetGlobalNumber("000_RareItemChance", 100);
	PlaceCritterTreasure(OBJECT_SELF, 1, 244);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetLocalNumber(OBJECT_SELF, 11, 6);
}
