#include "k_inc_kor37"

void main() {
	if ((GetTombTalkedTo() && (GetStatueSwordReceived() == 0))) {
		object oFirstFalseSword = GetItemPossessedBy(OBJECT_SELF, "k37_itm_freednf1");
		object oSecondFalseSword = GetItemPossessedBy(OBJECT_SELF, "k37_itm_freednf2");
		object oItem = GetItemPossessedBy(OBJECT_SELF, "k37_itm_freedont");
		if (((GetIsObjectValid(oFirstFalseSword) == 1) || (GetIsObjectValid(oSecondFalseSword) == 1))) {
			SetStatueSwordCorrect(0);
		}
		else {
			if ((GetIsObjectValid(oItem) == 1)) {
				SetStatueSwordCorrect(1);
			}
		}
		object oKor37_freedon = GetObjectByTag("kor37_freedon", 0);
		object oPC = GetFirstPC();
		DelayCommand(1.0, AssignCommand(oKor37_freedon, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "")));
		SetStatueSwordReceived(1);
		SetLocked(OBJECT_SELF, 1);
	}
}
