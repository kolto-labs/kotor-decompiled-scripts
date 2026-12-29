#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void sub1();

void sub1() {
	if ((GetGlobalBoolean("RulanSpawn") == FALSE) && (GetGlobalNumber("K_Geno_Rulan") == 1)) {
		SetGlobalBoolean("RulanSpawn", 1);
		CreateObject(1, "Rulan", GetLocation(GetObjectByTag("wp_rulanspawn", 0)), 0);
		CreateObject(64, "plc_firepit", GetLocation(GetObjectByTag("wp_rulanfirespawn", 0)), 0);
		CreateObject(64, "Grarwwaar", GetLocation(GetObjectByTag("wp_GrarwwaarSpawn", 0)), 0);
		SoundObjectPlay(GetNearestObjectByTag("cut_campfire", OBJECT_SELF, 1));
	}
}

void main() {
	object oEntering = GetEnteringObject();
	object oPC = GetFirstPC();
	object oKas24_gorwook_01 = GetObjectByTag("kas24_gorwook_01", 0);
	object oKas24_basketup = GetObjectByTag("kas24_basketup", 0);
	object oKas24_baskettalk = GetObjectByTag("kas24_baskettalk", 0);
	object oKas24_gormove_1 = GetWaypointByTag("kas24_gormove_1");
	object oKas24_basketspwn = GetWaypointByTag("kas24_basketspwn");
	location lLoc = GetLocation(oKas24_basketspwn);
	DelayCommand(0.2, sub1());
	if (GetEnteredShadowlandsLocal(OBJECT_SELF) == 0) {
		object oAreaObject = GetFirstObjectInArea(OBJECT_SELF, 256);
		while (GetIsObjectValid(oAreaObject)) {
			if (GetTag(oAreaObject) == "kas24_tachenc") {
				SetEncounterActive(0, oAreaObject);
			}
			oAreaObject = GetNextObjectInArea(OBJECT_SELF, 32767);
		}
		SetEnteredShadowlandsLocal(1, OBJECT_SELF);
	}
	if ((GetHelpedFreyyrGlobal() == 1) && (GetIsObjectValid(oKas24_baskettalk) == FALSE)) {
		AssignCommand(oKas24_gorwook_01, JumpToObject(oKas24_gormove_1, 1));
		DestroyObject(oKas24_basketup, 0.0, 0, 0.0);
		UT_CreateObject(64, "kas24_baskettalk", lLoc);
	}
	AddJournalQuestEntry("kas23_mainwookplot", 25, 0);
	object oForcefieldloop = GetObjectByTag("forcefieldloop", 0);
	SoundObjectPlay(oForcefieldloop);
}
