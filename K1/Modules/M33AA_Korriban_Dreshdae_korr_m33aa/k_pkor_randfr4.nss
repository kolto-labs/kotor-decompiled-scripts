#include "k_inc_utility"

// Prototypes
void sub2(int intParam1);
int sub1();

void sub2(int intParam1) {
	SetGlobalNumber("KOR_FREIGHT_RAND", intParam1);
}

int sub1() {
	return GetGlobalNumber("KOR_FREIGHT_RAND");
}

int StartingConditional() {
	int int1 = sub1();
	if (((int1 != 4) && (d100(1) > 50))) {
		sub2(4);
		return 1;
	}
	return 0;
}
