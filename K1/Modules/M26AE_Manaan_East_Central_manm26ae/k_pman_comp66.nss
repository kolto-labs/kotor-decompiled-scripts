#include "k_inc_utility"

int StartingConditional() {
	if (((UT_GetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_USE_GAS) == 1) || (GetGlobalBoolean("MAN_ARBITER_DONE") == 0))) {
		return 0;
	}
	return 1;
}
