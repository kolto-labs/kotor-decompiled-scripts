#include "k_inc_utility"

int StartingConditional() {
	if (GetLocalBoolean(OBJECT_SELF, 40)) {
		return 0;
	}
	SetLocalBoolean(OBJECT_SELF, 40, 1);
	int int2 = 3;
	int int3 = 5;
	int int4 = 8;
	int int5 = 10;
	int int6 = 2;
	int int7 = 1;
	int int8 = 4;
	int int9 = 4;
	int int10 = 5;
	int int11 = 6;
	SetCustomToken(31, IntToString(UT_DeterminesItemCost(3, 0)));
	SetCustomToken(32, IntToString(UT_DeterminesItemCost(5, 0)));
	SetCustomToken(33, IntToString(UT_DeterminesItemCost(8, 0)));
	SetCustomToken(34, IntToString(UT_DeterminesItemCost(10, 0)));
	SetCustomToken(35, IntToString(UT_DeterminesItemCost(2, 0)));
	SetCustomToken(41, IntToString(UT_DeterminesItemCost(1, 5)));
	SetCustomToken(42, IntToString(UT_DeterminesItemCost(4, 5)));
	SetCustomToken(43, IntToString(UT_DeterminesItemCost(4, 5)));
	SetCustomToken(44, IntToString(UT_DeterminesItemCost(5, 5)));
	SetCustomToken(45, IntToString(UT_DeterminesItemCost(6, 5)));
	return 1;
}
