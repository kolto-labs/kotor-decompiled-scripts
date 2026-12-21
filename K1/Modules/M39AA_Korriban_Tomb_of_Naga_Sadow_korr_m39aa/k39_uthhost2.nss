#include "k_inc_kor39"
#include "k_inc_debug"
#include "k_inc_gen_early"

void main() {
	ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_HOSTILE_1);
	SetGlobalNumber("KOR_FINAL_TEST", 4);
	object oUtharSaber = GetItemPossessedBy(OBJECT_SELF, "G_W_DBLSBR002");
	if (GetIsObjectValid(oUtharSaber)) {
		object oRWeapItem = GetItemInSlot(4, OBJECT_SELF);
		if ((!GetIsObjectValid(oRWeapItem))) {
			ClearAllActions();
			ActionEquipItem(oUtharSaber, 4, 0);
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
