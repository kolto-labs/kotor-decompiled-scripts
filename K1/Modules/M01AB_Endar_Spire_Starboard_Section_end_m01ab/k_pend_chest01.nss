#include "k_inc_end"

void main() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		int nGlobal = GetGlobalNumber("END_TRASK_DLG");
		SetGlobalNumber("END_TRASK_DLG", (nGlobal + 1));
	}
}
