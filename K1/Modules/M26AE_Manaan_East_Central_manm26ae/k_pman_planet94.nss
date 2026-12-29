// GetStringByStrRef hotfix

#include "k_inc_man"

 int StartingConditional() {
 	return (((GetGlobalBoolean("MAN_REPDIQ_DONE") == FALSE) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == TRUE)) && (GetGlobalNumber("MAN_PLANET_PLOT") == 2));
 }
