#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS_MOBILE, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	effect efDamage = EffectDamage(300, 8, 0);
	ApplyEffectToObject(0, efDamage, OBJECT_SELF, 0.0);
}
