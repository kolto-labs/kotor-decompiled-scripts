#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(8, 0);
	UT_RemoveComputerSpikes(int1);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_DEACTIVATE_TURRETS, 1);
	UT_MakeNeutral("man28aa_turret01");
	UT_MakeNeutral("man28_turret02");
}
