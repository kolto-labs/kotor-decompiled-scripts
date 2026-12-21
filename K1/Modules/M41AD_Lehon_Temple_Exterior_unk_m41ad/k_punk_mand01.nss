#include "k_inc_generic"

void main() {
	DelayCommand(0.5, ApplyEffectToObject(1, EffectVisualEffect(8001, 0), OBJECT_SELF, 5.0));
	ApplyEffectToObject(2, EffectDamageResistance(8, 50, 0), OBJECT_SELF, 0.0);
	DelayCommand(0.6, ActionPlayAnimation(115, 1.0, 0.0));
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	if ((GetTag(OBJECT_SELF) == "g_mandalor03")) {
		GN_SetSpawnInCondition(SW_FLAG_BOSS_AI, 1);
	}
	else {
		SetNPCAIStyle(OBJECT_SELF, 4);
	}
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetSpawnInCondition(SW_FLAG_DYNAMIC_COMBAT_ZONE, 1);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
