#include "k_inc_utility"

 void main() {
 	object oEntering = GetEnteringObject();
 	if (GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) {
 		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
 		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
 		UT_NPC_InitConversation("davik081", "", GetObjectByTag("tar08_sw08aa", 0));
 	}
 }
