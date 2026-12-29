#include "k_inc_utility"

void main() {
	if (GetGlobalBoolean("UNK_TEMP2") == FALSE) {
		SetGlobalBoolean("UNK_TEMP", 1);
		UT_NPC_InitConversation("unk41_blackgrd", "", OBJECT_INVALID);
	}
	else {
		SetGlobalBoolean("UNK_TEMP2", 0);
	}
}
