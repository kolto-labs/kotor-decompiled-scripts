#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	Db_MyPrintString(("Module ID = " + ObjectToString(GetModule())));
	int int1 = UT_DeterminesItemCost(3, 0);
	UT_RemoveComputerSpikes(int1);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_OPEN_DOORS, 1);
	object oAreaObject = GetFirstObjectInArea(GetArea(OBJECT_SELF), 8);
	while (GetIsObjectValid(oAreaObject)) {
		if (((!GetPlotFlag(oAreaObject)) && (oAreaObject != GetObjectByTag("HighSecurityDoorRing", 0)))) {
			SetLocked(oAreaObject, 0);
			AssignCommand(oAreaObject, ActionOpenDoor(oAreaObject));
		}
		oAreaObject = GetNextObjectInArea(GetArea(OBJECT_SELF), 8);
	}
}
