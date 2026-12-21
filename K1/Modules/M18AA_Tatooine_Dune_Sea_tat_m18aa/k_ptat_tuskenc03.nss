#include "k_inc_tat_combat"

void main() {
	object oFirstTusken = GetNearestObjectByTag("tat18_tusken05", OBJECT_SELF, 1);
	object oSecondTusken = GetNearestObjectByTag("tat18_tusken05", OBJECT_SELF, 2);
	object oThirdTusken = GetNearestObjectByTag("tat18_tusken06", OBJECT_SELF, 1);
	SetDialogPlaceableCamera(10);
	ChangeToStandardFaction(oFirstTusken, 1);
	ChangeToStandardFaction(oSecondTusken, 1);
	ChangeToStandardFaction(oThirdTusken, 1);
	AssignCommand(oFirstTusken, DelayCommand(2.0, GN_DetermineCombatRound(OBJECT_INVALID)));
	AssignCommand(oSecondTusken, DelayCommand(2.0, GN_DetermineCombatRound(OBJECT_INVALID)));
	AssignCommand(oThirdTusken, DelayCommand(2.0, GN_DetermineCombatRound(OBJECT_INVALID)));
}
