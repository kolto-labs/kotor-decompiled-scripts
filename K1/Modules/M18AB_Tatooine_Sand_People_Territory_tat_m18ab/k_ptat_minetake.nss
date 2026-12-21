#include "k_inc_utility"

// Prototypes
void sub2(object objectParam1, int intParam2, int intParam3);
void sub1();

void sub2(object objectParam1, int intParam2, int intParam3) {
	int int1;
	if (((!GetIsObjectValid(objectParam1)) || (intParam2 == 0))) {
		return;
	}
	if (intParam3) {
		intParam2 = (-intParam2);
	}
	int1 = GetItemStackSize(objectParam1);
	if ((intParam2 > 0)) {
		SetItemStackSize(objectParam1, (int1 + intParam2));
	}
	else {
		if (((int1 + intParam2) <= 0)) {
			SetItemStackSize(objectParam1, 1);
			DestroyObject(objectParam1, 0.0, 1, 0.0);
		}
		else {
			SetItemStackSize(objectParam1, (int1 + intParam2));
		}
	}
}

void sub1() {
	object oAreaObject = GetFirstObjectInArea(GetArea(OBJECT_SELF), 1);
	object oVornsBike = GetObjectByTag("VornsBike", 0);
	object oNPC = GetPartyMemberByIndex(0);
	object object8 = GetPartyMemberByIndex(1);
	object object10 = GetPartyMemberByIndex(2);
	while ((oAreaObject != OBJECT_INVALID)) {
		if (((((((oAreaObject != oNPC) && (oAreaObject != object8)) && (oAreaObject != object10)) && (GetTag(oAreaObject) != "vornsdroid")) && (GetTag(oAreaObject) != "Vorn")) && (GetTag(oAreaObject) != "vornsdroid2"))) {
			DestroyObject(oAreaObject, 0.0, 1, 0.0);
		}
		oAreaObject = GetNextObjectInArea(GetArea(OBJECT_SELF), 1);
	}
}

void main() {
	object oPC = GetFirstPC();
	object oInvItem = GetFirstItemInInventory(oPC);
	sub1();
	while ((oInvItem != OBJECT_INVALID)) {
		if ((((GetTag(oInvItem) == "G_I_TRAPKIT004") || (GetTag(oInvItem) == "G_I_TRAPKIT005")) || (GetTag(oInvItem) == "G_I_TRAPKIT006"))) {
			sub2(oInvItem, 1, 1);
			return;
		}
		oInvItem = GetNextItemInInventory(oPC);
	}
}
