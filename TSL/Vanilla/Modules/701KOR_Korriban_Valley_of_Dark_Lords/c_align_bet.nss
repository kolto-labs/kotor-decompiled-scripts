#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= nParam1) && (nAlign <= nParam2))) {
		return 1;
	}
	else {
		return 0;
	}
}
