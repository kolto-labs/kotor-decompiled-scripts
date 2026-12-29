#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(0);
	object oSta_bastila = GetObjectByTag("sta_bastila", 0);
	object oSta_invis_bastila = GetObjectByTag("sta_invis_bastila", 0);
	if ((((GetEnteringObject() == oNPC) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0)) && GetIsObjectValid(oSta_bastila))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		AssignCommand(oSta_invis_bastila, ActionStartConversation(OBJECT_SELF, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
