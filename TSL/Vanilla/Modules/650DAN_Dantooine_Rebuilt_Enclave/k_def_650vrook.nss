#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	if ((GetGlobalNumber("000_Vrook_Dead") == 1)) {
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0);
	}
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	GN_WalkWayPoints();
}
