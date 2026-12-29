#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	AurPostString(("Align is " + IntToString(nAlign)), 5, 5, 5.0);
	if (((nAlign >= nParam1) && (nAlign <= nParam2))) {
		return 1;
	}
	else {
		return 0;
	}
}
