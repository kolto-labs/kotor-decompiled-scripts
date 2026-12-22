#include "k_inc_kor35"

void SetTalked(int nValue) {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, nValue);
}

void main() {

	SetTalked(TRUE);
}
