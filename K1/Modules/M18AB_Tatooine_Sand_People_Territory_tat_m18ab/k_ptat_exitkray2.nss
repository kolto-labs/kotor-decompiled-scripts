void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oNearestTat18_leavekray2 = GetNearestObjectByTag("tat18_leavekray2", oNPC, 1);
	AssignCommand(oNPC, JumpToObject(oNearestTat18_leavekray2, 1));
	AssignCommand(oMember, JumpToObject(oNearestTat18_leavekray2, 1));
	AssignCommand(oMember2, JumpToObject(oNearestTat18_leavekray2, 1));
}
