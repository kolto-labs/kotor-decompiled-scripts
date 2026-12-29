#include "k_inc_utility"

// Prototypes
int sub1();

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

int StartingConditional() {
	int int1 = (sub1() == 1);
	return int1;
}
