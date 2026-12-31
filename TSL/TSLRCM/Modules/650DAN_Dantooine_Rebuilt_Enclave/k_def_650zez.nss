#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	if ((GetGlobalNumber("000_ZezKaiEll_Dead") == 1)) {
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0);
	}
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	PlaceCritterTreasure(OBJECT_SELF, (Random(4) - 2), 0);
	GN_WalkWayPoints();
}
