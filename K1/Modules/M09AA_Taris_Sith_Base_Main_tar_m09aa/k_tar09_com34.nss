#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(10, 0);
	UT_RemoveComputerSpikes(int1);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_MODIFY_DROID, 1);
	UT_MakeInsane("tar09_wardrd");
}
