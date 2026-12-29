#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	NoClicksFor(1.2);
	DelayCommand(1.0, UT_NPC_InitConversation("kor38b_jorakuln", "", OBJECT_INVALID));
	DelayCommand(1.0, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
}
