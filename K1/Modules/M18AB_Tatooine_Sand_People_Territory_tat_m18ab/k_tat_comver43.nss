#include "k_inc_utility"

int StartingConditional() {
	if (UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_REPAIR_TARGETING_COMPUTER)) {
		return 0;
	}
	return 1;
}
