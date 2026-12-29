// GetStringByStrRef hotfix

#include "k_inc_tat"

 void main() {
 	object oPC = GetFirstPC();
 	object oEntering = GetEnteringObject();
 	object oTat18_14sandg_01 = GetObjectByTag("tat18_14sandg_01", 0);
 	if (GetIsPC(oEntering) == TRUE) {
 		if ((GetIsObjectValid(oTat18_14sandg_01) == TRUE) && (GetFactionAverageReputation(oTat18_14sandg_01, oPC) > 10)) {
 			UT_NPC_InitConversation("tat18_14sandg_01", "", OBJECT_INVALID);
 		}
 	}
 }
