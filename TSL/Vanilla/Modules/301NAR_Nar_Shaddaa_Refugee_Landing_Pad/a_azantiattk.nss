#include "k_inc_glob_party"

// Prototypes
void sub1(int intParam1);

void sub1(int intParam1) {
	string string1 = GetNPCTag(intParam1);
	object oTarget = GetObjectByTag(string1, 0);
	if (GetIsObjectValid(oTarget) && (intParam1 != 0)) {
		if (IsObjectPartyMember(oTarget)) {
			RemoveNPCFromPartyToBase(intParam1);
		}
		else {
			DestroyObject(oTarget, 0.0, 1, 0.0, 0);
		}
	}
}

void main() {
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
	SetFadeUntilScript();
	SetGlobalNumber("300NAR_Bounty_Attack", 2);
	ChangeToStandardFaction(GetObjectByTag("ZThug1", 0), 1);
	ChangeToStandardFaction(GetObjectByTag("ZThug2", 0), 1);
	ChangeToStandardFaction(GetObjectByTag("Azanti", 0), 1);
	SetGlobalBoolean("303NAR_SWITCH_TO_PC", 1);
	AurPostString("CLEARING PARTY FROM MAP!", 5, 20, 10.0);
	int int1 = 1;
	while (int1 < 12) {
		sub1(int1);
		(int1++);
	}
	SetAreaUnescapable(1);
	SetGlobalFadeIn(0.5, 1.0, 0.0, 0.0, 0.0);
	DestroyObject(GetObjectByTag("ZThug1", 0), 0.0, 0, 0.0, 0);
	DestroyObject(GetObjectByTag("ZThug2", 0), 0.0, 0, 0.0, 0);
	DestroyObject(GetObjectByTag("Azanti", 0), 0.0, 0, 0.0, 0);
	SetGlobalBoolean("301NAR_Zhug_Attack", 0);
	if (GetGlobalNumber("303NAR_Hanharr_Side") == 1) {
		StartNewModule("303NAR", "WP_PC_HAN_JEKK_0", "", "", "", "", "", "");
	}
	else {
		StartNewModule("303NAR", "WP_PC_MIRA_APT_0", "", "", "", "", "", "");
	}
	return;
}
