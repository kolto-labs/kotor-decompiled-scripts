#include "k_inc_utility"

void main() {
	if ((!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		BarkString(OBJECT_INVALID, 26013);
	}
}
