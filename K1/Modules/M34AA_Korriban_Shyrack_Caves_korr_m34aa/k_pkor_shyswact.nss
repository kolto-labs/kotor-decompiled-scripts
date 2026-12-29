#include "k_inc_utility"
#include "k_inc_debug"

void sub1(string stringParam1);

void sub1(string stringParam1) {
	object oTarget = GetObjectByTag(stringParam1, 0);
	if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
		SetEncounterActive(1, OBJECT_SELF);
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		SetEncounterActive(0, oTarget);
		UT_SetPlotBooleanFlag(oTarget, SW_PLOT_BOOLEAN_01, 1);
		Db_PostString(("Encounter Inactive: " + stringParam1), 8, 8, 5.0);
	}
	else {
		Db_PostString("Encounter Already Active", 8, 8, 5.0);
	}
}

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	if ((!GetGlobalBoolean("KOR_CAVE_ACTIVE")) && (GetEnteringObject() == oNPC)) {
		sub1("k34_enc_shyracse");
	}
}
