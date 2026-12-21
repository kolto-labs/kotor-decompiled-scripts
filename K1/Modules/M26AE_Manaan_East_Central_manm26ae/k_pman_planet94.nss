#include "k_inc_man"

int StartingConditional() {
	return (((GetGlobalBoolean("MAN_REPDIQ_DONE") == 0) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 1)) && (GetGlobalNumber("MAN_PLANET_PLOT") == 2));
 }
