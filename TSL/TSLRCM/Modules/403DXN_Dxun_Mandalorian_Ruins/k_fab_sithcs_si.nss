#include "k_inc_ai_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_PERCEPTION, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DAMAGED, 1);
	effect efVisual = EffectVisualEffect(8000, 0);
	ApplyEffectToObject(2, efVisual, OBJECT_SELF, 2.0);
	EnableRendering(OBJECT_SELF, 1);
	DelayCommand(2.0, ChangeToStandardFaction(OBJECT_SELF, 1));
	DelayCommand(2.0, GN_OldDetermineCombatRound(OBJECT_INVALID));
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
