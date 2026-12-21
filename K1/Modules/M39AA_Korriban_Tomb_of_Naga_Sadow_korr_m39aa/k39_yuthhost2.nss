#include "k_inc_kor39"
#include "k_inc_debug"
#include "k_inc_generic"

void main() {
	SetGlobalNumber("KOR_FINAL_TEST", 4);
	ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_HOSTILE_1);
	object oYuthuraSaber = GetItemPossessedBy(OBJECT_SELF, "g_w_lghtsbr02");
	if (GetIsObjectValid(oYuthuraSaber)) {
		object oRWeapItem = GetItemInSlot(4, OBJECT_SELF);
		if ((!GetIsObjectValid(oRWeapItem))) {
			ClearAllActions();
			ActionEquipItem(oYuthuraSaber, 4, 0);
			Db_PostString("Sword valid", 10, 10, 4.0);
		}
		else {
			Db_PostString("Sword already in slot", 10, 10, 5.0);
		}
	}
	else {
		Db_PostString("Sword not valid", 10, 10, 4.0);
	}
	object oShortSaber = GetItemPossessedBy(OBJECT_SELF, "g_w_shortsbr02");
	if (GetIsObjectValid(oShortSaber)) {
		object oLWeapItem = GetItemInSlot(5, OBJECT_SELF);
		if ((!GetIsObjectValid(oLWeapItem))) {
			ClearAllActions();
			ActionEquipItem(oShortSaber, 5, 0);
			Db_PostString("Yuthura Sword 2 valid", 12, 12, 4.0);
		}
		else {
			Db_PostString("Sword already in slot", 10, 10, 5.0);
		}
	}
	else {
		Db_PostString("Yuthura Sword 2 not valid", 12, 12, 4.0);
	}
	object oPC = GetFirstPC();
	DelayCommand(0.5, GN_DetermineCombatRound(oPC));
}
