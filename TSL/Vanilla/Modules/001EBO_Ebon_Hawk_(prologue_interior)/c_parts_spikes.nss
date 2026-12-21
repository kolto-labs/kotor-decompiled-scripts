#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	int nParam3 = GetScriptParameter(3);
	int int7;
	int int8;
	if (nParam2) {
		int7 = 0;
	}
	else {
		int7 = 5;
	}
	if (nParam3) {
		int8 = UT_DeterminesItemCost(nParam1, int7);
	}
	else {
		int8 = nParam1;
	}
	AurPostString(((("Spikes = " + IntToString(UT_ReturnSpikePartAmount(int7))) + " Cost = ") + IntToString(int8)), 5, 5, 5.0);
	if ((UT_ReturnSpikePartAmount(int7) >= int8)) {
		return 1;
	}
	return 0;
}
