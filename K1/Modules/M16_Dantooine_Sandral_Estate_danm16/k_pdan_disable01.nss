#include "k_inc_utility"

void main() {
	int nSpikeCost = UT_DeterminesItemCost(8, 0);
	UT_RemoveComputerSpikes(nSpikeCost);
	SetGlobalBoolean("DAN_NSENT", 1);
	UT_StunDroids("dan16_sent2");
}
