// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	object oMan26_reparg = GetObjectByTag("man26_reparg", 0);
 	AssignCommand(oMan26_reparg, ActionWait(0.5));
 	AssignCommand(oMan26_reparg, UT_NPC_InitConversation("man26_reparg", "", OBJECT_INVALID));
 	DestroyObject(OBJECT_SELF, 0.0, 1, 0.0);
 }
