#include "k_inc_utility"
#include "k_inc_generic"

int sub1(object objectParam1);

int sub1(object objectParam1) {
	return UT_GetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_03);
}

int StartingConditional() {
	if (sub1(GetArea(OBJECT_SELF)) == 1) {
		return 1;
	}
	else {
		return 0;
	}
}
