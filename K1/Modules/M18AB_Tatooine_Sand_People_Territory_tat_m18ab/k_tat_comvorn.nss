#include "k_inc_utility"

int StartingConditional() {
	if ((UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_REPAIR_ACTIVATE_PATROL_ROUTE) && (GetGlobalNumber("K_Geno_Vorn") == 1))) {
		return 0;
	}
	return 1;
}
