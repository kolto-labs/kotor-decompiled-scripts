// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub1(int intParam1);

 void sub1(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_04, intParam1);
 	}
 	return;
 }

 void main() {
 	object oPC = GetFirstPC();
 	sub1(1);
 	ActionPauseConversation();
 	GiveGoldToCreature(oPC, 500);
 	ActionResumeConversation();
 }
