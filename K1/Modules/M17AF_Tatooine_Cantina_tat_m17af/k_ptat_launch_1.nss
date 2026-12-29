// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub1(int intParam1);

 void sub1(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_05, intParam1);
 	}
 	return;
 }

 void main() {
 	sub1(1);
 	PlayPazaak(1, "k_ptat_postpazz", 0, 0, OBJECT_INVALID);
 }
