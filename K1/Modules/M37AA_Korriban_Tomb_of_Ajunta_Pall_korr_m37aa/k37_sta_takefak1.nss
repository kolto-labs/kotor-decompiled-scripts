#include "k_inc_kor37"

void main() {
	if ((GetStatueSwordReceived() == 0)) {
		object oK37_trg_ajunta = GetObjectByTag("k37_trg_ajunta", 0);
		UT_SetPlotBooleanFlag(oK37_trg_ajunta, SW_PLOT_BOOLEAN_01, 0);
		SetStatueSwordCorrect(0);
		SetStatueSwordReceived(1);
		object oPC = GetFirstPC();
		object oNPC = GetPartyMemberByIndex(1);
		object oSecondCompanion = GetPartyMemberByIndex(2);
		object oPCFirstFalseSword = GetItemPossessedBy(oPC, "k37_itm_freednf1");
		object oFirstCompanionFirstFalseSword = GetItemPossessedBy(oNPC, "k37_itm_freednf1");
		object oSecondCompanionFirstFalseSword = GetItemPossessedBy(oSecondCompanion, "k37_itm_freednf1");
		if (GetIsObjectValid(oPCFirstFalseSword)) {
			DestroyObject(oPCFirstFalseSword, 0.0, 0, 0.0);
		}
		if (GetIsObjectValid(oFirstCompanionFirstFalseSword)) {
			DestroyObject(oFirstCompanionFirstFalseSword, 0.0, 0, 0.0);
		}
		if (GetIsObjectValid(oSecondCompanionFirstFalseSword)) {
			DestroyObject(oSecondCompanionFirstFalseSword, 0.0, 0, 0.0);
		}
		SetLocked(OBJECT_SELF, 1);
		RevealSwordStatue();
	}
}
