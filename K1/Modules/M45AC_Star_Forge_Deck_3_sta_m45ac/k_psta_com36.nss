#include "k_inc_utility"
#include "k_inc_debug"

int StartingConditional() {
	int int1 = 16;
	Db_MyPrintString(((("Spikes = " + IntToString(UT_ReturnSpikePartAmount(0))) + " Cost = ") + IntToString(UT_DeterminesItemCost(int1, 0))));
	if ((UT_ReturnSpikePartAmount(0) >= UT_DeterminesItemCost(int1, 0))) {
		return 1;
	}
	return 0;
}
