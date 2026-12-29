void main() {
	object oWP_PC_1 = GetWaypointByTag("WP_PC_1");
	location lLoc = GetLocation(oWP_PC_1);
	AssignCommand(GetFirstPC(), ActionMoveToLocation(lLoc, 0));
}
