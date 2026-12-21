#include "k_inc_glob_party"

void RemoveInactivePartyMember(int nNPC) {
	string sMemberTag = GetNPCTag(nNPC);
	object oMember = GetObjectByTag(sMemberTag, 0);
	if (GetIsObjectValid(oMember)) {
		if (IsObjectPartyMember(oMember)) {
			return;
		}
		else {
			DestroyObject(oMember, 0.0, 1, 0.0, 0);
		}
	}
}

void main() {
	AurPostString("Cleaning up extra party member stuff.", 5, 19, 10.0);
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
	SetFadeUntilScript();
	int nNPC = 0;
	while ((nNPC < 12)) {
		RemoveInactivePartyMember(nNPC);
		(nNPC++);
	}
	SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
	SetGlobalNumber("300NAR_Bounty_Attack", 2);
	ChangeToStandardFaction(GetObjectByTag("ZThug1", 0), 1);
	ChangeToStandardFaction(GetObjectByTag("ZThug2", 0), 1);
	ChangeToStandardFaction(GetObjectByTag("Azanti", 0), 1);
}
