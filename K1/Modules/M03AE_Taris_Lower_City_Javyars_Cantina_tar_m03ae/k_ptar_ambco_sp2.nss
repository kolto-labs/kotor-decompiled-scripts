#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	DelayCommand(2.0, ApplyEffectToObject(0, EffectDeath(0, 1), OBJECT_SELF, 0.0));
}
