#include "k_inc_utility"

int StartingConditional() {
	if (((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0) && (GetGlobalNumber("") == 2))) {
		return 1;
	}
	return 0;
}
