#include "k_inc_utility"

int StartingConditional() {
	if (UT_GetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_OPEN_DOORS)) {
		return 0;
	}
	return 1;
}
