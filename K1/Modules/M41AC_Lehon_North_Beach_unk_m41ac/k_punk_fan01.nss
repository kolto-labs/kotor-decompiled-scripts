#include "k_inc_utility"

int StartingConditional() {
	int int1 = ((GetGlobalBoolean("Unk_RedHostile") == 1) && (UT_GetPlotBooleanFlag(OBJECT_SELF, 7) == 0));
	if (int1) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, 7, 1);
	}
	return int1;
}
