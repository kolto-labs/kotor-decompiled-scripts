#include "k_inc_utility"

void main() {
	if ((!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		NoClicksFor(0.7);
		DelayCommand(0.5, UT_NPC_InitConversation("kaeira111", "", OBJECT_INVALID));
	}
}
