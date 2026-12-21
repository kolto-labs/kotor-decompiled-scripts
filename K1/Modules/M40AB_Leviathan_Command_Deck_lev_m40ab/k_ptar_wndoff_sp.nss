#include "k_inc_generic"

void main() {
	ApplyEffectToObject(0, EffectDamage((GetMaxHitPoints(OBJECT_SELF) - 2), 8, 0), OBJECT_SELF, 0.0);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
