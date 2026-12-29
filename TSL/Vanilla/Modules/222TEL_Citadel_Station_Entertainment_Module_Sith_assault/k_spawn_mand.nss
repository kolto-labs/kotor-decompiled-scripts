#include "k_inc_generic"

void main() {
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	effect efVisual = EffectVisualEffect(8001, 0);
	DelayCommand(0.5, ApplyEffectToObject(1, efVisual, OBJECT_SELF, 5.0));
}
