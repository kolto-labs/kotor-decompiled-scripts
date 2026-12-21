#include "k_inc_man_old"

void main() {
	if ((IsObjectPartyMember(GetEnteringObject()) && HasNeverTriggered())) {
		UT_NPC_InitConversation("man26_sithyell", "", OBJECT_INVALID);
	}
}
