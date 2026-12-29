int StartingConditional() {
	int int1;
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(1);
	object oMember = GetPartyMemberByIndex(2);
	object object7 = GetItemPossessedBy(oPC, "k37_itm_freednf1");
	object object9 = GetItemPossessedBy(oNPC, "k37_itm_freednf1");
	object object11 = GetItemPossessedBy(oMember, "k37_itm_freednf1");
	int1 = ((GetIsObjectValid(object11) || GetIsObjectValid(object7)) || GetIsObjectValid(object9));
	return int1;
}
