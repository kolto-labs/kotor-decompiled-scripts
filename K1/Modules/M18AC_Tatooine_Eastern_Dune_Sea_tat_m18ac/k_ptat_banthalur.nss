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
 	object oTat18_bantha = GetObjectByTag("tat18_bantha", 0);
 	object oTarget = GetObjectByTag("tat18_bantha", 1);
 	object oTarget2 = GetObjectByTag("tat18_bantha", 2);
 	object oTat18_wp_bantha1 = GetWaypointByTag("tat18_wp_bantha1");
 	object oTat18_wp_bantha2 = GetWaypointByTag("tat18_wp_bantha2");
 	object oTat18_wp_bantha3 = GetWaypointByTag("tat18_wp_bantha3");
 	if (GetTag(oEntering) == "tat18_bantha") {
 		if (sub1() == 0) {
 			sub3(1);
 			sub5(1);
 			AssignCommand(oTat18_bantha, ClearAllActions());
 			AssignCommand(oTarget, ClearAllActions());
 			AssignCommand(oTarget2, ClearAllActions());
 			AssignCommand(oTat18_bantha, ActionMoveToObject(oTat18_wp_bantha1, 0, 1.0));
 			AssignCommand(oTarget, ActionMoveToObject(oTat18_wp_bantha2, 0, 1.0));
 			AssignCommand(oTarget2, ActionMoveToObject(oTat18_wp_bantha3, 0, 1.0));
 			if (GetIsObjectValid(oTat18_11komad_01) == TRUE) {
 				AssignCommand(oTat18_11komad_01, ActionStartConversation(oTat18_11komad_01, "", 0, 0, 1, "", "", "", "", "", ""));
 			}
 			else {
 				ExecuteScript("k_ptat_spwnkrayt", OBJECT_SELF, 0xFFFFFFFF);
 			}
 			DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
 		}
 	}
 }
