#include "k_inc_utility"

// Prototypes
int sub1();

int sub1() {
	return GetGlobalNumber("KOR_YUTHURA1");
}

int StartingConditional() {
	int int1 = (sub1() == 3);
	return int1;
}
