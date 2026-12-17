#include "k_inc_utility"

int StartingConditional() {
	int bTalkedTo = UT_GetTalkedToBooleanFlag(OBJECT_SELF);
	if ((bTalkedTo == 0)) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	}
	return (bTalkedTo == 0);
}
