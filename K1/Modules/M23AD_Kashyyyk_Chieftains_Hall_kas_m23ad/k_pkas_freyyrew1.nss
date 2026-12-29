#include "k_inc_utility"
#include "k_inc_generic"

int sub3();
int sub1();

int sub3() {
	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_02);
}

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

int StartingConditional() {
	if ((sub1() == 0) && ((sub3() == 0) || (IsNPCPartyMember(8) == FALSE))) {
		return 1;
	}
	else {
		return 0;
	}
}
