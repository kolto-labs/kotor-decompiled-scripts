// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	object oEntering = GetEnteringObject();
 	if (IsObjectPartyMember(oEntering) && HasNeverTriggered()) {
 		AssignCommand(GetNearestObjectByTag("man26ae_cutobj01", OBJECT_SELF, 1), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", ""));
 	}
 }
