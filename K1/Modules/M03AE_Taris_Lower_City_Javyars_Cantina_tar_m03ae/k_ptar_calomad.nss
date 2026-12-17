#include "k_inc_utility"

int StartingConditional() {
	int bTalkedTo = UT_GetTalkedToBooleanFlag(OBJECT_SELF);
	return bTalkedTo;
}
