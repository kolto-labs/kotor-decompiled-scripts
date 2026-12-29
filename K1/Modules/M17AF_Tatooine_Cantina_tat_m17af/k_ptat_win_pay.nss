// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub10(int intParam1);
 void sub9(int intParam1);
 void sub8(int intParam1);
 int sub7();
 int sub6();
 int sub4();
 void sub3(int intParam1);
 void sub1(int intParam1);

 void sub10(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, intParam1);
 	}
 	return;
 }

 void sub9(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03, intParam1);
 	}
 	return;
 }

 void sub8(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_04, intParam1);
 	}
 	return;
 }

 int sub7() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_04);
 }

 int sub6() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03);
 }

 int sub4() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
 }

 void sub3(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_05, intParam1);
 	}
 	return;
 }

 void sub1(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
 	}
 	return;
 }

 void main() {
 	object oPC = GetFirstPC();
 	sub1(0);
 	sub3(0);
 	if (((sub4() == 1) && (sub6() == 1)) && (sub7() == 0)) {
 		GiveGoldToCreature(oPC, 500);
 		sub8(1);
 	}
 	if ((sub4() == 1) && (sub6() == 0)) {
 		GiveGoldToCreature(oPC, 200);
 		sub9(1);
 	}
 	if (sub4() == 0) {
 		GiveGoldToCreature(oPC, 50);
 		sub10(1);
 	}
 }
