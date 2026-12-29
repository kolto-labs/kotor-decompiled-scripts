// GetStringByStrRef hotfix

#include "k_inc_man"

void main() {
	if (IsObjectPartyMember(GetEnteringObject()) && HasNeverTriggered()) {
		TurnOffPartyAI();
		SetGlobalBoolean("DAN_JUHANI_FIGHT", 1);
		UT_NPC_InitConversation("dan14ac_cutobj01", "", OBJECT_INVALID);
	}
}
