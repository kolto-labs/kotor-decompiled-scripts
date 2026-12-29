#include "k_inc_generic"

void main() {
	GN_SetWalkWayPointsSeries(2);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
