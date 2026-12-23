#include "k_inc_utility"

// Prototypes
int sub1();

int sub1() {
	return GetGlobalNumber("KOR_KNOW_EXCAV");
}

int StartingConditional() {
	int int1 = (sub1() == 1);
	return int1;
}
