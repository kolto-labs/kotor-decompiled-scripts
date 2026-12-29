#include "k_inc_utility"

int StartingConditional() {
	if (UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_REPAIR_WEAPONS)) {
		return 0;
	}
	return 1;
}
