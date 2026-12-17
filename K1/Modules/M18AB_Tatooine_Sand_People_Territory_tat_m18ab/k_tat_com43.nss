#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(4, 5);
	UT_RemoveRepairParts(nAmount);
	UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_REPAIR_TARGETING_COMPUTER, 1);
	effect efAttackInc = EffectAttackIncrease(4, 0);
	ApplyEffectToObject(2, efAttackInc, OBJECT_SELF, 0.0);
}
