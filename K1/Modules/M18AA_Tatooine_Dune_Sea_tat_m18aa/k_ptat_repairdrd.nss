#include "k_inc_utility"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO, 1);
	UT_RemoveRepairParts(1);
	ChangeToStandardFaction(OBJECT_SELF, 2);
	ApplyEffectToObject(0, EffectHeal(GetMaxHitPoints(OBJECT_SELF)), OBJECT_SELF, 0.0);
}
