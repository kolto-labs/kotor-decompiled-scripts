#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	PlaceCritterTreasure(OBJECT_SELF, Random(3), 0);
	SetNPCAIStyle(OBJECT_SELF, 4);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	object oTo_502 = GetObjectByTag("To_502", 0);
	if (GetLocalBoolean(oTo_502, 52)) {
	}
	else {
		if ((GetStandardFaction(OBJECT_SELF) != 1)) {
			ChangeToStandardFaction(OBJECT_SELF, 2);
		}
	}
}
