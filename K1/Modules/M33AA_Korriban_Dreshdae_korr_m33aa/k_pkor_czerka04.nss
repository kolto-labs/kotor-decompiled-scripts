#include "k_inc_utility"

int StartingConditional() {
	int nGlobal = GetGlobalNumber("man_ManaanRaceState");
	if (((nGlobal == 3) && (UT_GetPlotBooleanFlag(OBJECT_SELF, 4) == 0))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, 4, 1);
		return 1;
	}
	return 0;
}
