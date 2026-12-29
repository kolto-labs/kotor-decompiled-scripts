// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub1();

 int sub1() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_05);
 }

 int StartingConditional() {
 	int int1 = ((sub1() == 1) && (GetLastPazaakResult() == 1));
 	return int1;
 }
