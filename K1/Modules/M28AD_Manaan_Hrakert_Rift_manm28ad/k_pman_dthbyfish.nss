// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	if (GetManaanMainPlotVariable() < PLOT_HARVEST_STOPPED) {
 		UT_NPC_InitConversation("man28_death", "", OBJECT_INVALID);
 	}
 }
