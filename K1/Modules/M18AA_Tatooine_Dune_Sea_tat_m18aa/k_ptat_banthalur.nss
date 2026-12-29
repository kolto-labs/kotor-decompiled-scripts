// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub5(int intParam1);
 void sub3(int intParam1);
 int sub1();

 void sub5(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_06, intParam1);
 	}
 	return;
 }

 void sub3(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_05, intParam1);
 	}
 	return;
 }

 int sub1() {
 	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_05);
 }

 void main() {
 	object oEntering = GetEnteringObject();
 	object oPC = GetFirstPC();
 	object oTat18_11komad_01 = GetObjectByTag("tat18_11komad_01", 0);
 	if (GetTag(oEntering) == "tat18_bantha") {
 		AssignCommand(oEntering, ClearAllActions());
 		if (sub1() == 0) {
 			sub3(1);
 			sub5(1);
 			AssignCommand(oTat18_11komad_01, ActionStartConversation(oTat18_11komad_01, "", 0, 0, 1, "", "", "", "", "", ""));
 		}
 	}
 }
