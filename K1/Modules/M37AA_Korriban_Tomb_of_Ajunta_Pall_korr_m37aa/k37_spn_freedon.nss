#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	GN_SetSpawnInCondition(SW_FLAG_BOSS_AI, 1);
	SetNPCAIStyle(OBJECT_SELF, 5);
	DelayCommand(0.5, ExecuteScript("k_def_buff", OBJECT_SELF, 0xFFFFFFFF));
	effect efVisual = EffectVisualEffect(2041, 0);
	ApplyEffectToObject(2, efVisual, OBJECT_SELF, 0.0);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
