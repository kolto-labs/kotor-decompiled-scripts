#include "k_inc_utility"

int StartingConditional() {
	if ((UT_DeterminesItemCost(5, 5) <= UT_ReturnSpikePartAmount(5))) {
		return 1;
	}
	return 0;
}
