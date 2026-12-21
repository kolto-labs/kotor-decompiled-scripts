#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	SetGlobalNumber("000_RareItemChance", 100);
	PlaceCritterTreasure(OBJECT_SELF, (Random(4) + 1), 0);
	SetNPCAIStyle(OBJECT_SELF, 4);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
