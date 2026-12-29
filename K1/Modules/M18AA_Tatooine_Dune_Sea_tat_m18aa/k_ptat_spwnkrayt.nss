void main() {
	object oTat18_hunter_01 = GetObjectByTag("tat18_hunter_01", 0);
	object oTat18_wp_kraytft = GetWaypointByTag("tat18_wp_kraytft");
	location lLoc = GetLocation(oTat18_wp_kraytft);
	if (GetIsObjectValid(oTat18_hunter_01) == TRUE) {
		DestroyObject(oTat18_hunter_01, 0.0, 0, 0.0);
	}
	CreateObject(1, "tat18_kraytdrag", lLoc, 0);
}
