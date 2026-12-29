// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub3(int intParam1);
 int sub1();

 void sub3(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_02, intParam1);
 	}
 	return;
 }

 int sub1() {
 	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_02);
 }

 void main() {
 	object oPC = GetFirstPC();
 	object object3 = GetModuleItemAcquired();
 	object object5 = GetItemPossessedBy(oPC, GetTag(object3));
 	object oTat18_11komad_01 = GetObjectByTag("tat18_11komad_01", 0);
 	if ((((GetIsObjectValid(object5) == TRUE) && (GetTag(object3) == "tat18_dragonprl")) && (GetIsObjectValid(oTat18_11komad_01) == TRUE)) && (sub1() == 0)) {
 		sub3(1);
 		AssignCommand(oPC, ClearAllActions());
 		AssignCommand(oPC, JumpToObject(oTat18_11komad_01, 1));
 		AssignCommand(oTat18_11komad_01, DelayCommand(0.5, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "")));
 	}
 }
