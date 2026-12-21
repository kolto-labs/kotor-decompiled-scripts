#include "k_inc_kor37"

void main() {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(1);
	object oSecondCompanion = GetPartyMemberByIndex(2);
	object oItem = GetItemPossessedBy(oPC, "k37_itm_freedont");
	object object9 = GetItemPossessedBy(oNPC, "k37_itm_freedont");
	object object11 = GetItemPossessedBy(oSecondCompanion, "k37_itm_freedont");
	if ((((GetTombTriggerFired() == 0) && ((GetIsObjectValid(oItem) || GetIsObjectValid(object9)) || GetIsObjectValid(object11))) && (GetEnteringObject() == oPC))) {
		SetTombTriggerFired(1);
		int int5 = 0;
		object oG_tukata01 = GetObjectByTag("g_tukata01", int5);
		if (GetIsObjectValid(oG_tukata01)) {
			while (GetIsObjectValid(oG_tukata01)) {
				if (GetIsObjectValid(oG_tukata01)) {
					DelayCommand(0.5, DestroyObject(oG_tukata01, 0.0, 1, 0.0));
				}
				(int5++);
				oG_tukata01 = GetObjectByTag("g_tukata01", int5);
			}
		}
		int int9 = 0;
		object oG_tukata02 = GetObjectByTag("k37_enc_dire", int9);
		if (GetIsObjectValid(oG_tukata02)) {
			while (GetIsObjectValid(oG_tukata02)) {
				if (GetIsObjectValid(oG_tukata02)) {
					DelayCommand(0.5, DestroyObject(oG_tukata02, 0.0, 1, 0.0));
				}
				(int9++);
				oG_tukata02 = GetObjectByTag("g_tukata02", int9);
			}
		}
	}
}
