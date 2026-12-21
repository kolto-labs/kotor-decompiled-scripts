#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	if ((GetEnteringObject() == oNPC)) {
		UT_NPC_InitConversation("kor39_acidwall", "", OBJECT_INVALID);
	}
}
