#include "k_inc_utility"

int StartingConditional() {
	int nGlobal = GetGlobalNumber("KOR_SITH_PRESTIGE");
	int int3 = UT_GetPlotBooleanFlag(OBJECT_SELF, 1);
	if ((((nGlobal == 1) || (nGlobal == 2)) && (int3 == 0))) {
		return 1;
	}
	return 0;
}
