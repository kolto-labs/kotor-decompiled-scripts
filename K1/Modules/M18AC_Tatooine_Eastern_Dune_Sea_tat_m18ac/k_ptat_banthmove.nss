// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub3();

 int sub3() {
 	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_05);
 }

 void main() {
 	object oPC = GetFirstPC();
 	if (((GetBanthaFollowLocal() == 1) && (sub3() == 0)) && (GetDistanceToObject(oPC) > 10.0)) {
 		ActionMoveToObject(oPC, 1, 1.0);
 	}
 }
