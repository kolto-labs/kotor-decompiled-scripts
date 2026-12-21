#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oSta_trg_lockwest = GetObjectByTag("sta_trg_lockwest", 0);
	if ((((GetEnteringObject() == oNPC) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) && (!UT_GetPlotBooleanFlag(oSta_trg_lockwest, SW_PLOT_BOOLEAN_01)))) {
		object oSta_dor_lockeast = GetObjectByTag("sta_dor_lockeast", 0);
		AssignCommand(oSta_dor_lockeast, ActionCloseDoor(oSta_dor_lockeast));
		SetLocked(oSta_dor_lockeast, 1);
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
	}
}
