// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	if ((IsObjectPartyMember(GetEnteringObject()) && (GetGlobalNumber("Tar_Duel") >= 7)) && HasNeverTriggered()) {
 		AssignCommand(GetObjectByTag("dan26_duncan", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", ""));
 	}
 }
