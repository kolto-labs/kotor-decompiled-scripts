#include "k_inc_utility"

int StartingConditional() {
	int int1 = (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01));
	return int1;
}
