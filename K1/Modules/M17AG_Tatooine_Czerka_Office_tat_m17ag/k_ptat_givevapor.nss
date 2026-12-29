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
 	object oSpeaker = GetPCSpeaker();
 	CreateItemOnObject("tat17_vaporator", oSpeaker, 1);
 	sub1(1);
 }
