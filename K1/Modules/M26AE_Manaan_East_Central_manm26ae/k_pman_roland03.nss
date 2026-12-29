// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	if (((GetEnteringObject() == GetPartyMemberByIndex(0)) && GetGlobalBoolean("MAN_HRAKERT_START")) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03) == FALSE)) {
 		if ((GetManaanMainPlotVariable() >= PLOT_HARVEST_STOPPED) && HasNeverTriggered()) {
 			UT_NPC_InitConversation("man26_repdip", "", OBJECT_INVALID);
 			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03, 1);
 		}
 		else {
 			if (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02) == FALSE) {
 				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
 				UT_NPC_InitConversation("man26_repdip", "", OBJECT_INVALID);
 			}
 		}
 	}
 }
