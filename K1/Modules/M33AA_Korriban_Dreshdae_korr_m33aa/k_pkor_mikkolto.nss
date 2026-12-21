#include "k_inc_man_early"

int GetManaanMainPlotVariable() {
	return GetGlobalNumber("MAN_PLANET_PLOT");
}

int StartingConditional() {
	int bResult = (((GetGlobalBoolean("k_mika_kolto") == 0) && (GetManaanMainPlotVariable() == PLOT_KOLTO_DESTROYED)) && (GetGlobalNumber("k_Exchange_Store") >= 10));
	return bResult;
}
