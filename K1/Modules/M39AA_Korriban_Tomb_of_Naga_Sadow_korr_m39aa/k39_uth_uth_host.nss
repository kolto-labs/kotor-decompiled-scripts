#include "k_inc_kor39"
#include "k_inc_generic"
#include "k_inc_debug"

void sub1(int intParam1) {
	SetGlobalNumber("KOR39_SITH_HOSTILE", intParam1);
}

void main() {
	object oKor39_yuthura = GetObjectByTag("kor39_yuthura", 0);
	object oKor39_uthar = GetObjectByTag("kor39_uthar", 0);
	object oPC = GetFirstPC();
	ChangeToStandardFaction(oKor39_yuthura, 2);
	ChangeToStandardFaction(OBJECT_SELF, 1);
	sub1(2);
	object object7 = GetItemPossessedBy(OBJECT_SELF, "G_W_DBLSBR002");
	if (GetIsObjectValid(object7)) {
		object oRWeapItem = GetItemInSlot(4, OBJECT_SELF);
		if (!GetIsObjectValid(oRWeapItem)) {
			ClearAllActions();
			ActionEquipItem(object7, 4, 0);
			Db_PostString("Sword valid", 10, 10, 4.0);
		}
		else {
			Db_PostString("Sword already in slot", 10, 10, 5.0);
		}
	}
	else {
		Db_PostString("Sword not valid", 10, 10, 4.0);
	}
	object object11 = GetItemPossessedBy(oKor39_yuthura, "g_w_lghtsbr02");
	if (GetIsObjectValid(object11)) {
		object object13 = GetItemInSlot(4, oKor39_yuthura);
		if (!GetIsObjectValid(object13)) {
			AssignCommand(oKor39_yuthura, ClearAllActions());
			AssignCommand(oKor39_yuthura, ActionEquipItem(object11, 4, 0));
			Db_PostString("Yuthura Sword valid", 12, 12, 4.0);
		}
		else {
			Db_PostString("Sword already in slot", 10, 10, 5.0);
		}
	}
	else {
		Db_PostString("Yuthura Sword not valid", 12, 12, 4.0);
	}
	object object15 = GetItemPossessedBy(oKor39_yuthura, "g_w_shortsbr02");
	if (GetIsObjectValid(object15)) {
		object oLWeapItem = GetItemInSlot(5, oKor39_yuthura);
		if (!GetIsObjectValid(oLWeapItem)) {
			AssignCommand(oKor39_yuthura, ClearAllActions());
			AssignCommand(oKor39_yuthura, ActionEquipItem(object15, 5, 0));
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
	DelayCommand(1.0, GN_DetermineCombatRound(oPC));
	DelayCommand(1.0, AssignCommand(oKor39_yuthura, GN_DetermineCombatRound(oKor39_uthar)));
}
