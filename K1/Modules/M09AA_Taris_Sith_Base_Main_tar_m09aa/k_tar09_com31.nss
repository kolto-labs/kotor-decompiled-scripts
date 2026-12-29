#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	Db_MyPrintString(("Module ID = " + ObjectToString(GetModule())));
	int int1 = UT_DeterminesItemCost(3, 0);
	UT_RemoveComputerSpikes(int1);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_OPEN_DOORS, 1);
	SetLocked(GetObjectByTag("ptar_elevdoor", 0), 0);
}
