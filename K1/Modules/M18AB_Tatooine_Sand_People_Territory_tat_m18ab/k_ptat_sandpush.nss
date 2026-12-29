void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oTat18_wp_guard1 = GetWaypointByTag("tat18_wp_guard1");
	object oTat18_wp_guard2 = GetWaypointByTag("tat18_wp_guard2");
	object oTat18_wp_guard3 = GetWaypointByTag("tat18_wp_guard3");
	AssignCommand(oNPC, JumpToObject(oTat18_wp_guard1, 1));
	AssignCommand(oMember, JumpToObject(oTat18_wp_guard2, 1));
	AssignCommand(oMember2, JumpToObject(oTat18_wp_guard3, 1));
}
