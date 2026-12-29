// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub1();

 int sub1() {
 	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_01);
 }

 int StartingConditional() {
 	object oPC = GetFirstPC();
 	object object3 = GetItemPossessedBy(oPC, "tat20_banthafod");
 	if ((GetIsObjectValid(object3) == TRUE) && (sub1() == 0)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
