#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(8, 0);
	UT_RemoveComputerSpikes(nAmount);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_DEACTIVATE_TURRETS, 1);
	SetGlobalBoolean("Lev_secTurretInact", 1);
}
