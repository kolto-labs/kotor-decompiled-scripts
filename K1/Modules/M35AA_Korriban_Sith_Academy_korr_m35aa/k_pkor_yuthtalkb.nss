#include "k_inc_utility"

int StartingConditional() {
	int int1 = GetGlobalBoolean("KOR_MEKEL_DEAD");
	int int3 = UT_GetPlotBooleanFlag(OBJECT_SELF, 6);
	if (((int1 == 1) && (int3 == 0))) {
		return 1;
	}
	return 0;
}
