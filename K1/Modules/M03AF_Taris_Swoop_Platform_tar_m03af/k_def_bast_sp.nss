#include "k_inc_generic"

void main() {
	DelayCommand(1.0, ApplyEffectToObject(2, EffectSleep(), OBJECT_SELF, 0.0));
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
