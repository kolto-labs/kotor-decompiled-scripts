#include "k_inc_utility"

void main() {
	if ((GetGlobalNumber("351NAR_G0T0_Ship") > 0)) {
		return;
	}
	if ((!GetIsPC(GetEnteringObject()))) {
		return;
	}
	if ((!IsDark())) {
		return;
	}
	if ((GetGlobalNumber("300NAR_Bounty_Attack") != 1)) {
		return;
	}
	if (GetLocalBoolean(OBJECT_SELF, 31)) {
		return;
	}
	object oWP_HANHARR = GetObjectByTag("WP_HANHARR", 0);
	CreateObject(1, "p_hanharr", GetLocation(oWP_HANHARR), 0);
	object oHanharr = GetObjectByTag("Hanharr", 0);
	object oTr_hanharrconv = GetObjectByTag("tr_hanharrconv", 0);
	if (GetIsObjectValid(oHanharr)) {
		SetLocalBoolean(OBJECT_SELF, 31, 1);
		object oRod_Jekk = GetObjectByTag("Rod_Jekk", 0);
		object oTran_Jekk = GetObjectByTag("Tran_Jekk", 0);
		object oTr_jekkdoor = GetObjectByTag("tr_jekkdoor", 0);
		DestroyObject(oRod_Jekk, 0.0, 0, 0.0, 0);
		DestroyObject(oTran_Jekk, 0.0, 0, 0.0, 0);
		DestroyObject(oTr_jekkdoor, 0.0, 0, 0.0, 0);
		AssignCommand(oHanharr, ClearAllActions());
		AssignCommand(oTr_hanharrconv, ActionStartConversation(GetFirstPC(), "HanhBoun", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}
