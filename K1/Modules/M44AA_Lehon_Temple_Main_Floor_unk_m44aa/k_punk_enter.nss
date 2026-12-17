#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	if ((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0)) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	}
}
