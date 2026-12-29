#include "k_inc_utility"

int StartingConditional() {
	int int1 = 3;
	int int2 = 5;
	int int3 = 8;
	int int4 = 10;
	int int5 = 8;
	int int6 = 16;
	int int7 = 30;
	SetCustomToken(31, IntToString(UT_DeterminesItemCost(3, 0)));
	SetCustomToken(32, IntToString(UT_DeterminesItemCost(5, 0)));
	SetCustomToken(33, IntToString(UT_DeterminesItemCost(8, 0)));
	SetCustomToken(34, IntToString(UT_DeterminesItemCost(10, 0)));
	SetCustomToken(35, IntToString(UT_DeterminesItemCost(8, 0)));
	SetCustomToken(36, IntToString(UT_DeterminesItemCost(16, 0)));
	SetCustomToken(37, IntToString(UT_DeterminesItemCost(30, 0)));
	return 1;
}
