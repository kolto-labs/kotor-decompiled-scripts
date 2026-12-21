#include "k_inc_kor37"

void main() {
	if ((GetStatueSwordReceived() == 0)) {
		SetStatueSwordCorrect(1);
		SetStatueSwordReceived(1);
		object oPC = GetFirstPC();
		object oNPC = GetPartyMemberByIndex(1);
		object oSecondCompanion = GetPartyMemberByIndex(2);
		object oItem = GetItemPossessedBy(oPC, "k37_itm_freedont");
		object object9 = GetItemPossessedBy(oNPC, "k37_itm_freedont");
		object object11 = GetItemPossessedBy(oSecondCompanion, "k37_itm_freedont");
		if (GetIsObjectValid(oItem)) {
			DestroyObject(oItem, 0.0, 0, 0.0);
		}
		else {
			if (GetIsObjectValid(object9)) {
				DestroyObject(object9, 0.0, 0, 0.0);
			}
			else {
				if (GetIsObjectValid(object11)) {
					DestroyObject(object11, 0.0, 0, 0.0);
				}
			}
		}
		object oK37_trg_ajunta = GetObjectByTag("k37_trg_ajunta", 0);
		UT_SetPlotBooleanFlag(oK37_trg_ajunta, SW_PLOT_BOOLEAN_01, 0);
		RevealSwordStatue();
	}
}
