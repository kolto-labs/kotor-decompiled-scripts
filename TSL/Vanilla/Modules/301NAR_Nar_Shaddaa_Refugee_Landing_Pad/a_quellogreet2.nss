void main() {
	object oQuello = GetObjectByTag("Quello", 0);
	object oWP_Quello_Walk1 = GetWaypointByTag("WP_Quello_Walk1");
	location lLoc = GetLocation(oWP_Quello_Walk1);
	AssignCommand(oQuello, ActionMoveToLocation(lLoc, 1));
}
