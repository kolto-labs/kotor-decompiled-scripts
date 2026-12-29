#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oNearestZaalbar = GetNearestObjectByTag("Zaalbar", OBJECT_SELF, 1);
	if ((((GetEnteringObject() == oNearestZaalbar) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) && GetGlobalBoolean("Unk_ZaalbarInsane"))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		SetPartyLeader(0xFFFFFFFF);
		RemovePartyMember(8);
		RemoveAvailableNPC(8);
		AssignCommand(oNearestZaalbar, ActionStartConversation(oPC, "k_sta_zaalbar", 0, 0, 0, "", "", "", "", "", ""));
	}
}
