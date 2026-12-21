#include "k_inc_conv_early"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, TRUE);
		UT_NPC_InitConversation("vulklabguard", "");
	}
}
