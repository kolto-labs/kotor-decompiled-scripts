#include "k_inc_dan"

void main() {
	if (((IsObjectPartyMember(GetEnteringObject()) && (GetGlobalNumber("DAN_JUHANI_PLOT") == 2)) && HasNeverTriggered())) {
		UT_NPC_InitConversation("dan13_belaya", "", OBJECT_INVALID);
	}
}
