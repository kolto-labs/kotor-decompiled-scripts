#include "k_inc_utility"

int StartingConditional() {
	int nGlobal = GetGlobalNumber("KOR_SITH_PRESTIGE");
	int int3 = UT_GetPlotBooleanFlag(OBJECT_SELF, 7);
	if (((nGlobal == 3) && (int3 == 0))) {
		return 1;
	}
	return 0;
}
