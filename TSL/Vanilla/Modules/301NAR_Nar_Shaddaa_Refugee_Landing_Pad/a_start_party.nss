#include "k_inc_glob_party"

void RemovePartyMemberObject(int nNPC) {
	string sMemberTag = GetNPCTag(nNPC);
	object oMember = GetObjectByTag(sMemberTag, 0);
	if (GetIsObjectValid(oMember)) {
		DestroyObject(oMember, 0.0, 1, 0.0, 0);
	}
}

void main() {
	AurPostString("***clearing party", 5, 15, 10.0);
	int nNPC = 0;
	while ((nNPC < 12)) {
		RemovePartyMemberObject(nNPC);
		(nNPC++);
	}
	ShowPartySelectionGUI("", 0xFFFFFFFF, 0xFFFFFFFF, 0);
}
