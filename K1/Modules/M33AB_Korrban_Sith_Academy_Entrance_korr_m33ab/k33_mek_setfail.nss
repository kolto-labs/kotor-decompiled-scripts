#include "k_inc_utility"

void sub1(int intParam1);

void sub1(int intParam1) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
}

void main() {
	sub1(1);
}
