#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(8, 0);
	UT_RemoveComputerSpikes(nAmount);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_DEACTIVATE_DROIDS, 1);
	SetGlobalBoolean("MAN_OFF_SEN", 1);
	SignalEvent(GetObjectByTag("man28_shield", 0), EventUserDefined(10));
}
