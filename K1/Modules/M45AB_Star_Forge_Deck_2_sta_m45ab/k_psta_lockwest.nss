#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oSta_trg_lockeast = GetObjectByTag("sta_trg_lockeast", 0);
	if ((((GetEnteringObject() == oNPC) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) && (!UT_GetPlotBooleanFlag(oSta_trg_lockeast, SW_PLOT_BOOLEAN_01)))) {
		object oSta45b_west_45a = GetObjectByTag("sta45b_west_45a", 0);
		AssignCommand(oSta45b_west_45a, ActionCloseDoor(oSta45b_west_45a));
		SetLocked(oSta45b_west_45a, 1);
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
	}
}
