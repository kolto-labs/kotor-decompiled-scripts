#include "k_inc_man_early"

int GetManaanMainPlotVariable() {
	return GetGlobalNumber("MAN_PLANET_PLOT");
 }

int StartingConditional() {
	return ((Random(4) == 0) && (GetManaanMainPlotVariable() == 4));
 }
