#include "k_inc_unk"

void main() {
	if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		UNK_AddTreasureToContainer(OBJECT_SELF, 1, 2);
	}
}
