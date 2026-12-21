#include "k_inc_glob_party"

void SwitchToB4D4() {
	SetPartyLeader(0xFFFFFFFF);
	object oFirstCompanion = GetPartyMemberByIndex(1);
	object oSecondCompanion = GetPartyMemberByIndex(2);
	if (GetIsObjectValid(oFirstCompanion)) {
		int nFirstCompanion = GetNPCConstant(GetTag(oFirstCompanion));
		SetGlobalNumber("204_B4D4_PARTY_1", nFirstCompanion);
	}
	if (GetIsObjectValid(oSecondCompanion)) {
		int nSecondCompanion = GetNPCConstant(GetTag(oSecondCompanion));
		SetGlobalNumber("204_B4D4_PARTY_2", nSecondCompanion);
	}
	ClearPlayerParty();
	object oB4D4 = GetObjectByTag("204_b4d4", 0);
	AddAvailableNPCByObject(1, oB4D4);
	SwitchPlayerCharacter(1);
	DestroyObject(oB4D4, 0.0, 1, 0.0, 0);
}

void main() {
	object oHabat = GetObjectByTag("204_habat", 0);
	SetGlobalNumber("203TEL_B-4D4_PC", 1);
	SwitchToB4D4();
	DelayCommand(1.0, AssignCommand(oHabat, ClearAllActions()));
	DelayCommand(1.0, AssignCommand(oHabat, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}
