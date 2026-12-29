#include "k_inc_utility"

int StartingConditional() {
	int nBool = GetGlobalBoolean("KOR_MEKEL_DEAD");
	int int3 = UT_GetPlotBooleanFlag(OBJECT_SELF, 6);
	if ((nBool == 1) && (int3 == 0)) {
		return 1;
	}
	return 0;
}
