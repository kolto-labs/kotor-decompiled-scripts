void main() {
	object oMand = GetObjectByTag("mand", 0);
	object oMn_dhagonoffice = GetWaypointByTag("mn_dhagonoffice");
	location lLoc = GetLocation(oMn_dhagonoffice);
	if (GetIsObjectValid(oMand)) {
		AssignCommand(oMand, ClearAllActions());
	}
}
