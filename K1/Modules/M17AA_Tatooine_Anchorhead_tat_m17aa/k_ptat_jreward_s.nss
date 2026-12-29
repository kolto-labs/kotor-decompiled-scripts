// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub1(int intParam1);

 void sub1(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03, intParam1);
 	}
 	return;
 }

 void main() {
 	object oPC = GetFirstPC();
 	object object3 = GetItemPossessedBy(OBJECT_SELF, "G_I_FRARMBNDS04");
 	sub1(1);
 	ActionPauseConversation();
 	CreateItemOnObject("G_I_FRARMBNDS04", GetFirstPC(), 1);
 	ActionResumeConversation();
 }
