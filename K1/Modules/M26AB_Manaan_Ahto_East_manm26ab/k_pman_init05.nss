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
 	object oEntering = GetEnteringObject();
 	if (IsObjectPartyMember(oEntering) && sub1()) {
 		AssignCommand(GetObjectByTag("man26_sithbuy", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0));
 	}
 }
