#include "k_inc_utility"

int StartingConditional() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, 5) == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, 5, 1);
		return 1;
	}
	return 0;
}
