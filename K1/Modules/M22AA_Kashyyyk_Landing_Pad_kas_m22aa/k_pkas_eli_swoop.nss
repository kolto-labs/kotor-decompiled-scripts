#include "k_inc_utility"
#include "k_inc_generic"

void sub3(int intParam1, object objectParam2);
int sub1();

void sub3(int intParam1, object objectParam2) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(objectParam2, SW_PLOT_BOOLEAN_04, intParam1);
	}
	return;
}

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_04);
}

int StartingConditional() {
	if ((GetGlobalNumber("man_ManaanRaceState") == 3) && (sub1() == 0)) {
		sub3(1, OBJECT_SELF);
		return 1;
	}
	else {
		return 0;
	}
}
