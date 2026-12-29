// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	if (IsObjectPartyMember(GetEnteringObject()) && HasNeverTriggered()) {
 		UT_NPC_InitConversation("man27_node01", "", OBJECT_INVALID);
 	}
 }
