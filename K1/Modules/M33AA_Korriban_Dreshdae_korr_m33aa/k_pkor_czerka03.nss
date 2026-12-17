#include "k_inc_utility"

int StartingConditional() {
	int nGlobal = GetGlobalNumber("MAN_PLANET_PLOT");
	if (((nGlobal >= 4) && (UT_GetPlotBooleanFlag(OBJECT_SELF, 3) == 0))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, 3, 1);
		return 1;
	}
	return 0;
}
