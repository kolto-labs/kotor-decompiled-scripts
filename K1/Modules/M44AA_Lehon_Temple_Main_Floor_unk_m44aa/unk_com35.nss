#include "k_inc_utility"

int StartingConditional() {
	int int1 = 10;
	if ((UT_ReturnSpikePartAmount(0) >= UT_DeterminesItemCost(int1, 0))) {
		return 1;
	}
	return 0;
}
