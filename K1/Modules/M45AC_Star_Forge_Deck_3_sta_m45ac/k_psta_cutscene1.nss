#include "k_inc_utility"

void main() {
	int nGlobal = GetGlobalNumber("G_FinalChoice");
	object oNearestSta_bastila = GetNearestObjectByTag("sta_bastila", OBJECT_SELF, 1);
	object oNearestSta_sith1 = GetNearestObjectByTag("sta_sith1", OBJECT_SELF, 1);
	object oNPC = GetPartyMemberByIndex(0);
	object oPartyMember = GetPartyMemberByIndex(1);
	object object9 = GetPartyMemberByIndex(2);
	object oSta45c_darkscene = GetObjectByTag("sta45c_darkscene", 0);
	object oSta45c_lghtscene = GetObjectByTag("sta45c_lghtscene", 0);
	SetLockOrientationInDialog(oNPC, 1);
	SetLockOrientationInDialog(oPartyMember, 1);
	SetLockOrientationInDialog(object9, 1);
	if (((nGlobal == 1) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		AssignCommand(oSta45c_darkscene, ActionStartConversation(OBJECT_SELF, "", 0, 0, 0, "", "", "", "", "", ""));
	}
	else {
		if (((nGlobal == 2) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)))) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			AssignCommand(oSta45c_lghtscene, ActionStartConversation(OBJECT_SELF, "", 0, 0, 0, "", "", "", "", "", ""));
		}
	}
}
