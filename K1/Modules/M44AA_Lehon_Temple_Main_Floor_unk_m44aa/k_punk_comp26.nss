#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(3, 0);
	UT_RemoveComputerSpikes(int1);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_OPEN_DOORS, 1);
	SetLocked(GetObjectByTag("unk44_armorydoor", 0), 0);
}
