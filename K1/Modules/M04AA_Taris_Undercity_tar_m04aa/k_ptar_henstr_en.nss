#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(GetPartyMemberByIndex(0), ClearAllActions());
		UT_NPC_InitConversation("OutcastWoman043", "", GetObjectByTag("tar04_wppchendar", 0));
	}
}
