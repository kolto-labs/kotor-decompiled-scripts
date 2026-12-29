// GetStringByStrRef hotfix

#include "k_inc_tat"

 void main() {
 	object oEntering = GetEnteringObject();
 	object oPC = GetFirstPC();
 	object oNearestTat18_kraytspea2 = GetNearestObjectByTag("tat18_kraytspea2", oPC, 1);
 	if (GetIsPC(oEntering) == TRUE) {
 		if (GetKraytMapGlobal() == 0) {
 			UT_NPC_InitConversation("tat18_kraytspea2", "", OBJECT_INVALID);
 		}
 	}
 }
