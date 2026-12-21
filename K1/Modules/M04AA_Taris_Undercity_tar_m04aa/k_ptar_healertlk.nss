#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	Db_PostString("TALKING", 5, 5, 5.0);
	if ((!UT_GetTalkedToBooleanFlag(GetObjectByTag("outcastwom44", 0)))) {
		UT_NPC_InitConversation("outcastwom44", "", OBJECT_INVALID);
	}
}
