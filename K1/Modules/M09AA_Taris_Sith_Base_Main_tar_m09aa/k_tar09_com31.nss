#include "k_inc_debug"
#include "k_inc_utility"

void main() {
	Db_MyPrintString(("Module ID = " + ObjectToString(GetModule())));
	int nSpikeCost = UT_DeterminesItemCost(3, 0);
	UT_RemoveComputerSpikes(nSpikeCost);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_OPEN_DOORS, 1);
	SetLocked(GetObjectByTag("ptar_elevdoor", 0), 0);
}
