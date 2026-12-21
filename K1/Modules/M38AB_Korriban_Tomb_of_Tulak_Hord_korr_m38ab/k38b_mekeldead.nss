#include "k_inc_utility"

// Prototypes
int sub1();

int sub1() {
	return GetGlobalNumber("KOR38B_MEKEL_TORTURE");
}

int StartingConditional() {
	int int1 = sub1();
	if ((int1 == 3)) {
		return 1;
	}
	else {
		return 0;
	}
}
