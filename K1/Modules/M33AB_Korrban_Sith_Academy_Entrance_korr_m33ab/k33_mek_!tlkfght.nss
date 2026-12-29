#include "k_inc_utility"

// Prototypes
int sub1();

int sub1() {
	return UT_GetTalkedToBooleanFlag(OBJECT_SELF);
}

int StartingConditional() {
	int int1 = (sub1() == 0);
	return int1;
}
