#include "k_inc_ebo_cut"

void UpdateSomeNumbers();
void DoCutscenes();

void main() {
	object oEntering = GetEnteringObject();

	if (oEntering == GetFirstPC()) {

		SetNPCSelectability(NPC_KREIA, TRUE);
		SetNPCSelectability(NPC_ATTON, TRUE);

		SetBackground();
		SetHologramWorld();

		if (GetLoadFromSaveGame()) {
			DelayCommand(1.0, RebuildPartyTable());
			return;
		}

		object oCargoDoor = GetObjectByTag("CargoDoor");
		AssignCommand(oCargoDoor, ActionOpenDoor(oCargoDoor));

		ClearPlayerParty();
		ClearEbonHawk();

		SetGlobalBoolean("003_cutscene_mode", TRUE);
		SetGlobalBoolean("003_PARTY_SPAWN", TRUE);

		SpawnAllAvailablePartyMembers();
		UpdateSomeNumbers();

		DelayCommand(1.0, DoCutscenes());
	}
}

void UpdateSomeNumbers() {
	if (GetGlobalNumber("003EBO_G0T0_BAO_2") == 1) {
		SetGlobalNumber("003EBO_G0T0_BAO_2", 2);
	}
	if (GetGlobalNumber("003EBO_ATTDISC_COUNT") == 1) {
		SetGlobalNumber("003EBO_ATTDISC_COUNT", 2);
	}
}

void DoCutscenes() {
	object oPC = GetFirstPC();

	if (GetGlobalNumber("401DXN_STARTED") == 2) {
		SetGlobalNumber("401DXN_STARTED", 3);

		object oAtton = GetObjectByTag("Atton");
		object oKreia = GetObjectByTag("Kreia");
		object oMira  = GetObjectByTag("Mira");
		object oExile = GetFirstPC();

		AssignCommand(oAtton, ClearAllActions());
		AssignCommand(oKreia, ClearAllActions());
		AssignCommand(oMira,  ClearAllActions());
		AssignCommand(oExile, ClearAllActions());

		AssignCommand(oKreia, ActionJumpToLocation(GetLocation(GetObjectByTag("WP_kreia_dxn"))));
		AssignCommand(oExile, ActionJumpToLocation(GetLocation(GetObjectByTag("WP_player_dxn"))));
		if (GetIsObjectValid(oMira))
			AssignCommand(oMira, ActionJumpToLocation(GetLocation(GetObjectByTag("WP_mira_dxn"))));

		DelayCommand(0.2, AssignCommand(oAtton, ActionStartConversation(oExile, "attond", FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE)));
		return;
	}
	else if (GetGlobalNumber("401DXN_STARTED") == 4) {
		SetGlobalNumber("401DXN_STARTED", 5);

		object oAtton = GetObjectByTag("Atton");
		object oKreia = GetObjectByTag("Kreia");
		object oMira  = GetObjectByTag("Mira");
		object oExile = GetFirstPC();

		AssignCommand(oAtton, ClearAllActions());
		AssignCommand(oKreia, ClearAllActions());
		AssignCommand(oMira,  ClearAllActions());
		AssignCommand(oExile, ClearAllActions());

		AssignCommand(oKreia, ActionJumpToLocation(GetLocation(GetObjectByTag("WP_kreia_dxn"))));
		AssignCommand(oExile, ActionJumpToLocation(GetLocation(GetObjectByTag("WP_player_dxn"))));
		if (GetIsObjectValid(oMira))
			AssignCommand(oMira, ActionJumpToLocation(GetLocation(GetObjectByTag("WP_mira_dxn"))));

		DelayCommand(0.2, AssignCommand(oAtton, ActionStartConversation(oExile, "attond", FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE)));
		return;
	}
	else if (GetGlobalBoolean("003_PARTY_SPAWN") && GetGlobalBoolean("003_cutscene_mode")) {
		AssignCommand(oPC, ClearAllActions());

		if (GetGlobalNumber("003_IN_COMBAT") == 0) {
			AssignCommand(oPC, TriggerCutscenes());
		}
	}
	else {
		AurPostString("ON 003 ENTER: SHOULD NOT BE HITTING THIS!  REPORT TO ANTHONYD.", 5, 14, 10.0);
		AssignCommand(oPC, ClearAllActions());
		AssignCommand(oPC, TriggerCutscenes());
	}
}
