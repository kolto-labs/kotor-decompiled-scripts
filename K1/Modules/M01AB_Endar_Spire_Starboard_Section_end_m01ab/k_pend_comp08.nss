#include "k_inc_end"

int StartingConditional() {
	return (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0);
}
