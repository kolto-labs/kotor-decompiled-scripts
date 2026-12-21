#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	if ((((GetIsPC(oEntering) == 1) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0)) && (GetGlobalBoolean("UNK_TEMPLEREADY") == 1))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		if ((GetGlobalBoolean("UNK_BLACKHOSTILE") == 1)) {
			Db_PostString("inside red loop", 5, 5, 1.0);
			UT_NPC_InitConversation("unk41_rakguide", "", OBJECT_INVALID);
		}
		else {
			if ((GetGlobalBoolean("Unk_RedHostile") == 1)) {
				Db_PostString("inside black loop", 5, 5, 1.0);
				UT_NPC_InitConversation("unk41_rakguide", "", OBJECT_INVALID);
			}
		}
	}
}
