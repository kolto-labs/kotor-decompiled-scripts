#include "k_inc_kor39"
#include "k_inc_generic_v1"
#include "k_inc_debug"

void main() {
	ChangeToStandardFaction(OBJECT_SELF, 1);
	SetGlobalNumber("KOR_FINAL_TEST", 4);
	object object1 = GetItemPossessedBy(OBJECT_SELF, "G_W_DBLSBR002");
	if (GetIsObjectValid(object1)) {
		object oRWeapItem = GetItemInSlot(4, OBJECT_SELF);
		if (!GetIsObjectValid(oRWeapItem)) {
			ClearAllActions();
			ActionEquipItem(object1, 4, 0);
			Db_PostString("Sword valid", 10, 10, 4.0);
		}
		else {
			Db_PostString("Sword already in slot", 10, 10, 5.0);
		}
	}
	else {
		Db_PostString("Sword not valid", 10, 10, 4.0);
	}
	SetMinOneHP(OBJECT_SELF, 0);
	object oPC = GetFirstPC();
	DelayCommand(0.5, GN_DetermineCombatRound(oPC));
}
