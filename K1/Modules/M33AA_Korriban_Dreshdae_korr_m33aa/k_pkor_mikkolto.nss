// GetStringByStrRef hotfix

#include "k_inc_man"

int StartingConditional() {
	int int1 = (((GetGlobalBoolean("k_mika_kolto") == FALSE) && (GetManaanMainPlotVariable() == PLOT_KOLTO_DESTROYED)) && (GetGlobalNumber("k_Exchange_Store") >= 10));
	return int1;
}
