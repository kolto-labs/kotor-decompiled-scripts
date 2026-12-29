#include "k_inc_utility"
#include "k_inc_generic"

int sub1();

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

int StartingConditional() {
	if (sub1() == 0) {
		return 1;
	}
	else {
		return 0;
	}
}
