void main() {
	object oStunt12_wp_03 = GetWaypointByTag("stunt12_wp_03");
	location lLoc = GetLocation(oStunt12_wp_03);
	CreateObject(1, "stunt12_malak", lLoc, 0);
}
