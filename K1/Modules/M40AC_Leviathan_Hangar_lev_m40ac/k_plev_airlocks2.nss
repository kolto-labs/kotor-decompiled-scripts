#include "k_inc_utility"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0);
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
	SetGlobalNumber("LEV_AIRLOCKOPEN", 4);
}
