// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub3(int intParam1);
 int sub1();

 void sub3(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_01, intParam1);
 	}
 	return;
 }

 int sub1() {
 	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_01);
 }

 void main() {
 	object oEntering = GetEnteringObject();
 	if ((sub1() == 1) && (GetIsPC(oEntering) == TRUE)) {
 		sub3(0);
 	}
 }
