#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_treasure"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_COMBAT_ROUND_END, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	GN_WalkWayPoints();
	int nGlobal = GetGlobalNumber("G_PC_LEVEL");
	int int3 = (Random((nGlobal * 2)) + 1);
	GN_SetHealThreshold(int3);
	GN_SetHealPercentage(7);
	effect efVisual = EffectVisualEffect(8001, 0);
	DelayCommand(0.5, ApplyEffectToObject(1, efVisual, OBJECT_SELF, 5.0));
}
