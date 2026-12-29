void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oNearestTat18_leavedune3 = GetNearestObjectByTag("tat18_leavedune3", oNPC, 1);
	AssignCommand(oNPC, ActionJumpToObject(oNearestTat18_leavedune3, 1));
	AssignCommand(oMember, ActionJumpToObject(oNearestTat18_leavedune3, 1));
	AssignCommand(oMember2, ActionJumpToObject(oNearestTat18_leavedune3, 1));
}
