#include "k_inc_utility"

// Globals

	int intGLOB_28 = 24;

void sub3(int intParam1);
int sub1();

void sub3(int intParam1) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
}

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void main() {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(1);
	object oMember = GetPartyMemberByIndex(2);
	object object7 = GetItemPossessedBy(oPC, "k37_itm_freedont");
	object object9 = GetItemPossessedBy(oNPC, "k37_itm_freedont");
	object object11 = GetItemPossessedBy(oMember, "k37_itm_freedont");
	if (((sub1() == 0) && ((GetIsObjectValid(object7) || GetIsObjectValid(object9)) || GetIsObjectValid(object11))) && (GetEnteringObject() == oPC)) {
		sub3(1);
		object oK37_way_shaardan = GetObjectByTag("k37_way_shaardan", 0);
		location lLoc = GetLocation(oK37_way_shaardan);
		UT_CreateObject(1, "kor37_shaardan", lLoc);
	}
}
