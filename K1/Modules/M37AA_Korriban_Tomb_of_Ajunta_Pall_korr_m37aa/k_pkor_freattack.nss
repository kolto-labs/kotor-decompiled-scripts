#include "k_inc_generic_v1"
#include "k_inc_debug"

void main() {
	object oPC = GetFirstPC();
	object oItem = GetItemPossessedBy(OBJECT_SELF, "G_W_DBLSWRD005");
	if (GetIsObjectValid(oItem)) {
		ClearAllActions();
		ActionEquipItem(oItem, 4, 0);
		Db_PostString("Sword valid", 10, 10, 4.0);
	}
	else {
		Db_PostString("Sword not valid", 10, 10, 4.0);
	}
	DelayCommand(0.5, ChangeToStandardFaction(OBJECT_SELF, 1));
	DelayCommand(0.75, GN_DetermineCombatRound(oPC));
}
