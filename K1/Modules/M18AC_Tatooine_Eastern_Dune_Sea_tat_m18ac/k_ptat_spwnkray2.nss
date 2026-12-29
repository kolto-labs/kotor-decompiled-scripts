void main() {
	object oTat18_wp_kraytf2 = GetWaypointByTag("tat18_wp_kraytf2");
	location lLoc = GetLocation(oTat18_wp_kraytf2);
	CreateObject(1, "tat18_kraytdrag", lLoc, 0);
}
