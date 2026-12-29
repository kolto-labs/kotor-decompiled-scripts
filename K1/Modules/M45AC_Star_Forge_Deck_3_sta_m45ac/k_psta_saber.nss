#include "k_inc_utility"

void sub3(object objectParam1);
int sub2(object objectParam1);

void sub3(object objectParam1) {
	if (((GetBaseItemType(GetItemInSlot(4, objectParam1)) != 10) && (GetBaseItemType(GetItemInSlot(4, objectParam1)) != 9)) && (GetBaseItemType(GetItemInSlot(4, objectParam1)) != 8)) {
		CreateItemOnObject("sta_temp_saber", objectParam1, 1);
		DelayCommand(0.2, AssignCommand(objectParam1, ClearAllActions()));
		DelayCommand(1.0, AssignCommand(objectParam1, ActionEquipItem(GetItemPossessedBy(objectParam1, "sta_temp_saber"), 4, 1)));
	}
}

int sub2(object objectParam1) {
	int int1 = 10;
	int int2 = 9;
	int int3 = 8;
	if (((GetBaseItemType(GetItemInSlot(4, objectParam1)) != int1) && (GetBaseItemType(GetItemInSlot(4, objectParam1)) != int3)) && (GetBaseItemType(GetItemInSlot(4, objectParam1)) != int2)) {
		return 0;
	}
	else {
		return 1;
	}
}

void main() {
	object oPC = GetFirstPC();
	object oInvItem = GetFirstItemInInventory(oPC);
	object oSta_bastila = GetObjectByTag("sta_bastila", 0);
	UT_ActionPauseConversation(2.0);
	AssignCommand(oSta_bastila, ActionUnequipItem(GetItemInSlot(4, OBJECT_SELF), 1));
	if (GetIsObjectValid(GetItemInSlot(5, oPC))) {
		if (((GetBaseItemType(GetItemInSlot(5, oPC)) != 10) && (GetBaseItemType(GetItemInSlot(5, oPC)) != 9)) && (GetBaseItemType(GetItemInSlot(5, oPC)) != 8)) {
			AssignCommand(oPC, ActionUnequipItem(GetItemInSlot(5, OBJECT_SELF), 1));
		}
	}
	if (GetIsObjectValid(GetItemInSlot(4, oPC))) {
		if (((GetBaseItemType(GetItemInSlot(4, oPC)) != 10) && (GetBaseItemType(GetItemInSlot(4, oPC)) != 9)) && (GetBaseItemType(GetItemInSlot(4, oPC)) != 8)) {
			AssignCommand(oPC, ActionUnequipItem(GetItemInSlot(4, OBJECT_SELF), 1));
		}
	}
	while ((oInvItem != OBJECT_INVALID) && (sub2(oPC) == 0)) {
		if (((GetBaseItemType(oInvItem) == 8) || (GetBaseItemType(oInvItem) == 9)) || (GetBaseItemType(oInvItem) == 10)) {
			AssignCommand(oPC, ActionEquipItem(oInvItem, 4, 1));
		}
		oInvItem = GetNextItemInInventory(oPC);
	}
	DelayCommand(1.0, sub3(oPC));
	DelayCommand(1.1, SetLightsaberPowered(oPC, 0, 0, 0));
}
