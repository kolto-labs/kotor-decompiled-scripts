#include "k_inc_generic"

void main() {
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	SetOrientOnClick(OBJECT_SELF, 0);
	ActionPlayAnimation(30, 1.0, (-1.0));
}
