#include "k_inc_utility"

int StartingConditional() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, 5) == 1)) {
		return 0;
	}
	return 1;
}
