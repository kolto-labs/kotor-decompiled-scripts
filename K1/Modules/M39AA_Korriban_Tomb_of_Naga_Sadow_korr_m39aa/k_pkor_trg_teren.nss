#include "k_inc_kor39"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	if (((GetFlag() == FALSE) && (GetEnteringObject() == oNPC))) {
		SetFlag(TRUE);
		UT_NPC_InitConversation("kor39_cut_teren", "", OBJECT_INVALID);
	}
}
