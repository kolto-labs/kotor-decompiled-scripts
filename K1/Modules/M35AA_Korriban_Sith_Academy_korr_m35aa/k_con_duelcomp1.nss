#include "k_inc_utility"

int StartingConditional() {
	int int1 = 3;
	int int2 = 5;
	int int3 = 3;
	SetCustomToken(31, IntToString(UT_DeterminesItemCost(3, 0)));
	SetCustomToken(32, IntToString(UT_DeterminesItemCost(5, 0)));
	SetCustomToken(33, IntToString(UT_DeterminesItemCost(3, 0)));
	return 1;
}
