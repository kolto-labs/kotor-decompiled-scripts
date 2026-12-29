// GetStringByStrRef hotfix

#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_man_swoop_early"

 int sub1() {
 	int int1;
 	if (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_10) == FALSE) {
 		int1 = 1;
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_10, 1);
 	}
 	return int1;
 }

 void main() {
 	if (IsObjectPartyMember(GetEnteringObject()) && sub1()) {
 		UT_NPC_InitConversation("man26_sithyell", "", OBJECT_INVALID);
 	}
 }
