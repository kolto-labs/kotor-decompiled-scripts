#include "k_inc_tat_combat"
#include "k_inc_tat_dune_flags"

void SetTuskenAmbushLocal(int bValue) {
	if (((bValue == 1) || (bValue == 0))) {
		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_01, bValue);
	}
	return;
}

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
	location lAmbusher1 = GetLocation(oTat18_wp_tuskam1);
	location lAmbusher2 = GetLocation(oTat18_wp_tuskam2);
	location lAmbusher3 = GetLocation(oTat18_wp_tuskam3);
	location lAmbusher4 = GetLocation(oTat18_wp_tuskam4);
	location lAmbusher5 = GetLocation(oTat18_wp_tuskam5);
	location lAmbusher6 = GetLocation(oTat18_wp_tuskam6);
	ActionPauseConversation();
	DelayCommand(5.0, ActionResumeConversation());
	DelayCommand(2.0, SetDialogPlaceableCamera(3));
	SetTuskenAmbushLocal(1);
	object oFirstAmbusher = CreateObject(1, "tat18_tusken04", lAmbusher1, 0);
	object oSecondAmbusher = CreateObject(1, "tat18_tusken04", lAmbusher2, 0);
	object oThirdAmbusher = CreateObject(1, "tat18_tusken04", lAmbusher3, 0);
	object oFourthAmbusher = CreateObject(1, "tat18_tusken04", lAmbusher4, 0);
	AssignCommand(oFirstAmbusher, DelayCommand(0.1, ActionMoveToObject(oTat18_wp_tuskmov, 1, 1.0)));
	AssignCommand(oSecondAmbusher, DelayCommand(0.1, ActionMoveToObject(oTat18_wp_tuskmo2, 1, 1.0)));
	AssignCommand(oThirdAmbusher, DelayCommand(0.1, ActionMoveToObject(oTat18_wp_tuskmo3, 1, 1.0)));
	AssignCommand(oFourthAmbusher, DelayCommand(0.1, ActionMoveToObject(oTat18_wp_tuskmo4, 1, 1.0)));
	object oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	while ((GetIsObjectValid(oAreaObject) == 1)) {
		if (((GetTag(oAreaObject) == "tat18_13craw1_01") || (GetTag(oAreaObject) == "tat18_13craw2_01"))) {
			ChangeToStandardFaction(oAreaObject, 2);
			AssignCommand(oAreaObject, ClearAllActions());
			AssignCommand(oAreaObject, GN_DetermineCombatRound(OBJECT_INVALID));
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
}
