#include "k_inc_glob_party"

// Prototypes
void sub2();
int sub1();

void sub2() {
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
	SetFadeUntilScript();
	SetPartyLeader(0xFFFFFFFF);
	object oAtton;
	if (!IsNPCPartyMember(0)) {
		oAtton = SpawnIndividualPartyMember(0, "WP_move_atton");
	}
	else {
		oAtton = GetObjectByTag("atton", 0);
	}
	if (GetIsObjectValid(oAtton)) {
		object oPC = GetFirstPC();
		AssignCommand(oPC, ClearAllActions());
		AssignCommand(oAtton, ClearAllActions());
		AssignCommand(oAtton, ActionStartConversation(GetFirstPC(), "visquis", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
	else {
		AurPostString("301: ERROR WITH VISQUIS DIALOG!", 5, 15, 10.0);
	}
}

int sub1() {
	int int1;
	object oNPC;
	int1 = 0;
	while (int1 < 3) {
		oNPC = GetPartyMemberByIndex(int1);
		if (GetIsObjectValid(oNPC)) {
			if (GetIsInCombat(oNPC, 0)) {
				return 1;
			}
		}
		(int1++);
	}
	return 0;
}

void main() {
	if ((((!GetGlobalBoolean("300NAR_Visquis_Call")) && (GetJournalEntry("LandingRights") >= 90)) && (GetGlobalNumber("302NAR_Entered") == 1)) && (GetGlobalNumber("303NAR_Entered") == 1)) {
		int nGlobal = GetGlobalNumber("300NAR_Exchange_Gap");
		if (nGlobal >= 8) {
			if (GetIsConversationActive()) {
				return;
			}
			if (sub1()) {
				return;
			}
			SetGlobalBoolean("300NAR_Visquis_Call", 1);
			AurPostString("Ring ring, it is the exchange calling!", 5, 15, 10.0);
			sub2();
		}
	}
}
