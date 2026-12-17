#include "k_inc_lev"

void main() {
	if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		LEV_AddTreasureToContainer(OBJECT_SELF, 0, 2);
	}
}
