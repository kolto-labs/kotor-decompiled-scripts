#include "k_inc_utility"

void main() {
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
	if ((int7 == 0)) {
		UT_RemoveComputerSpikes(int8);
	}
	else {
		UT_RemoveRepairParts(int8);
	}
}
