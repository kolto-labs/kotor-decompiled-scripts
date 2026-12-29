#include "k_inc_glob_party"

// Prototypes
void sub1(int intParam1);

void sub1(int intParam1) {
	string string1 = GetNPCTag(intParam1);
	object oTarget = GetObjectByTag(string1, 0);
	if (GetIsObjectValid(oTarget)) {
		if (IsObjectPartyMember(oTarget)) {
			return;
		}
		else {
			DestroyObject(oTarget, 0.0, 1, 0.0, 0);
		}
	}
}

void main() {
	AurPostString("Cleaning up extra party member stuff.", 5, 19, 10.0);
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
	SetFadeUntilScript();
	int int1 = 0;
	while (int1 < 12) {
		sub1(int1);
		(int1++);
	}
	SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
	SetGlobalNumber("300NAR_Bounty_Attack", 2);
	ChangeToStandardFaction(GetObjectByTag("ZThug1", 0), 1);
	ChangeToStandardFaction(GetObjectByTag("ZThug2", 0), 1);
	ChangeToStandardFaction(GetObjectByTag("Azanti", 0), 1);
}
