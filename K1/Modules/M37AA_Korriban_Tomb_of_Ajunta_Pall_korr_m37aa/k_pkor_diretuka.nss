#include "k_inc_debug"
#include "k_inc_kor37"

void SpawnDireTukataEncounter(string sCreature, string sFirstWaypoint, string sSecondWaypoint) {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(0);
	object oFirstWaypoint = GetObjectByTag(sFirstWaypoint, 0);
	object oSecondWaypoint = GetObjectByTag(sSecondWaypoint, 0);
	location lFirstSpawn = GetLocation(oFirstWaypoint);
	location lSecondSpawn = GetLocation(oSecondWaypoint);
	if (((GetEnteringObject() == oNPC) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		int nLevel = GetHitDice(oPC);
		Db_PostString(("Level: " + IntToString(nLevel)), 10, 10, 5.0);
		if (((nLevel > 11) && (nLevel < 15))) {
			SpawnTombCreature(1, sCreature, lFirstSpawn);
		}
		else {
			if ((nLevel >= 15)) {
				SpawnTombCreature(1, sCreature, lFirstSpawn);
				SpawnTombCreature(1, sCreature, lSecondSpawn);
			}
		}
	}
}

void main() {
	SpawnDireTukataEncounter("k37_enc_dire", "k37_way_diretuka", "k37_way_diretukb");
}
