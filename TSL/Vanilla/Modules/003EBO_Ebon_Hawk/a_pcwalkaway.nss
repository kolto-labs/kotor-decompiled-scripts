void main() {
	object oWP_from_outside = GetWaypointByTag("WP_from_outside");
	location lLoc = GetLocation(oWP_from_outside);
	AssignCommand(GetFirstPC(), ActionMoveToLocation(lLoc, 0));
}
