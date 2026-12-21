#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	Db_MyPrintString(("Module ID = " + ObjectToString(GetModule())));
	int nAmount = UT_DeterminesItemCost(16, 0);
	UT_RemoveComputerSpikes(nAmount);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_OPEN_DOORS, 1);
}
