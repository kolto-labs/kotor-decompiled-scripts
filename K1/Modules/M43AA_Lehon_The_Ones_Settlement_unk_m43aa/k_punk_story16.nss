#include "k_inc_utility"

void main() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, 7) == 0)) {
		GivePlotXP("unk_main", 5);
		UT_SetPlotBooleanFlag(OBJECT_SELF, 7, 1);
	}
}
