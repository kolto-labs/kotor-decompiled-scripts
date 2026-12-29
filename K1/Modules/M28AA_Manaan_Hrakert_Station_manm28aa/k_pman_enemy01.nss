#include "k_inc_man"

string stringGLOB_4 = "n_calonord";
string stringGLOB_5 = "g_bandon";

void sub2(string stringParam1) {
	string string1;
	string string2;
	if ((stringParam1 == stringGLOB_4)) {
		string1 = "g_thug03";
		string2 = "g_thug01";
	}
	else {
		string1 = "g_darkjedi005";
		string2 = "g_darkjedi005";
	}
	CreateObject(1, string1, GetLocation(GetObjectByTag("wp_man28_enemy01", 0)), 0);
	CreateObject(1, string2, GetLocation(GetObjectByTag("wp_man28_enemy02", 0)), 0);
}

void sub1() {
	object oMan28aa_door02 = GetObjectByTag("man28aa_door02", 0);
	SetLocked(oMan28aa_door02, 0);
	AssignCommand(oMan28aa_door02, ActionOpenDoor(oMan28aa_door02));
}

void main() {
	object object1;
	int nGlobal = GetGlobalNumber("K_KALO_BANDON");
	if (IsObjectPartyMember(GetEnteringObject())) {
		SetGlobalNumber("K_KALO_BANDON", 20);
		sub1();
		sub2(stringGLOB_4);
		object1 = CreateObject(1, stringGLOB_4, GetLocation(GetObjectByTag("wp_man28_nord", 0)), 0);
		NoClicksFor(1.2);
		DelayCommand(1.0, AssignCommand(GetObjectByTag("CaloNord", 0), ActionStartConversation(GetFirstPC(), "k_h_calo", 0, 0, 1, "", "", "", "", "", "")));
	}
}
