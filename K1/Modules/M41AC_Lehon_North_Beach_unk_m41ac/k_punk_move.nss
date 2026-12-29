#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	if ((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == FALSE) && (GetGlobalBoolean("UNK_THEONE") == TRUE)) {
		HoldWorldFadeInForDialog();
		SetGlobalBoolean("UNK_TEMP2", 1);
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		NoClicksFor(0.3);
		DelayCommand(0.1, UT_NPC_InitConversation("invis", "unk41_move", OBJECT_INVALID));
	}
}
