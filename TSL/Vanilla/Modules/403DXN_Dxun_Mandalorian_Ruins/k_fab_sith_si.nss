#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DAMAGED, TRUE);
	PlaceTreasureJedi(OBJECT_SELF, Random(4) - 2);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	effect eSpawn = EffectVisualEffect(8001);
	DelayCommand(0.5, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eSpawn, OBJECT_SELF, 5.0));
}
