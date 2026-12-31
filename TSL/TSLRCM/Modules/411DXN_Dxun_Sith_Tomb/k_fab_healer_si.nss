#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	PlaceTreasureDroid(OBJECT_SELF, (Random(4) - 2), 0);
	SetNPCAIStyle(OBJECT_SELF, 6);
	GN_SetHealPercentage(25);
	GN_SetHealThreshold(60);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	effect efSpeedInc = EffectMovementSpeedIncrease(600);
	ApplyEffectToObject(2, efSpeedInc, OBJECT_SELF, 0.0);
}
