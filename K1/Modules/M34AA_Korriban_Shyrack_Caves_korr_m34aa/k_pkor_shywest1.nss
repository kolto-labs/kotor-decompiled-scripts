#include "k_inc_utility"
#include "k_inc_debug"

void sub1(string stringParam1, string stringParam2, string stringParam3, string stringParam4);

void sub1(string stringParam1, string stringParam2, string stringParam3, string stringParam4) {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(0);
	object oTarget = GetObjectByTag(stringParam2, 0);
	object oTarget2 = GetObjectByTag(stringParam3, 0);
	location lLoc = GetLocation(oTarget);
	location lLoc2 = GetLocation(oTarget2);
	object oTarget3 = GetObjectByTag(stringParam4, 0);
	if ((GetEnteringObject() == oNPC) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		if (GetIsObjectValid(oTarget3)) {
			UT_SetPlotBooleanFlag(oTarget3, SW_PLOT_BOOLEAN_01, 1);
			Db_PostString(("Create: " + stringParam4), 10, 10, 5.0);
		}
		else {
			Db_PostString(("No monsters created: " + stringParam4), 10, 10, 5.0);
		}
		int nLevel = GetHitDice(oPC);
		Db_PostString(("Level: " + IntToString(nLevel)), 10, 10, 5.0);
		if ((nLevel > 11) && (nLevel < 15)) {
			UT_CreateObject(1, stringParam1, lLoc);
		}
		else {
			if (nLevel >= 15) {
				UT_CreateObject(1, stringParam1, lLoc);
				UT_CreateObject(1, stringParam1, lLoc2);
			}
		}
	}
}

void main() {
	if (!GetGlobalBoolean("KOR_CAVE_ACTIVE")) {
		sub1("k34_enc_shywyrm", "k34_way_shywst1a", "k34_way_shywst1b", "k34_trg_shywyrm3");
	}
}
