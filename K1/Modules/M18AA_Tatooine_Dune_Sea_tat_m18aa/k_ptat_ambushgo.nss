void main() {
	object oTat18_gurkespawn = GetWaypointByTag("tat18_gurkespawn");
	object oTat18_ugzakspawn = GetWaypointByTag("tat18_ugzakspawn");
	object oTat18_narkaspawn = GetWaypointByTag("tat18_narkaspawn");
	location lLoc = GetLocation(oTat18_gurkespawn);
	location lLoc2 = GetLocation(oTat18_ugzakspawn);
	location lLoc3 = GetLocation(oTat18_narkaspawn);
	object oTat18_12gurke_01 = CreateObject(1, "tat18_12gurke_01", lLoc, 0);
	CreateObject(1, "tat18_12ugzak_01", lLoc2, 0);
	CreateObject(1, "tat18_12narka_01", lLoc3, 0);
}
