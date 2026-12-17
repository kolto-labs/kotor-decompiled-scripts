#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	ApplyEffectToObject(2, EffectDamageIncrease(10, 8), OBJECT_SELF, 0.0);
	ApplyEffectToObject(2, EffectDamageIncrease(10, 8), OBJECT_SELF, 0.0);
	ApplyEffectToObject(2, EffectDamageResistance(8, 30, 0), OBJECT_SELF, 0.0);
}
