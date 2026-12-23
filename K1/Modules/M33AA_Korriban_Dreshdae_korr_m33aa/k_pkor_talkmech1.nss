#include "k_inc_utility"

// Prototypes
int sub2(object objectParam1);
int sub1();

int sub2(object objectParam1) {
	int nLocalBool;
	if (GetIsObjectValid(objectParam1)) {
		nLocalBool = GetLocalBoolean(objectParam1, SW_PLOT_HAS_TALKED_TO);
		if ((nLocalBool > 0)) {
			return 1;
		}
	}
	return 0;
}

int sub1() {
	return sub2(OBJECT_SELF);
}

int StartingConditional() {
	int int1 = (sub1() == 1);
	return int1;
}
