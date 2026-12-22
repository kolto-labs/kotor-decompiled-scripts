#include "k_inc_kor35"

void SetUtharTalkedTo(int nUnused) {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, TRUE);
}

void main() {

	SetUtharTalkedTo(TRUE);

	SetLockOrientationInDialog(OBJECT_SELF, TRUE);
	SetLockHeadFollowInDialog(OBJECT_SELF, TRUE);
}
