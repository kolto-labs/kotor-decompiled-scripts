// GetStringByStrRef hotfix

#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_man_swoop_early"

 void sub1(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, intParam1);
 	}
 }

 void main() {
 	object oPC = GetFirstPC();
 	sub1(1);
 	TakeGoldFromCreature(50, oPC, 0);
 }
