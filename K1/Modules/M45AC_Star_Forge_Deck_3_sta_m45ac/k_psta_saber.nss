#include "k_inc_utility"

void EquipFallbackLightsaber(object oTarget) {
	if ((((GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oTarget)) != BASE_ITEM_SHORT_LIGHTSABER) && (GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oTarget)) != BASE_ITEM_DOUBLE_BLADED_LIGHTSABER)) && (GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oTarget)) != BASE_ITEM_LIGHTSABER))) {
		CreateItemOnObject("sta_temp_saber", oTarget, 1);
		DelayCommand(0.2, AssignCommand(oTarget, ClearAllActions()));
		DelayCommand(1.0, AssignCommand(oTarget, ActionEquipItem(GetItemPossessedBy(oTarget, "sta_temp_saber"), 4, 1)));
	}
}

int HasLightsaberEquipped(object oTarget) {
	int nShortSaber = BASE_ITEM_SHORT_LIGHTSABER;
	int nDoubleSaber = BASE_ITEM_DOUBLE_BLADED_LIGHTSABER;
	int nLightsaber = BASE_ITEM_LIGHTSABER;
	if ((((GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oTarget)) != nShortSaber) && (GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oTarget)) != nLightsaber)) && (GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oTarget)) != nDoubleSaber))) {
		return 0;
	}
	else {
		return 1;
	}
}

void main() {
	object oPC = GetFirstPC();
	object oInvItem = GetFirstItemInInventory(oPC);
	object oBastila = GetObjectByTag("sta_bastila", 0);
	UT_ActionPauseConversation(2.0);
	AssignCommand(oBastila, ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, OBJECT_SELF), 1));
	if (GetIsObjectValid(GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, oPC))) {
		if ((((GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, oPC)) != BASE_ITEM_SHORT_LIGHTSABER) && (GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, oPC)) != BASE_ITEM_DOUBLE_BLADED_LIGHTSABER)) && (GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, oPC)) != BASE_ITEM_LIGHTSABER))) {
			AssignCommand(oPC, ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, OBJECT_SELF), 1));
		}
	}
	if (GetIsObjectValid(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oPC))) {
		if ((((GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oPC)) != BASE_ITEM_SHORT_LIGHTSABER) && (GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oPC)) != BASE_ITEM_DOUBLE_BLADED_LIGHTSABER)) && (GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oPC)) != BASE_ITEM_LIGHTSABER))) {
			AssignCommand(oPC, ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, OBJECT_SELF), 1));
		}
	}
	while (((oInvItem != OBJECT_INVALID) && (HasLightsaberEquipped(oPC) == 0))) {
		if ((((GetBaseItemType(oInvItem) == BASE_ITEM_LIGHTSABER) || (GetBaseItemType(oInvItem) == BASE_ITEM_DOUBLE_BLADED_LIGHTSABER)) || (GetBaseItemType(oInvItem) == BASE_ITEM_SHORT_LIGHTSABER))) {
			AssignCommand(oPC, ActionEquipItem(oInvItem, 4, 1));
		}
		oInvItem = GetNextItemInInventory(oPC);
	}
	DelayCommand(1.0, EquipFallbackLightsaber(oPC));
	DelayCommand(1.1, SetLightsaberPowered(oPC, 0, 0, 0));
}
