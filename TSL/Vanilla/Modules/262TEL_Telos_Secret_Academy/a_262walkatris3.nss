void main() {
	object oAtris = GetObjectByTag("Atris", 0);
	object oWP_Atris_1 = GetWaypointByTag("WP_Atris_1");
	object oWP_Atris_2 = GetWaypointByTag("WP_Atris_2");
	object oWP_Atris_3 = GetWaypointByTag("WP_Atris_3");
	object oWP_Atris_4 = GetWaypointByTag("WP_Atris_4");
	object oWP_Atris_5 = GetWaypointByTag("WP_Atris_5");
	location lLoc = GetLocation(oWP_Atris_1);
	location lLoc2 = GetLocation(oWP_Atris_2);
	location lLoc3 = GetLocation(oWP_Atris_3);
	location lLoc4 = GetLocation(oWP_Atris_4);
	location lLoc5 = GetLocation(oWP_Atris_5);
	SetLockOrientationInDialog(oAtris, 1);
	AssignCommand(oAtris, ActionMoveToLocation(lLoc, 0));
}
