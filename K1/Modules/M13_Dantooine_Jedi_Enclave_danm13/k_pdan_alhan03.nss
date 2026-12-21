#include "k_inc_dan"

int StartingConditional() {
	int int1 = UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_05);
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_05, 0);
	return int1;
}
