#include "k_inc_utility"

int StartingConditional() {
	int nBool = GetGlobalBoolean("kas_ChuundarDead");
	if ((nBool == 1) && (UT_GetPlotBooleanFlag(OBJECT_SELF, 2) == FALSE)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, 2, 1);
		return 1;
	}
	return 0;
}
