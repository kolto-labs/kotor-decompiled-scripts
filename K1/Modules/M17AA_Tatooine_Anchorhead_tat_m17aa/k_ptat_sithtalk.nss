// GetStringByStrRef hotfix

#include "k_inc_tat"

 void main() {
 	object oEntering = GetEnteringObject();
 	if (GetIsPC(oEntering)) {
 		UT_NPC_InitConversation("tat17_darkjedi01", "", OBJECT_INVALID);
 		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
 	}
 }
