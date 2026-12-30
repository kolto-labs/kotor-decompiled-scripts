#include "k_inc_tat_v1"

void main() {
	object oNearestTat18_tusken05 = GetNearestObjectByTag("tat18_tusken05", OBJECT_SELF, 1);
	object object3 = GetNearestObjectByTag("tat18_tusken05", OBJECT_SELF, 2);
	object oNearestTat18_tusken06 = GetNearestObjectByTag("tat18_tusken06", OBJECT_SELF, 1);
	SetDialogPlaceableCamera(10);
	ChangeToStandardFaction(oNearestTat18_tusken05, 1);
	ChangeToStandardFaction(object3, 1);
	ChangeToStandardFaction(oNearestTat18_tusken06, 1);
	AssignCommand(oNearestTat18_tusken05, DelayCommand(2.0, GN_DetermineCombatRound()));
	AssignCommand(object3, DelayCommand(2.0, GN_DetermineCombatRound()));
	AssignCommand(oNearestTat18_tusken06, DelayCommand(2.0, GN_DetermineCombatRound()));
}
