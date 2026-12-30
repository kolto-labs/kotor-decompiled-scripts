#include "k_inc_kor39"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	if (((GetFlag() == 0) && (GetEnteringObject() == oNPC))) {
		SetFlag(1);
		UT_NPC_InitConversation("kor39_cut_teren", "", OBJECT_INVALID);
	}
}
