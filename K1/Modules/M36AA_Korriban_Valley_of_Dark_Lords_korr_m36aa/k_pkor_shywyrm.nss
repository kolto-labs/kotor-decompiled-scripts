#include "k_inc_debug"
#include "k_inc_kor36"

void SpawnShyrackEncounter(string sEncounterResRef, string sFirstWaypoint, string sSecondWaypoint) {
	object oPC = GetFirstPC();
	object oLeader = GetPartyMemberByIndex(0);
	object oFirstWaypoint = GetObjectByTag(sFirstWaypoint, 0);
	object oSecondWaypoint = GetObjectByTag(sSecondWaypoint, 0);
	location lFirstSpawn = GetLocation(oFirstWaypoint);
	location lSecondSpawn = GetLocation(oSecondWaypoint);
	if (((GetEnteringObject() == oLeader) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		int nLevel = GetHitDice(oPC);
		Db_PostString(("Level: " + IntToString(nLevel)), 10, 10, 5.0);
		if (((nLevel > 11) && (nLevel < 15))) {
			SpawnValleyCreature(1, sEncounterResRef, lFirstSpawn);
		}
		else {
			if ((nLevel >= 15)) {
				SpawnValleyCreature(1, sEncounterResRef, lFirstSpawn);
				SpawnValleyCreature(1, sEncounterResRef, lSecondSpawn);
			}
		}
	}
}

void main() {
	SpawnShyrackEncounter("k36_enc_shywyrm", "k36_way_shywyrma", "k36_way_shywyrmb");
}
