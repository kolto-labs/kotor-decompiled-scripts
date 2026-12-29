int StartingConditional() {
	object oNPC = GetPartyMemberByIndex(1);
	object oMember = GetPartyMemberByIndex(2);
	if (GetIsObjectValid(oNPC) || GetIsObjectValid(oMember)) {
		return 1;
	}
	return 0;
}
