#include "k_inc_utility"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0);
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 0);
	SetGlobalNumber("LEV_AIRLOCKOPEN", 0);
	SetLocked(GetNearestObjectByTag("lev40_airlockin", OBJECT_SELF, 1), 0);
}
