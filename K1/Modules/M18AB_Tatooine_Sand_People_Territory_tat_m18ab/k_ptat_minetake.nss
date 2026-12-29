#include "k_inc_utility"

void sub1();

void sub1() {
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
	object oPC = GetFirstPC();
	object oInvItem = GetFirstItemInInventory(oPC);
	sub1();
	while (oInvItem != OBJECT_INVALID) {
		if (((GetTag(oInvItem) == "G_I_TRAPKIT004") || (GetTag(oInvItem) == "G_I_TRAPKIT005")) || (GetTag(oInvItem) == "G_I_TRAPKIT006")) {
			UT_AlterItemStack(oInvItem, 1, 1);
			return;
		}
		oInvItem = GetNextItemInInventory(oPC);
	}
}
