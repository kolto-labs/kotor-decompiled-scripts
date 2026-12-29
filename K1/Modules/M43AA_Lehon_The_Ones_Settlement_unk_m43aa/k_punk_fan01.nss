#include "k_inc_utility"

int StartingConditional() {
	int int1 = ((GetGlobalBoolean("Unk_RedHostile") == TRUE) && (UT_GetPlotBooleanFlag(OBJECT_SELF, 7) == FALSE));
	if (int1) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, 7, 1);
	}
	return int1;
}
