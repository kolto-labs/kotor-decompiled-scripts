// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub1();

 int sub1() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03);
 }

 int StartingConditional() {
 	return ((GetHasSpell(6, GetPCSpeaker()) || GetHasSpell(14, GetPCSpeaker())) && (sub1() == 0));
 }
