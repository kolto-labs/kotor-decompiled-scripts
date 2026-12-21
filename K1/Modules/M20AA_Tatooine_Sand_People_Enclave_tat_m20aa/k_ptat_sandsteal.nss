#include "k_inc_tat"

int GetTuskenContainerLocalEarly(object oTarget = OBJECT_SELF) {
	return UT_GetPlotBooleanFlag(GetArea(oTarget), SW_PLOT_BOOLEAN_01);
}

int StartingConditional() {
	if ((GetTuskenContainerLocalEarly() == 0)) {
		return 1;
	}
	else {
		return 0;
	}
}
