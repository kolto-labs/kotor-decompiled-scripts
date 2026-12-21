// Prototypes
void StageSecondVisitParty();

void StageSecondVisitParty() {
	AurPostString("Spawning Dudes...", 5, 5, 5.0);
	object oCompanion = GetObjectByTag("atton", 0);
	object oDestination = GetObjectByTag("wp_end_atton", 0);
	if (GetIsObjectValid(oCompanion)) {
		AssignCommand(oCompanion, ActionJumpToObject(oDestination, 1));
	}
	else {
		SpawnAvailableNPC(0, GetLocation(oDestination));
	}
	if ((GetNPCSelectability(7) == 1)) {
		AurPostString("Mira is in party", 5, 5, 5.0);
		oCompanion = GetObjectByTag("mira", 0);
		oDestination = GetObjectByTag("wp_end_mira", 0);
		if (GetIsObjectValid(oCompanion)) {
			AssignCommand(oCompanion, ActionJumpToObject(oDestination, 1));
		}
		else {
			SpawnAvailableNPC(7, GetLocation(oDestination));
		}
	}
	if ((GetNPCSelectability(4) == 1)) {
		oCompanion = GetObjectByTag("handmaiden", 0);
		oDestination = GetObjectByTag("wp_end_hand", 0);
		if (GetIsObjectValid(oCompanion)) {
			AssignCommand(oCompanion, ActionJumpToObject(oDestination, 1));
		}
		else {
			SpawnAvailableNPC(4, GetLocation(oDestination));
		}
	}
	if ((GetNPCSelectability(11) == 1)) {
		oCompanion = GetObjectByTag("disciple", 0);
		oDestination = GetObjectByTag("wp_end_hand", 0);
		if (GetIsObjectValid(oCompanion)) {
			AssignCommand(oCompanion, ActionJumpToObject(oDestination, 1));
		}
		else {
			SpawnAvailableNPC(11, GetLocation(oDestination));
		}
	}
	if ((GetNPCSelectability(9) == 1)) {
		oCompanion = GetObjectByTag("VisasMarr", 0);
		oDestination = GetObjectByTag("wp_end_visas", 0);
		if (GetIsObjectValid(oCompanion)) {
			AssignCommand(oCompanion, ActionJumpToObject(oDestination, 1));
		}
		else {
			SpawnAvailableNPC(9, GetLocation(oDestination));
		}
	}
	oCompanion = GetObjectByTag("mand", 0);
	oDestination = GetObjectByTag("wp_end_mand", 0);
	if (GetIsObjectValid(oCompanion)) {
		AssignCommand(oCompanion, ActionJumpToObject(oDestination, 1));
	}
	else {
		SpawnAvailableNPC(2, GetLocation(oDestination));
	}
	oCompanion = GetObjectByTag("kreia", 0);
	oDestination = GetObjectByTag("wp_end_kreia", 0);
	if (GetIsObjectValid(oCompanion)) {
		AssignCommand(oCompanion, ActionJumpToObject(oDestination, 1));
	}
	else {
		SpawnAvailableNPC(6, GetLocation(oDestination));
	}
	oDestination = GetObjectByTag("wp_end_pc", 0);
	AssignCommand(GetFirstPC(), ClearAllActions());
	AssignCommand(GetFirstPC(), ActionJumpToObject(oDestination, 1));
	oCompanion = GetObjectByTag("npc_kelborn", 0);
	oDestination = GetObjectByTag("wp_end_kelborn", 0);
	if (GetIsObjectValid(oCompanion)) {
		AssignCommand(oCompanion, ClearAllActions());
		AssignCommand(oCompanion, ActionJumpToObject(oDestination, 1));
	}
	else {
		oCompanion = CreateObject(1, "npc_kelborn", GetLocation(oDestination), 0);
	}
	DelayCommand(1.3, AssignCommand(oCompanion, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}

#include "k_inc_glob_party"

void main() {
	SetLocalBoolean(GetObjectByTag("From_402DXN", 0), 54, 1);
	SetGlobalNumber("403DXN_Second_Visit", 1);
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
	AssignCommand(GetFirstPC(), DelayCommand(1.3, SetGlobalFadeIn(0.2, 1.5, 0.0, 0.0, 0.0)));
	DelayCommand(0.3, ClearPlayerParty());
	AssignCommand(GetFirstPC(), DelayCommand(0.90000004, StageSecondVisitParty()));
}
