#include "k_inc_utility"

int StartingConditional() {
	int int1 = UT_GetTalkedToBooleanFlag(OBJECT_SELF);
	if ((int1 == 0)) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	}
	return (int1 == 0);
}
