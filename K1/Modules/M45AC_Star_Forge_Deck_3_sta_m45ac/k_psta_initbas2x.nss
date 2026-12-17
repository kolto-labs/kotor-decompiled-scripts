#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oPC = GetFirstPC();
	object oNearestBastila = GetNearestObjectByTag("Bastila", OBJECT_SELF, 1);
	object oSta_invis_med_conv = GetObjectByTag("sta_invis_med_conv", 0);
	object oPartyMember = GetPartyMemberByIndex(1);
	object object11 = GetPartyMemberByIndex(2);
	if (((((GetLastOpenedBy() == oNPC) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) && GetIsObjectValid(oNearestBastila)) && (GetGlobalNumber("STA_SITH_DEAD") >= 3))) {
		CancelCombat(oNPC);
		CancelCombat(oPartyMember);
		CancelCombat(object11);
		AssignCommand(oNPC, ClearAllActions());
		AssignCommand(oPartyMember, ClearAllActions());
		AssignCommand(object11, ClearAllActions());
		SetGlobalBoolean("G_Sta_Bastila_Leave", 1);
		NoClicksFor(1.7);
		DelayCommand(1.5, AssignCommand(oSta_invis_med_conv, ActionStartConversation(oSta_invis_med_conv, "", 0, 0, 0, "", "", "", "", "", "")));
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
	}
}
