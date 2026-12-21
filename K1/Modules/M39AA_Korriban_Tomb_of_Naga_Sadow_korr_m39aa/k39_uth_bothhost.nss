#include "k_inc_kor39"
#include "k_inc_debug"
#include "k_inc_generic"

void main() {
	object oYuthura = GetObjectByTag("kor39_yuthura", 0);
	object oPC = GetFirstPC();
	ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_HOSTILE_1);
	ChangeToStandardFaction(oYuthura, STANDARD_FACTION_HOSTILE_1);
	SetSithHostile(3);
	object oUtharSaber = GetItemPossessedBy(OBJECT_SELF, "G_W_DBLSBR002");
	if (GetIsObjectValid(oUtharSaber)) {
		object oRWeapItem = GetItemInSlot(4, OBJECT_SELF);
		if ((!GetIsObjectValid(oRWeapItem))) {
			ClearAllActions();
			ActionEquipItem(oUtharSaber, 4, 0);
			Db_PostString("Uthar Sword valid", 10, 10, 4.0);
		}
		else {
			Db_PostString("Sword already in slot", 10, 10, 5.0);
		}
	}
	else {
		Db_PostString("Uthar Sword not valid", 10, 10, 4.0);
	}
	object oYuthuraSaber = GetItemPossessedBy(oYuthura, "g_w_lghtsbr02");
	if (GetIsObjectValid(oYuthuraSaber)) {
		object oYuthuraWeapon = GetItemInSlot(4, oYuthura);
		if ((!GetIsObjectValid(oYuthuraWeapon))) {
			AssignCommand(oYuthura, ClearAllActions());
			AssignCommand(oYuthura, ActionEquipItem(oYuthuraSaber, 4, 0));
			Db_PostString("Yuthura Sword valid", 12, 12, 4.0);
		}
		else {
			Db_PostString("Sword already in slot", 10, 10, 5.0);
		}
	}
	else {
		Db_PostString("Yuthura Sword not valid", 12, 12, 4.0);
	}
	object oShortSaber = GetItemPossessedBy(oYuthura, "g_w_shortsbr02");
	if (GetIsObjectValid(oShortSaber)) {
		object oLWeapItem = GetItemInSlot(5, oYuthura);
		if ((!GetIsObjectValid(oLWeapItem))) {
			AssignCommand(oYuthura, ClearAllActions());
			AssignCommand(oYuthura, ActionEquipItem(oShortSaber, 5, 0));
			Db_PostString("Yuthura Sword 2 valid", 12, 12, 4.0);
		}
		else {
			Db_PostString("Sword already in slot", 10, 10, 5.0);
		}
	}
	else {
		Db_PostString("Yuthura Sword 2 not valid", 12, 12, 4.0);
	}
	SetMinOneHP(OBJECT_SELF, 0);
	SetMinOneHP(oYuthura, 0);
	DelayCommand(1.0, GN_DetermineCombatRound(oPC));
	DelayCommand(1.0, AssignCommand(oYuthura, GN_DetermineCombatRound(oPC)));
}
