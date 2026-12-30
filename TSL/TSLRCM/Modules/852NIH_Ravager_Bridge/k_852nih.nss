#include "k_inc_generic"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetPartyLeader())) {
		if (GetLocalBoolean(OBJECT_SELF, 30)) {
			return;
		}
		SetLocalBoolean(OBJECT_SELF, 30, 1);
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		SetFadeUntilScript();
		SetPartyLeader(0xFFFFFFFF);
		object oPC = GetFirstPC();
		object oVisasmarr = GetObjectByTag("visasmarr", 0);
		object oMand = GetObjectByTag("mand", 0);
		object oDarthNihilus = GetObjectByTag("DarthNihilus", 0);
		if (GetIsObjectValid(oDarthNihilus)) {
			AssignCommand(oDarthNihilus, ClearAllActions());
			AssignCommand(oPC, ClearAllActions());
			AssignCommand(oMand, ClearAllActions());
			AssignCommand(oVisasmarr, ClearAllActions());
			AssignCommand(oMand, ActionJumpToObject(GetObjectByTag("WP_mand", 0), 1));
			AssignCommand(oVisasmarr, ActionJumpToObject(GetObjectByTag("WP_visas_warp", 0), 1));
			AssignCommand(oPC, ActionJumpToObject(GetObjectByTag("WP_player_warp", 0), 1));
			SetLockOrientationInDialog(oDarthNihilus, 1);
			DelayCommand(1.0, SetLockOrientationInDialog(oDarthNihilus, 1));
			DelayCommand(1.0, AssignCommand(oDarthNihilus, ActionStartConversation(GetFirstPC(), "852Nih", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
			SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
		}
	}
}
