// Earlier Dune Sea disguise removal, before the basic clothing calls were added.

void RemoveSandpeopleDisguiseEarly() {
	object oPC = GetFirstPC();
	object oLeader = GetPartyMemberByIndex(0);
	object oFirstCompanion = GetPartyMemberByIndex(1);
	object oSecondCompanion = GetPartyMemberByIndex(2);
	object oArmor = GetItemInSlot(1, oLeader);
	if ((GetTag(oArmor) == "tat17_sandperdis")) {
		AssignCommand(oLeader, ClearAllActions());
		AssignCommand(oLeader, ActionUnequipItem(oArmor, 0));
		AssignCommand(oLeader, ActionDoCommand(SetItemNonEquippable(oArmor, 1)));
	}
	oArmor = GetItemInSlot(1, oFirstCompanion);
	if ((GetTag(oArmor) == "tat17_sandperdis")) {
		AssignCommand(oFirstCompanion, ClearAllActions());
		AssignCommand(oFirstCompanion, ActionUnequipItem(oArmor, 0));
		AssignCommand(oFirstCompanion, ActionDoCommand(SetItemNonEquippable(oArmor, 1)));
	}
	oArmor = GetItemInSlot(1, oSecondCompanion);
	if ((GetTag(oArmor) == "tat17_sandperdis")) {
		AssignCommand(oSecondCompanion, ClearAllActions());
		AssignCommand(oSecondCompanion, ActionUnequipItem(oArmor, 0));
		AssignCommand(oSecondCompanion, ActionDoCommand(SetItemNonEquippable(oArmor, 1)));
	}
	ActionWait(1.0);
	object oItem = GetFirstItemInInventory(oPC);
	while ((GetIsObjectValid(oItem) == 1)) {
		if ((GetTag(oItem) == "tat17_sandperdis")) {
			SetItemNonEquippable(oItem, 1);
		}
		oItem = GetNextItemInInventory(oPC);
	}
}
