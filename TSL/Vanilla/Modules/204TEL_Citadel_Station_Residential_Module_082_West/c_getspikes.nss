#include "k_inc_utility"

int StartingConditional() {
	int int1;
	int int2 = UT_DeterminesItemCost(5, 0);
	int int4 = UT_ReturnSpikePartAmount(0);
	if ((int2 > int4)) {
		int1 = 0;
	}
	else {
		if ((int2 != 0)) {
			UT_RemoveComputerSpikes(int2);
		}
		int1 = 1;
	}
	return int1;
}
