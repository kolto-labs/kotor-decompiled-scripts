#include "k_inc_utility"

int StartingConditional() {
	int bTalkedTo = UT_GetTalkedToBooleanFlag(GetNearestObjectByTag("lev40_cell08", OBJECT_SELF, 1));
	return bTalkedTo;
}
