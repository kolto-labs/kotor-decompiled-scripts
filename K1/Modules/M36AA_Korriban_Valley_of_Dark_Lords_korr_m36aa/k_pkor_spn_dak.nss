#include "k_inc_generic"

void main() {
	ActionPlayAnimation(11, 0.25, (-1.0));
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
