#include "k_inc_utility"

int StartingConditional() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0)) {
		return 1;
	}
	else {
		return 0;
	}
}
