#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(8, 0);
	UT_RemoveComputerSpikes(int1);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_DEACTIVATE_DROIDS, 1);
	UT_MakeNeutral("unk44_sithptla");
	UT_MakeNeutral("unk44_sithptlb");
	UT_MakeNeutral("unk44_sithptlc");
	UT_MakeNeutral("unk44_sithptld");
	UT_MakeNeutral("unk44_sithptle");
}
