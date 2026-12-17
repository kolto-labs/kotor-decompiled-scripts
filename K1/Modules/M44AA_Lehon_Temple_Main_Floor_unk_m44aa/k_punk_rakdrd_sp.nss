#include "k_inc_generic"

void main() {
	ApplyEffectToObject(2, EffectForceShield(17), OBJECT_SELF, 0.0);
	GN_SetSpawnInCondition(SW_FLAG_BOSS_AI, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
