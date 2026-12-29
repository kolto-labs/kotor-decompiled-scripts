// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	object oMan26_repsolshp = GetObjectByTag("man26_repsolshp", 0);
 	int nGlobal = GetGlobalNumber("MAN_SHOP");
 	if (((GetEnteringObject() == GetPartyMemberByIndex(0)) && (UT_GetPlotBooleanFlag(oMan26_repsolshp, SW_PLOT_BOOLEAN_01) == FALSE)) && (nGlobal < 3)) {
 		UT_SetPlotBooleanFlag(oMan26_repsolshp, SW_PLOT_BOOLEAN_01, 1);
 		UT_SetPlotBooleanFlag(oMan26_repsolshp, SW_PLOT_BOOLEAN_02, 1);
 		SetGlobalNumber("MAN_SHOP", (nGlobal + 1));
 		AssignCommand(oMan26_repsolshp, ClearAllActions());
 		AssignCommand(oMan26_repsolshp, ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", ""));
 	}
 }
