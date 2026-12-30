#include "k_inc_tat_v1"

void main() {
	object oTat18_wp_tuskam1 = GetWaypointByTag("tat18_wp_tuskam1");
	object oTat18_wp_tuskam2 = GetWaypointByTag("tat18_wp_tuskam2");
	object oTat18_wp_tuskam3 = GetWaypointByTag("tat18_wp_tuskam3");
	object oTat18_wp_tuskam4 = GetWaypointByTag("tat18_wp_tuskam4");
	object oTat18_wp_tuskam5 = GetWaypointByTag("tat18_wp_tuskam5");
	object oTat18_wp_tuskam6 = GetWaypointByTag("tat18_wp_tuskam6");
	object oTat18_wp_tuskmov = GetWaypointByTag("tat18_wp_tuskmov");
	object oTat18_wp_tuskmo2 = GetWaypointByTag("tat18_wp_tuskmo2");
	object oTat18_wp_tuskmo3 = GetWaypointByTag("tat18_wp_tuskmo3");
	object oTat18_wp_tuskmo4 = GetWaypointByTag("tat18_wp_tuskmo4");
	location lLoc = GetLocation(oTat18_wp_tuskam1);
	location lLoc2 = GetLocation(oTat18_wp_tuskam2);
	location lLoc3 = GetLocation(oTat18_wp_tuskam3);
	location lLoc4 = GetLocation(oTat18_wp_tuskam4);
	location lLoc5 = GetLocation(oTat18_wp_tuskam5);
	location lLoc6 = GetLocation(oTat18_wp_tuskam6);
	ActionPauseConversation();
	DelayCommand(5.0, ActionResumeConversation());
	DelayCommand(2.0, SetDialogPlaceableCamera(3));
	SetTuskenAmbushLocal(1);
	object oTat18_tusken04 = CreateObject(1, "tat18_tusken04", lLoc, 0);
	object object23 = CreateObject(1, "tat18_tusken04", lLoc2, 0);
	object object25 = CreateObject(1, "tat18_tusken04", lLoc3, 0);
	object object27 = CreateObject(1, "tat18_tusken04", lLoc4, 0);
	AssignCommand(oTat18_tusken04, DelayCommand(0.1, ActionMoveToObject(oTat18_wp_tuskmov, 1, 1.0)));
	AssignCommand(object23, DelayCommand(0.1, ActionMoveToObject(oTat18_wp_tuskmo2, 1, 1.0)));
	AssignCommand(object25, DelayCommand(0.1, ActionMoveToObject(oTat18_wp_tuskmo3, 1, 1.0)));
	AssignCommand(object27, DelayCommand(0.1, ActionMoveToObject(oTat18_wp_tuskmo4, 1, 1.0)));
	object oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	while (GetIsObjectValid(oAreaObject) == TRUE) {
		if ((GetTag(oAreaObject) == "tat18_13craw1_01") || (GetTag(oAreaObject) == "tat18_13craw2_01")) {
			ChangeToStandardFaction(oAreaObject, 2);
			AssignCommand(oAreaObject, ClearAllActions());
			AssignCommand(oAreaObject, GN_DetermineCombatRound());
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
}
