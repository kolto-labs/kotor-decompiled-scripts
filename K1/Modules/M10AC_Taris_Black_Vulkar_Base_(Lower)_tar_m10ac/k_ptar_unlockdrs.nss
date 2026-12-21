#include "k_inc_debug"
#include "k_inc_utility"

void main() {
	Db_MyPrintString(("Module ID = " + ObjectToString(GetModule())));
	int nSpikeCost = UT_DeterminesItemCost(3, 0);
	UT_RemoveComputerSpikes(nSpikeCost);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_OPEN_DOORS, 1);
	object oAreaObject = GetFirstObjectInArea(GetArea(OBJECT_SELF), 8);
	while (GetIsObjectValid(oAreaObject)) {
		if ((!GetPlotFlag(oAreaObject))) {
			SetLocked(oAreaObject, 0);
			AssignCommand(oAreaObject, ActionOpenDoor(oAreaObject));
		}
		oAreaObject = GetNextObjectInArea(GetArea(OBJECT_SELF), 8);
	}
	SetLocked(GetObjectByTag("tar10_dockdoor", 0), 0);
}
