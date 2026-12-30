void main() {
	object oDrdSentry1 = GetObjectByTag("DrdSentry1", 0);
	object oDrdSentry2 = GetObjectByTag("DrdSentry2", 0);
	object oWP_G0T0DROID_1 = GetWaypointByTag("WP_G0T0DROID_1");
	object oWP_G0T0DROID_2 = GetWaypointByTag("WP_G0T0DROID_2");
	location lLoc = GetLocation(oWP_G0T0DROID_1);
	location lLoc2 = GetLocation(oWP_G0T0DROID_2);
	AssignCommand(oDrdSentry1, ActionMoveToLocation(lLoc, 0));
	AssignCommand(oDrdSentry2, ActionMoveToLocation(lLoc2, 0));
}
