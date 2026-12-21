#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_PATH, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	ApplyEffectToObject(0, EffectDamage((GetCurrentHitPoints(OBJECT_SELF) - 1), 8, 0), OBJECT_SELF, 0.0);
}
