#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, TRUE);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, TRUE);
	SetNPCAIStyle(OBJECT_SELF, 6);
	GN_SetHealPercentage(25);
	GN_SetHealThreshold(60);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	effect efVisual = EffectVisualEffect(2067, 0);
	ApplyEffectToObject(2, efVisual, OBJECT_SELF, 0.0);
}
