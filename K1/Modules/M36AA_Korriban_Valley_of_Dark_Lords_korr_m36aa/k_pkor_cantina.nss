#include "k_inc_utility"

// Prototypes
int sub1();

int sub1() {
	return GetGlobalBoolean("KOR_DAK_LEAVE");
}

int StartingConditional() {
	int int1 = (sub1() == 1);
	return int1;
}
