#include "k_inc_kas"

int StartingConditional() {
	if ((((GetPoachersKilledLocal(GetArea(OBJECT_SELF)) == 1) || (GetPoachersRunoffLocal(GetArea(OBJECT_SELF)) == 1)) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 1))) {
		return 1;
	}
	else {
		return 0;
	}
}
