#include "k_inc_utility"

int StartingConditional() {
	int int1;
	int nAmount = UT_DeterminesItemCost(5, 0);
	int int4 = UT_ReturnSpikePartAmount(0);
	if ((nAmount > int4)) {
		int1 = 0;
	}
	else {
		if ((nAmount != 0)) {
			UT_RemoveComputerSpikes(nAmount);
		}
		int1 = 1;
	}
	return int1;
}
