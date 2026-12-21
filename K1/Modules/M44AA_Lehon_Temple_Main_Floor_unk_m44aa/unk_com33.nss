#include "k_inc_utility"

void main() {
	int nSpikeCost = UT_DeterminesItemCost(8, 0);
	UT_RemoveComputerSpikes(nSpikeCost);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_DEACTIVATE_TURRETS, 1);
	UT_StunDroids("unk44_turret");
}
