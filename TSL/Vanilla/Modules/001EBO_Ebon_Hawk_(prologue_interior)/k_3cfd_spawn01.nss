#include "k_inc_generic"

void main() {
	SetIsDestroyable(1, 1, 1);
	GN_SetListeningPatterns();
	if ((GetLocalBoolean(OBJECT_SELF, 50) == 0)) {
		effect efVisual = EffectVisualEffect(2067, 0);
		ApplyEffectToObject(2, efVisual, OBJECT_SELF, 0.0);
		DelayCommand(0.4, ActionPlayAnimation(44, 1.0, 10.0));
	}
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE_END, 1);
}
