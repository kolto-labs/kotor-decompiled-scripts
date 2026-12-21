#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	if (GetGlobalNumber("500OND_DarkSide_Iziz") == 1) {
		SetGlobalNumber("000_RareItemChance", 100);
		PlaceTreasureJedi(OBJECT_SELF, Random(4) + 1);
		GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
		GN_SetListeningPatterns();
		SetLocalNumber(OBJECT_SELF, 11, 6);
		GN_WalkWayPoints();
	}
	else {
		DestroyObject(OBJECT_SELF, 0.0, TRUE);
	}
}
