#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	if ((UT_ReturnSpikePartAmount(5) >= UT_DeterminesItemCost(nParam1, 5))) {
		return 1;
	}
	return 0;
}
