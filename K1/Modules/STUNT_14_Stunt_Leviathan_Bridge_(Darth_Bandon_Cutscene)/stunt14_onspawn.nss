#include "k_inc_gen_ambient"

void main() {
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	PlayAnimation(ANIMATION_LOOPING_USE_COMPUTER, 1.0, 999.0);
}
