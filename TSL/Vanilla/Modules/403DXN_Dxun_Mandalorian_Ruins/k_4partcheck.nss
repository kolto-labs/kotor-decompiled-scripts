#include "k_inc_utility"

int StartingConditional() {
	int int1 = 4;
	if ((UT_ReturnSpikePartAmount(5) >= UT_DeterminesItemCost(int1, 5))) {
		return 1;
	}
	return 0;
}
