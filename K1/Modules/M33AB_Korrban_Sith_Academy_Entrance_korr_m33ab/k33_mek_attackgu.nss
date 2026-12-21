#include "k_inc_debug"
#include "k_inc_gen_early"
#include "k_inc_utility"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
	object oAcademyGuard = GetObjectByTag("k33_academyguard", 0);
	ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_FRIENDLY_1);
	ChangeToStandardFaction(oAcademyGuard, STANDARD_FACTION_FRIENDLY_2);
	object oPistol = GetItemPossessedBy(oAcademyGuard, "G_W_BLSTRPSTL001");
	if (GetIsObjectValid(oPistol)) {
		ClearAllActions();
		AssignCommand(oAcademyGuard, ActionEquipItem(oPistol, INVENTORY_SLOT_RIGHTWEAPON, 0));
		Db_PostString("Gun valid", 10, 10, 4.0);
	}
	else {
		Db_PostString("Gun not valid", 10, 10, 4.0);
	}
	DelayCommand(0.5, GN_DetermineCombatRound(oAcademyGuard));
}
