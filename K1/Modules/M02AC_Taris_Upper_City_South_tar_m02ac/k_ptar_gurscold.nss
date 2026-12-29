#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if ((((GetGlobalNumber("Tar_RakSerum") == 1) && (GetGlobalBoolean("Tar_Gurney_Talk") == TRUE)) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && GetIsPC(oEntering)) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		UT_NPC_InitConversation("Gurney021", "", OBJECT_INVALID);
	}
}
