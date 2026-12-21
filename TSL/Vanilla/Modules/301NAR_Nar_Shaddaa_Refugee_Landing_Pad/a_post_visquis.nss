#include "k_inc_glob_party"

void ReturnAttonToBase() {
	RemoveNPCFromPartyToBase(NPC_ATTON);
}

void ClearPartyMemberExceptAtton(int nNPC) {
	string sMemberTag = GetNPCTag(nNPC);
	object oMember = GetObjectByTag(sMemberTag, 0);
	if ((GetIsObjectValid(oMember) && (nNPC != 0))) {
		if (IsObjectPartyMember(oMember)) {
			RemoveNPCFromPartyToBase(nNPC);
		}
		else {
			DestroyObject(oMember, 0.0, 1, 0.0, 0);
		}
	}
}

void main() {
	AurPostString("CLEARING PARTY FROM MAP!", 5, 20, 10.0);
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
	SetFadeUntilScript();
	int nNPC = 0;
	while ((nNPC < 12)) {
		ClearPartyMemberExceptAtton(nNPC);
		(nNPC++);
	}
	SetAreaUnescapable(1);
	DelayCommand(0.5, ReturnAttonToBase());
	SetGlobalFadeIn(0.5, 1.0, 0.0, 0.0, 0.0);
}
