#include "k_inc_generic"

void main() {
	ActionPlayAnimation(23, 1.0, (-1.0));
	ApplyEffectToObject(0, EffectDamage(2000, 8, 0), OBJECT_SELF, 0.0);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
