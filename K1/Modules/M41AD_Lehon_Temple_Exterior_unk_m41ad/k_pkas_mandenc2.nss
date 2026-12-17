#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oNearestKas25_mand_invis = GetNearestObjectByTag("kas25_mand_invis", OBJECT_SELF, 1);
	if (((GetIsPC(oEntering) == 1) && (!UT_GetUnderAttack(oEntering)))) {
		if (((GetIsObjectValid(GetItemInSlot(4, oEntering)) == 0) && (GetIsObjectValid(GetItemInSlot(5, oEntering)) == 0))) {
			AssignCommand(oNearestKas25_mand_invis, ActionStartConversation(oEntering, "", 0, 0, 1, "", "", "", "", "", ""));
			DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
		}
	}
}
