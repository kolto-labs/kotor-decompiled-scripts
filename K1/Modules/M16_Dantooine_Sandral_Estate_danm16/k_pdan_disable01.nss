#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(8, 0);
	UT_RemoveComputerSpikes(int1);
	SetGlobalBoolean("DAN_NSENT", 1);
	UT_MakeNeutral("dan16_sent2");
}
