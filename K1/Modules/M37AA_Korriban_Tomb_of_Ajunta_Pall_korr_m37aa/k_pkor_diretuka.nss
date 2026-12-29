#include "k_inc_utility"
#include "k_inc_debug"

// Globals

	int intGLOB_28 = 24;

void sub1(string stringParam1, string stringParam2, string stringParam3);

void sub1(string stringParam1, string stringParam2, string stringParam3) {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(0);
	object oTarget = GetObjectByTag(stringParam2, 0);
	object oTarget2 = GetObjectByTag(stringParam3, 0);
	location lLoc = GetLocation(oTarget);
	location lLoc2 = GetLocation(oTarget2);
	if ((GetEnteringObject() == oNPC) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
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
	sub1("k37_enc_dire", "k37_way_diretuka", "k37_way_diretukb");
}
