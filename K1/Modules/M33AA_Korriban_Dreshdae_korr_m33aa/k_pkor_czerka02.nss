#include "k_inc_utility"

int StartingConditional() {
	int int1 = GetGlobalBoolean("kas_ChuundarDead");
	if (((int1 == 1) && (UT_GetPlotBooleanFlag(OBJECT_SELF, 2) == 0))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, 2, 1);
		return 1;
	}
	return 0;
}
