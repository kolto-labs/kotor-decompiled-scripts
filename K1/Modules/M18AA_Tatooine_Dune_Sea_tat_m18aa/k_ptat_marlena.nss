// GetStringByStrRef hotfix

#include "k_inc_tat"

 void main() {
 	object oEntering = GetEnteringObject();
 	if (IsObjectPartyMember(oEntering) == 1) {
 		UT_NPC_InitConversation("tat18_10wife_01", "", OBJECT_INVALID);
 		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
 	}
 }
