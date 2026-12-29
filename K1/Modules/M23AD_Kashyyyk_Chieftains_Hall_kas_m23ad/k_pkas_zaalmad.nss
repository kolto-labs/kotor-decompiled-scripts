#include "k_inc_utility"
#include "k_inc_generic"

void sub1(int intParam1);

void sub1(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_02, intParam1);
	}
	return;
}

void main() {
	sub1(1);
}
