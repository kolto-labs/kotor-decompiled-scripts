#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(10, 0);
	UT_RemoveComputerSpikes(nAmount);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_MODIFY_DROID, 1);
	UT_MakeInsane("tar09_wardrd");
}
