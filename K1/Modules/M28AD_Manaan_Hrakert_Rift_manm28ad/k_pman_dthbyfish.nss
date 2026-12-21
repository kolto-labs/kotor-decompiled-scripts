#include "k_inc_man_early"

int GetManaanMainPlotVariable() {
	return GetGlobalNumber("MAN_PLANET_PLOT");
 }

void main() {
	if ((GetManaanMainPlotVariable() < PLOT_HARVEST_STOPPED)) {
		UT_NPC_InitConversation("man28_death", "", OBJECT_INVALID);
	}
 }
