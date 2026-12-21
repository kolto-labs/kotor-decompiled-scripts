#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	if (((GetEnteringObject() == oPC) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0))) {
		object oSta_Jedi001 = GetObjectByTag("sta_Jedi001", 0);
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		AssignCommand(oSta_Jedi001, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", ""));
	}
}
