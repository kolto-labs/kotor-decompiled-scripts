#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oSta_trg_lockeast = GetObjectByTag("sta_trg_lockeast", 0);
	if ((((GetEnteringObject() == oNPC) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) && (!UT_GetPlotBooleanFlag(oSta_trg_lockeast, SW_PLOT_BOOLEAN_01)))) {
		object oSta_dor_lockwest = GetObjectByTag("sta_dor_lockwest", 0);
		AssignCommand(oSta_dor_lockwest, ActionCloseDoor(oSta_dor_lockwest));
		SetLocked(oSta_dor_lockwest, 1);
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
	}
}
