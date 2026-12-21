#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	effect efVisual = EffectVisualEffect(8000, 0);
	ApplyEffectToObject(2, efVisual, OBJECT_SELF, 2.0);
	EnableRendering(OBJECT_SELF, 1);
	DelayCommand(2.0, RemoveEffectByID(OBJECT_SELF, 8000));
	effect eVisual = EffectVisualEffect(8001, 0);
	DelayCommand(2.0, ApplyEffectToObject(1, eVisual, OBJECT_SELF, 5.0));
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
