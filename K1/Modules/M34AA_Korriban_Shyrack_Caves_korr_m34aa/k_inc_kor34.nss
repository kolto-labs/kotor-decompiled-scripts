#include "k_inc_utility"
#include "k_inc_debug"

void SpawnCaveEncounter(string sTemplate, string sWaypoint1, string sWaypoint2, string sTrigger) {
	object oPC = GetFirstPC();
	object oLeader = GetPartyMemberByIndex(0);
	object oWaypoint1 = GetObjectByTag(sWaypoint1, 0);
	object oWaypoint2 = GetObjectByTag(sWaypoint2, 0);
	location lSpawn1 = GetLocation(oWaypoint1);
	location lSpawn2 = GetLocation(oWaypoint2);
	object oTrigger = GetObjectByTag(sTrigger, 0);
	if (((GetEnteringObject() == oLeader) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		if (GetIsObjectValid(oTrigger)) {
			UT_SetPlotBooleanFlag(oTrigger, SW_PLOT_BOOLEAN_01, 1);
			Db_PostString(("Create: " + sTrigger), 10, 10, 5.0);
		}
		else {
			Db_PostString(("No monsters created: " + sTrigger), 10, 10, 5.0);
		}
		int nLevel = GetHitDice(oPC);
		Db_PostString(("Level: " + IntToString(nLevel)), 10, 10, 5.0);
		if (((nLevel > 11) && (nLevel < 15))) {
			UT_CreateObject(1, sTemplate, lSpawn1);
		}
		else {
			if ((nLevel >= 15)) {
				UT_CreateObject(1, sTemplate, lSpawn1);
				UT_CreateObject(1, sTemplate, lSpawn2);
			}
		}
	}
}

void ActivateCaveEncounter(string sEncounterTag) {
	object oOtherEncounter = GetObjectByTag(sEncounterTag, 0);
	if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		SetEncounterActive(1, OBJECT_SELF);
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		SetEncounterActive(0, oOtherEncounter);
		UT_SetPlotBooleanFlag(oOtherEncounter, SW_PLOT_BOOLEAN_01, 1);
		Db_PostString(("Encounter Inactive: " + sEncounterTag), 8, 8, 5.0);
	}
	else {
		Db_PostString("Encounter Already Active", 8, 8, 5.0);
	}
}
