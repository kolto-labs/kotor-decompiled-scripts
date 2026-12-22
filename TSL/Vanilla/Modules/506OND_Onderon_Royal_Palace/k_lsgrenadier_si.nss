#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	if ((GetGlobalNumber("500OND_DarkSide_Iziz") == 0)) {
		PlaceCritterTreasure(OBJECT_SELF, Random(3), 0);
		SetNPCAIStyle(OBJECT_SELF, 4);
		GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
		GN_SetListeningPatterns();
		GN_WalkWayPoints();
	}
	else {
		DestroyObject(OBJECT_SELF, 0.0, 1, 0.0, 0);
	}
}
