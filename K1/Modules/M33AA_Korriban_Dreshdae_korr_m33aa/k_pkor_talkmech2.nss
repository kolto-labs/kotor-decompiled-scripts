#include "k_inc_utility"

void sub1(int intParam1);

void sub1(int intParam1) {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, intParam1);
}

void main() {
	sub1(1);
}
