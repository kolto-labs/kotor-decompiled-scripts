// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub1(int intParam1);

 void sub1(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_03, intParam1);
 	}
 	return;
 }

 void main() {
 	sub1(1);
 	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
 }
