#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(10, 0);
	UT_RemoveComputerSpikes(int1);
	SetGlobalBoolean("DAN_SSENT", 1);
	UT_MakeInsane("dan16_sent1");
}
