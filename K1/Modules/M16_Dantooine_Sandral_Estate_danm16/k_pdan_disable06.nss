#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(10, 0);
	UT_RemoveComputerSpikes(nAmount);
	SetGlobalBoolean("DAN_SSENT", 1);
	UT_MakeInsane("dan16_sent1");
}
