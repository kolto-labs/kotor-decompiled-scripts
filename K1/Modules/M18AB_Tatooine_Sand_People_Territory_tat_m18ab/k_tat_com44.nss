#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(5, 5);
	UT_RemoveRepairParts(nAmount);
	UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_REPAIR_SHIELDS, 1);
}
