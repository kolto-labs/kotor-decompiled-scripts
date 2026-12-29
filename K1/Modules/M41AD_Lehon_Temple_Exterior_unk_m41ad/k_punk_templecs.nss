#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetIsPC(oEntering) == TRUE) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == FALSE)) && (GetGlobalBoolean("UNK_TEMPLEREADY") == TRUE)) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		if (GetGlobalBoolean("UNK_BLACKHOSTILE") == TRUE) {
			Db_PostString("inside red loop", 5, 5, 1.0);
			UT_NPC_InitConversation("unk41_rakguide", "", OBJECT_INVALID);
		}
		else {
			if (GetGlobalBoolean("Unk_RedHostile") == TRUE) {
				Db_PostString("inside black loop", 5, 5, 1.0);
				UT_NPC_InitConversation("unk41_rakguide", "", OBJECT_INVALID);
			}
		}
	}
}
