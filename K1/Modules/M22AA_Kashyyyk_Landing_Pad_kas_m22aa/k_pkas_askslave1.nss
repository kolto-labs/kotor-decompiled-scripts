#include "k_inc_utility"
#include "k_inc_generic"

void sub1(int intParam1, object objectParam2);

void sub1(int intParam1, object objectParam2) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(objectParam2, SW_PLOT_BOOLEAN_03, intParam1);
	}
	return;
}

void main() {
	sub1(1, OBJECT_SELF);
}
