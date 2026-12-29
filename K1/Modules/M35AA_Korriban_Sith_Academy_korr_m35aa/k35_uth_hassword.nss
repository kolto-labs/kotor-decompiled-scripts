int StartingConditional() {
	int int1;
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(1);
	object oMember = GetPartyMemberByIndex(2);
	object object7 = GetItemPossessedBy(oPC, "k37_itm_freedont");
	object object9 = GetItemPossessedBy(oNPC, "k37_itm_freedont");
	object object11 = GetItemPossessedBy(oMember, "k37_itm_freedont");
	int1 = (((GetIsObjectValid(object7) || GetIsObjectValid(object9)) || GetIsObjectValid(object11)) && (GetGlobalBoolean("KOR_FREEDON_SWORD") == FALSE));
	return int1;
}
