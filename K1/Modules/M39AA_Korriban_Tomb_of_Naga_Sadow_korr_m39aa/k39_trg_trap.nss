#include "k_inc_kor39"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	if (((GetFlag() == 0) && (GetEnteringObject() == oNPC))) {
		SetFlag(1);
		UT_NPC_InitConversation("kor39_cutscene2", "", OBJECT_INVALID);
	}
}
