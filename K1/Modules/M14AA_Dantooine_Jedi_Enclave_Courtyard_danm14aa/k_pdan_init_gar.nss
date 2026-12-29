#include "k_inc_dan"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (GetGlobalBoolean("DAN_GARF_DONE") == 0))) {
		UT_NPC_InitConversation("dan14_settlerm", "", OBJECT_INVALID);
	}
}
