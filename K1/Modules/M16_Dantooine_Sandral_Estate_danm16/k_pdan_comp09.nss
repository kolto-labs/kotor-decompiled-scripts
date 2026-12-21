#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(5, 0);
	UT_RemoveComputerSpikes(nAmount);
	SetGlobalBoolean("DAN_ST", 1);
	DelayCommand(0.5, UT_OverloadConduit("st", 10.0, 1));
}
