#include "k_inc_kor39"
#include "k_inc_generic"
#include "k_inc_debug"

void sub1(int intParam1) {
	SetGlobalNumber("KOR39_SITH_HOSTILE", intParam1);
}

void main() {
	object oKor39_yuthura = GetObjectByTag("kor39_yuthura", 0);
	object oPC = GetFirstPC();
	ChangeToStandardFaction(oKor39_yuthura, 1);
	sub1(1);
	object object5 = GetItemPossessedBy(oKor39_yuthura, "g_w_lghtsbr02");
	if (GetIsObjectValid(object5)) {
		object oRWeapItem = GetItemInSlot(4, oKor39_yuthura);
		if (!GetIsObjectValid(oRWeapItem)) {
			AssignCommand(oKor39_yuthura, ClearAllActions());
			AssignCommand(oKor39_yuthura, ActionEquipItem(object5, 4, 0));
			Db_PostString("Yuthura Sword valid", 12, 12, 4.0);
		}
		else {
			Db_PostString("Sword already in slot", 10, 10, 5.0);
		}
	}
	else {
		Db_PostString("Yuthura Sword not valid", 12, 12, 4.0);
	}
	object object9 = GetItemPossessedBy(oKor39_yuthura, "g_w_shortsbr02");
	if (GetIsObjectValid(object9)) {
		object oLWeapItem = GetItemInSlot(5, oKor39_yuthura);
		if (!GetIsObjectValid(oLWeapItem)) {
			AssignCommand(oKor39_yuthura, ClearAllActions());
			AssignCommand(oKor39_yuthura, ActionEquipItem(object9, 5, 0));
			Db_PostString("Yuthura Sword 2 valid", 12, 12, 4.0);
		}
		else {
			Db_PostString("Sword already in slot", 10, 10, 5.0);
		}
	}
	else {
		Db_PostString("Yuthura Sword 2 not valid", 12, 12, 4.0);
	}
	SetMinOneHP(oKor39_yuthura, 0);
	DelayCommand(1.0, AssignCommand(oKor39_yuthura, GN_DetermineCombatRound(oPC)));
}
