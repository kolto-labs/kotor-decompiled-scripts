#include "k_inc_generic"

void main() {
	SetLockOrientationInDialog(OBJECT_SELF, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
