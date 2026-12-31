#include "k_inc_generic"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	PlaceCritterTreasure(OBJECT_SELF, (Random(4) - 2), 0);
	GN_WalkWayPoints();
	effect efVisual = EffectVisualEffect(2067, 0);
	ActionDoCommand(ApplyEffectToObject(2, efVisual, OBJECT_SELF, 0.0));
}
