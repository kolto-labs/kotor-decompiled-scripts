#include "k_inc_utility"

void main() {
	if ((!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		ActionPlayAnimation(202, 1.0, 0.0);
	}
}
