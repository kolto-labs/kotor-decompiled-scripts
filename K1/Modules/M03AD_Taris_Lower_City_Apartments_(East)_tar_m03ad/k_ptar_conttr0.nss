#include "k_inc_tar"

void main() {
	if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		TAR_AddTreasureToContainer(OBJECT_SELF, 0, 2);
	}
}
