#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		SetPartyLeader((-1));
		DelayCommand(0.15, UT_NPC_InitConversation("unk41_blackrak2", "", OBJECT_INVALID));
	}
}
