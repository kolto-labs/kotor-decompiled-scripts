#include "k_inc_glob_party"

// Prototypes
void sub1();

void sub1() {
	SetPartyLeader(0xFFFFFFFF);
	object oNPC = GetPartyMemberByIndex(1);
	object oMember = GetPartyMemberByIndex(2);
	if (GetIsObjectValid(oNPC)) {
		int int3 = GetNPCConstant(GetTag(oNPC));
		SetGlobalNumber("204_B4D4_PARTY_1", int3);
	}
	if (GetIsObjectValid(oMember)) {
		int int6 = GetNPCConstant(GetTag(oMember));
		SetGlobalNumber("204_B4D4_PARTY_2", int6);
	}
	ClearPlayerParty();
	object o204_b4d4 = GetObjectByTag("204_b4d4", 0);
	AddAvailableNPCByObject(1, o204_b4d4);
	SwitchPlayerCharacter(1);
	DestroyObject(o204_b4d4, 0.0, 1, 0.0, 0);
}

void main() {
	object o204_habat = GetObjectByTag("204_habat", 0);
	SetGlobalNumber("203TEL_B-4D4_PC", 1);
	sub1();
	DelayCommand(1.0, AssignCommand(o204_habat, ClearAllActions()));
	DelayCommand(1.0, AssignCommand(o204_habat, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}
