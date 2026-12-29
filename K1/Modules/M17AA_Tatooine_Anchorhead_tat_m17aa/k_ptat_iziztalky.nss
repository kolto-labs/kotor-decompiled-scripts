#include "k_inc_tat"

 int StartingConditional() {
 	if ((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 1)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
