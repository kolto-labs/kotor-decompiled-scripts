void main() {
	object oAtris = GetObjectByTag("Atris", 0);
	object oWP_Atris_4 = GetWaypointByTag("WP_Atris_4");
	location lLoc = GetLocation(oWP_Atris_4);
	AssignCommand(oAtris, ActionMoveToLocation(lLoc, 0));
}
