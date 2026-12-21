#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	int int1 = FloatToInt((GetCurrentHitPoints(OBJECT_SELF) * 0.85));
	ApplyEffectToObject(0, EffectDamage(int1, 8, 0), OBJECT_SELF, 0.0);
}
