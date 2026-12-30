#include "k_inc_generic"

void main() {
	object oEntering = GetEnteringObject();
	if ((!GetIsPartyLeader(oEntering))) {
		return;
	}
	if ((GetGlobalNumber("401DXN_Zhug_Talked") == 1)) {
		return;
	}
	object oDezanti;
	object oTdroid3;
	object oWp_tdtp_3;
	oDezanti = GetObjectByTag("dezanti", 0);
	SetGlobalNumber("401DXN_Zhug_Talked", 1);
	DestroyObject(GetObjectByTag("Atton", 0), 0.0, 1, 0.0, 0);
	oTdroid3 = GetObjectByTag("tdroid", 0);
	oWp_tdtp_3 = GetObjectByTag("wp_tdtp_1", 0);
	if (GetLocalBoolean(oTdroid3, 19)) {
		AssignCommand(oTdroid3, ClearAllActions());
		GN_ResetDroidDeactivationState(oTdroid3);
		AssignCommand(oTdroid3, ActionJumpToObject(oWp_tdtp_3, 1));
		DelayCommand(0.5, AssignCommand(oTdroid3, ActionMoveToObject(GetObjectByTag("wp_tdtp_dest", 0), 0, 1.0)));
	}
	oTdroid3 = GetObjectByTag("tdroid2", 0);
	oWp_tdtp_3 = GetObjectByTag("wp_tdtp_2", 0);
	if (GetLocalBoolean(oTdroid3, 19)) {
		AssignCommand(oTdroid3, ClearAllActions());
		GN_ResetDroidDeactivationState(oTdroid3);
		AssignCommand(oTdroid3, ActionJumpToObject(oWp_tdtp_3, 1));
		DelayCommand(0.5, AssignCommand(oTdroid3, ActionMoveToObject(GetObjectByTag("wp_tdtp_dest2", 0), 0, 1.0)));
	}
	oTdroid3 = GetObjectByTag("tdroid3", 0);
	oWp_tdtp_3 = GetObjectByTag("wp_tdtp_3", 0);
	if (GetLocalBoolean(oTdroid3, 19)) {
		AssignCommand(oTdroid3, ClearAllActions());
		GN_ResetDroidDeactivationState(oTdroid3);
		AssignCommand(oTdroid3, ActionJumpToObject(oWp_tdtp_3, 1));
		DelayCommand(0.5, AssignCommand(oTdroid3, ActionMoveToObject(GetObjectByTag("wp_tdtp_dest3", 0), 0, 1.0)));
	}
	AssignCommand(oDezanti, ActionStartConversation(oEntering, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
}
