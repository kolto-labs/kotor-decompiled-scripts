#include "k_inc_generic"

void main() {
	DelayCommand(0.5, ApplyEffectToObject(1, EffectVisualEffect(1021, 0), OBJECT_SELF, 10.0));
	DelayCommand(0.5, ExecuteScript("k_def_buff", OBJECT_SELF, 0xFFFFFFFF));
	GN_SetSpawnInCondition(SW_FLAG_BOSS_AI, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
