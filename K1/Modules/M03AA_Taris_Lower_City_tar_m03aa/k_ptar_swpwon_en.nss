#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oTar03_brejik031;
	object oTar03_bastila;
	object oTar03_raceannoun;
	object oEntering = GetEnteringObject();
	if (((GetIsPC(oEntering) && GetGlobalBoolean("Tar_SwoopRace")) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		Db_PostString("SPAWN CUTSCENE", 5, 5, 1.0);
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		oTar03_brejik031 = CreateObject(1, "tar03_brejik031", GetLocation(GetObjectByTag("tar03_wpsrcut_01", 0)), 0);
		oTar03_bastila = CreateObject(1, "tar03_bastila", GetLocation(GetObjectByTag("tar03_wpsrcut_03", 0)), 0);
		oTar03_raceannoun = CreateObject(1, "tar03_raceannoun", GetLocation(GetObjectByTag("tar03_wpsrcut_02", 0)), 0);
		AssignCommand(oTar03_raceannoun, ActionWait(2.0));
		AssignCommand(oTar03_raceannoun, ActionStartConversation(oEntering, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
