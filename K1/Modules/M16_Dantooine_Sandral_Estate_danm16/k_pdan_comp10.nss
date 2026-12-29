#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(5, 0);
	UT_RemoveComputerSpikes(nAmount);
	SetGlobalBoolean("DAN_RE", 1);
	DelayCommand(0.5, UT_OverloadConduit("re", 7.0, 1));
}
