#include "k_inc_utility"

int StartingConditional() {
	int nGlobal = GetGlobalNumber("KOR_FINAL_TEST");
	if (((nGlobal > 3) && (UT_GetPlotBooleanFlag(OBJECT_SELF, 1) == 0))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, 1, 1);
		return 1;
	}
	return 0;
}
