#include "k_inc_utility"

void main() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 1)) {
		ActionPlayAnimation(200, 1.0, 0.0);
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0);
	}
	else {
		ActionPlayAnimation(201, 1.0, 0.0);
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
	}
}
