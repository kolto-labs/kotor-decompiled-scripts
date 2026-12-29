#include "k_inc_utility"

// Prototypes
int sub3();
int sub1();

int sub3() {
	return GetGlobalBoolean("KOR_PORT_OPEN");
}

int sub1() {
	return UT_GetTalkedToBooleanFlag(OBJECT_SELF);
}

int StartingConditional() {
	int int1 = ((sub1() == 1) && (sub3() == 0));
	return int1;
}
