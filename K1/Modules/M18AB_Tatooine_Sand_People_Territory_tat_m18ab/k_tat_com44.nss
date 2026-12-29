#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(5, 5);
	UT_RemoveRepairParts(int1);
	UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_REPAIR_SHIELDS, 1);
}
