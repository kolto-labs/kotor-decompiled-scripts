#include "k_inc_utility"

void sub3();

void sub3() {
	object oAreaObject = GetFirstObjectInArea(GetArea(OBJECT_SELF), 1);
	object oVornsBike = GetObjectByTag("VornsBike", 0);
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	while (oAreaObject != OBJECT_INVALID) {
		if ((((((oAreaObject != oNPC) && (oAreaObject != oMember)) && (oAreaObject != oMember2)) && (GetTag(oAreaObject) != "vornsdroid")) && (GetTag(oAreaObject) != "Vorn")) && (GetTag(oAreaObject) != "vornsdroid2")) {
			DestroyObject(oAreaObject, 0.0, 1, 0.0);
		}
		oAreaObject = GetNextObjectInArea(GetArea(OBJECT_SELF), 1);
	}
}

void main() {
	ClearAllActions();
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO, 1);
	UT_RemoveRepairParts(1);
	SetGlobalBoolean("Tat_VornDroid_Mess", 1);
	sub3();
}
