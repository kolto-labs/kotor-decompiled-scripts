#include "k_inc_generic"

void main() {
	if ((GetGlobalNumber("500OND_DarkSide_Iziz") == 1)) {
		ChangeToStandardFaction(OBJECT_SELF, 3);
	}
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	GN_WalkWayPoints();
}
