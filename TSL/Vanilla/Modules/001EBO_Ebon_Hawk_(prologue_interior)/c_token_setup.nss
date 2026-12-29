#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	int nParam3 = GetScriptParameter(3);
	int nParam4 = GetScriptParameter(4);
	int int9;
	int int10;
	if (nParam3) {
		if (nParam2) {
			int9 = 0;
		}
		else {
			int9 = 5;
		}
		int10 = UT_DeterminesItemCost(nParam1, int9);
	}
	else {
		int10 = nParam1;
	}
	if ((!nParam4)) {
		nParam4 = nParam1;
	}
	SetCustomToken(nParam4, IntToString(int10));
	return 1;
}
