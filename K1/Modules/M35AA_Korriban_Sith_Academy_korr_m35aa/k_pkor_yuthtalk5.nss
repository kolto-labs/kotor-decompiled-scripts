#include "k_inc_utility"

int StartingConditional() {
	int nGlobal = GetGlobalNumber("KOR_KEL_DOUBT");
	int int3 = UT_GetPlotBooleanFlag(OBJECT_SELF, 3);
	if (((nGlobal == 3) && (int3 == 0))) {
		return 1;
	}
	return 0;
}
