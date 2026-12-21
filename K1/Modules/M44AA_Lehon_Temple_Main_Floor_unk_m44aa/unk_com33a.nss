#include "k_inc_utility"

void main() {
	int nSpikeCost = UT_DeterminesItemCost(8, 0);
	UT_RemoveComputerSpikes(nSpikeCost);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_DEACTIVATE_DROIDS, 1);
	UT_StunDroids("unk44_sithptla");
	UT_StunDroids("unk44_sithptlb");
	UT_StunDroids("unk44_sithptlc");
	UT_StunDroids("unk44_sithptld");
	UT_StunDroids("unk44_sithptle");
}
