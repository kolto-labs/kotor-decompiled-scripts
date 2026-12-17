#include "k_inc_kor35"

int GetTalked() {
	return UT_GetTalkedToBooleanFlag(OBJECT_SELF);
}

int StartingConditional() {

	int nLocal = GetTalked() == FALSE;

	return nLocal;
}
