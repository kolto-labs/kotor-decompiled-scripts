#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oSta_trg_cutscne2 = GetObjectByTag("sta_trg_cutscne2", 0);
	if ((((GetEnteringObject() == oNPC) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) && (!UT_GetPlotBooleanFlag(oSta_trg_cutscne2, SW_PLOT_BOOLEAN_01)))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		AssignCommand(GetObjectByTag("sta45b_cutscene1", 0), ActionStartConversation(OBJECT_SELF, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
