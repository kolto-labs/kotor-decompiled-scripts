#include "k_inc_utility"
#include "k_inc_debug"

int StartingConditional() {
	int nBaseSpikeCost = 16;
	Db_MyPrintString(((("Spikes = " + IntToString(UT_ReturnSpikePartAmount(0))) + " Cost = ") + IntToString(UT_DeterminesItemCost(nBaseSpikeCost, 0))));
	if ((UT_ReturnSpikePartAmount(0) >= UT_DeterminesItemCost(nBaseSpikeCost, 0))) {
		return 1;
	}
	return 0;
}
