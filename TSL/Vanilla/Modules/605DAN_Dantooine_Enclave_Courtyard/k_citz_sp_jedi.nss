#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	IncrementGlobalNumber("000_RareItemChance", 20);
	PlaceTreasureJedi(OBJECT_SELF, Random(3) + 3);
	GN_WalkWayPoints();
}
