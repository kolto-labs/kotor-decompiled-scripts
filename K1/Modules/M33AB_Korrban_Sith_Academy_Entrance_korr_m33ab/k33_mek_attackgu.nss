#include "k_inc_generic_v1"
#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
	object oK33_academyguard = GetObjectByTag("k33_academyguard", 0);
	ChangeToStandardFaction(OBJECT_SELF, 2);
	ChangeToStandardFaction(oK33_academyguard, 4);
	object object3 = GetItemPossessedBy(oK33_academyguard, "G_W_BLSTRPSTL001");
	if (GetIsObjectValid(object3)) {
		ClearAllActions();
		AssignCommand(oK33_academyguard, ActionEquipItem(object3, 4, 0));
		Db_PostString("Gun valid", 10, 10, 4.0);
	}
	else {
		Db_PostString("Gun not valid", 10, 10, 4.0);
	}
	DelayCommand(0.5, GN_DetermineCombatRound(oK33_academyguard));
}
