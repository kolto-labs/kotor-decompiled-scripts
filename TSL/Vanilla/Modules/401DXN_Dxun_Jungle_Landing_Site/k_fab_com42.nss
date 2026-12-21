#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(4, 5);
	UT_RemoveRepairParts(nAmount);
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_REPAIR_WEAPONS, 1);
	effect efDamageInc = EffectDamageIncrease(10, 4096);
	ApplyEffectToObject(2, efDamageInc, OBJECT_SELF, 0.0);
}
