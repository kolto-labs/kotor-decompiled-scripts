#include "k_inc_utility"
#include "k_inc_generic"

int sub1();

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
}

int StartingConditional() {
	if (sub1() == 1) {
		return 1;
	}
	else {
		return 0;
	}
}
