#include "k_inc_utility"

int StartingConditional() {
	if (((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0) && (GetGlobalBoolean("UNK_REDHOSTILE") == 0))) {
		return 1;
	}
	return 0;
}
