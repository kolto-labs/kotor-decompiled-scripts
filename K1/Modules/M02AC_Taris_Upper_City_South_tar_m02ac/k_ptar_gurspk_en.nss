#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	if (((((GetGlobalNumber("Tar_ZelkaTk") == 2) && (GetGlobalNumber("TAR_RAKSERUM") != 1)) && GetIsPC(oEntering)) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		Db_PostString("gurney talking", 5, 5, 1.0);
		UT_NPC_InitConversation("Gurney021", "", OBJECT_INVALID);
	}
}
