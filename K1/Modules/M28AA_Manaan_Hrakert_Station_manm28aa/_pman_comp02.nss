#include "k_inc_utility"

int StartingConditional() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, 4) == 1)) {
		return 0;
	}
	return 1;
}
