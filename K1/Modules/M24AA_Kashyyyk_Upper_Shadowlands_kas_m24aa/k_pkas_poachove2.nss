#include "k_inc_utility"
#include "k_inc_generic"

int sub3(object objectParam1);
int sub1(object objectParam1);

int sub3(object objectParam1) {
	return UT_GetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_03);
}

int sub1(object objectParam1) {
	return UT_GetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_04);
}

int StartingConditional() {
	if (((sub1(GetArea(OBJECT_SELF)) == 1) || (sub3(GetArea(OBJECT_SELF)) == 1)) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == TRUE)) {
		return 1;
	}
	else {
		return 0;
	}
}
