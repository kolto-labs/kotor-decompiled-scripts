#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	ApplyEffectToObject(0, EffectDamage(50, 8, 0), OBJECT_SELF, 0.0);
	if (UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_REPAIR_SHIELDS) == TRUE) {
	}
	if (UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_REPAIR_WEAPONS) == TRUE) {
		effect efDamageInc = EffectDamageIncrease(8, 4096);
		ApplyEffectToObject(2, efDamageInc, OBJECT_SELF, 0.0);
	}
	if (UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_REPAIR_TARGETING_COMPUTER) == TRUE) {
		effect efAttackInc = EffectAttackIncrease(4, 0);
		ApplyEffectToObject(2, efAttackInc, OBJECT_SELF, 0.0);
	}
}
