void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oNearestTat18_leavedune2 = GetNearestObjectByTag("tat18_leavedune2", oNPC, 1);
	AssignCommand(oNPC, ActionJumpToObject(oNearestTat18_leavedune2, 1));
	AssignCommand(oMember, ActionJumpToObject(oNearestTat18_leavedune2, 1));
	AssignCommand(oMember2, ActionJumpToObject(oNearestTat18_leavedune2, 1));
}
