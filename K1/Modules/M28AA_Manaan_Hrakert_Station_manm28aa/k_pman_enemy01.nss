#include "k_inc_man_early"

string CALO_TEMPLATE = "n_calonord";
string BANDON_TEMPLATE = "g_bandon";

void SpawnEncounterAllies(string sAttackerTemplate) {
	string sFirstAllyTemplate;
	string sSecondAllyTemplate;
	if ((sAttackerTemplate == CALO_TEMPLATE)) {
		sFirstAllyTemplate = "g_thug03";
		sSecondAllyTemplate = "g_thug01";
	}
	else {
		sFirstAllyTemplate = "g_darkjedi005";
		sSecondAllyTemplate = "g_darkjedi005";
	}
	CreateObject(1, sFirstAllyTemplate, GetLocation(GetObjectByTag("wp_man28_enemy01", 0)), 0);
	CreateObject(1, sSecondAllyTemplate, GetLocation(GetObjectByTag("wp_man28_enemy02", 0)), 0);
}

void OpenEncounterDoor() {
	object oDoor = GetObjectByTag("man28aa_door02", 0);
	SetLocked(oDoor, 0);
	AssignCommand(oDoor, ActionOpenDoor(oDoor));
}

void main() {
	object oCalo;
	int nEncounterStage = GetGlobalNumber("K_KALO_BANDON");
	if (IsObjectPartyMember(GetEnteringObject())) {
		SetGlobalNumber("K_KALO_BANDON", 20);
		OpenEncounterDoor();
		SpawnEncounterAllies(CALO_TEMPLATE);
		oCalo = CreateObject(1, CALO_TEMPLATE, GetLocation(GetObjectByTag("wp_man28_nord", 0)), 0);
		NoClicksFor(1.2);
		DelayCommand(1.0, AssignCommand(GetObjectByTag("CaloNord", 0), ActionStartConversation(GetFirstPC(), "k_h_calo", 0, 0, 1, "", "", "", "", "", "")));
	}
}
