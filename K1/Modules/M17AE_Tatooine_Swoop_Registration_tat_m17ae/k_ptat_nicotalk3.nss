// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 // Prototypes
 int sub3();

 int sub3() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
 }

 int StartingConditional() {
 	if ((GetCelisNicoInfoLocal() == 1) && (sub3() == 1)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
