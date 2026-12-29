// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub1(int intParam1, object objectParam2);

 void sub1(int intParam1, object objectParam2) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(GetArea(objectParam2), SW_PLOT_BOOLEAN_01, intParam1);
 	}
 	return;
 }

 void main() {
 	sub1(1, OBJECT_SELF);
 }
