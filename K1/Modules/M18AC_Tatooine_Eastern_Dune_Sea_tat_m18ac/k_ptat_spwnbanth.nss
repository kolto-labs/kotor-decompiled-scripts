void main() {
	object oWP_tat18_bantha1_05 = GetWaypointByTag("WP_tat18_bantha1_05");
	object oWP_tat18_bantha2_05 = GetWaypointByTag("WP_tat18_bantha2_05");
	object oWP_tat18_bantha3_05 = GetWaypointByTag("WP_tat18_bantha3_05");
	location lLoc = GetLocation(oWP_tat18_bantha1_05);
	location lLoc2 = GetLocation(oWP_tat18_bantha2_05);
	location lLoc3 = GetLocation(oWP_tat18_bantha3_05);
	CreateObject(1, "tat18_bantha1", lLoc, 0);
	CreateObject(1, "tat18_bantha2", lLoc2, 0);
	CreateObject(1, "tat18_bantha3", lLoc3, 0);
	ActionPauseConversation();
	DelayCommand(1.0, ActionResumeConversation());
}
